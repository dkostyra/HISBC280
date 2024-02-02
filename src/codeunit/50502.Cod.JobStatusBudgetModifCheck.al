codeunit 50502 "Job Status/Budget Modif. Check"
{
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 000 2021-12-10  stw     86/93        created
    //                         153          Extend Job Status with Lost SetJobLost
    //                         153          Check Job Status before set lost
    //                         281          Check "Final Invoice Created" (Boolean) in Job in Purchase Orders
    //                         283          New Functions:
    //                                       - CheckJobPostingSetupCheckSalesPostRestrictions (Subscriber)
    //                                       - CheckJobPostingSetupCheckPurchasePostRestrictions (Subscriber)
    //                                       - CheckJobSalesSetup
    //                                       - CheckJobPurchaseSetup
    //                         540          Change Error in "CheckFinalInvoiceInJob" to Message
    //                         813/Mail     Hotfix
    // 001 2022-11-14  stw     Mail         Allow Change for Sum Lines


    trigger OnRun()
    begin
    end;

    var
        C_KVS_NoAllowancetoChangeStatusErr: Label 'You have, regarding to field %1 in user setup, no allowance to change the job status.';
        JobsSetup: Record "Jobs Setup";
        C_KVS_BudgetEntryError: Label 'You are not allowed to insert, delete or modify a Budget Entry in Status Order.';
        C_KVS_BudgetEntryFieldError: Label 'You are not allowed modify field %1 in a Budget Entry in Status Order.';
        C_KVS_PSPLineError: Label 'You are not allowed to insert or delete or PSP Line (%1) in Status Order.';
        SingleInstanceMgt: Codeunit "HISSingle Instance Mgt";
        IntegerTMP: Record "Integer" temporary;
        C_KVS_PSPLineFieldError: Label 'You are not allowed to field %1 in PSP Line (%2) in Status Order.';
        C_KVS_BudgetLineError: Label 'You are not allowed to insert or delete budget line (%1) in Status Order.';
        C_KVS_BudgetLineFieldError: Label 'You are not allowed to modify field %1 a budget line in Status Order.';
        C_KVS_NoAllowancetoChangePostingQuoteErr: Label 'You have, regarding to field "%1" in user setup, no allowance to change field "%2".';
        C_KVS_UseSetLostFunctionErr: Label 'Status "Lost" must only be set with Function "Set Job Lost".';
        C_KVS_ResetStatusQst: Label 'Do you want to reset the status to quote? %1 will be cleared.';
        C_KVS_JobFinalInvoiceErr: Label 'In Job %1, the final invoice has been created. No additional purchase order must be created. Do you want to continue?';
        C_KVS_JobLinkMissingErr: Label 'All lines must have a job no.. In document %1 %2, this is not fullfilled.';
        C_KVS_CancelByUserErr: Label 'Cancel by User.';

    [EventSubscriber(ObjectType::Table, 167, 'OnBeforeValidateEvent', 'HISJob Posting in Quote', false, false)]
    local procedure CheckUserPermOnJobPostingBeforeValidateInJob(var Rec: Record Job; var xRec: Record Job; CurrFieldNo: Integer)
    var
        UserSetupLoc: Record "User Setup";
    begin
        if Rec."HISJob Posting in Quote" = xRec."HISJob Posting in Quote" then begin
            exit;
        end;
        UserSetupLoc.Get(UserId);
        if not UserSetupLoc."HISAllow Job Posting Quote Change" then begin
            Error(C_KVS_NoAllowancetoChangePostingQuoteErr, UserSetupLoc.FieldCaption("HISAllow Job Posting Quote Change"), Rec.FieldCaption("HISJob Posting in Quote"));
        end;
    end;

    [EventSubscriber(ObjectType::Table, 167, 'OnBeforeValidateEvent', 'Status', false, false)]
    local procedure CheckUserPermOnJobStatusChange(var Rec: Record Job; var xRec: Record Job; CurrFieldNo: Integer)
    var
        UserSetupLoc: Record "User Setup";
    begin
        if Rec.Status = xRec.Status then begin
            exit;
        end;

        if (CurrFieldNo = Rec.FieldNo(Status)) and
           (Rec.Status = Rec.Status::Lost)
        then begin
            Error(C_KVS_UseSetLostFunctionErr);
        end;

        if not RecordMustBeChecked then begin
            exit;
        end;

        Error(C_KVS_NoAllowancetoChangeStatusErr, UserSetupLoc.FieldCaption("HISAllow Job Status Change"));
    end;

    [EventSubscriber(ObjectType::Table, 5026262, 'OnBeforeInsertEvent', '', false, false)]
    local procedure CheckUserPermissionBeforeInsertBudgetEntry(var Rec: Record "KVSPSA Job Budget Entry"; RunTrigger: Boolean)
    begin
        if ModificationIsNotAllowedBudgetEntry(Rec) then begin
            Error(C_KVS_BudgetEntryError);
        end;
    end;

    [EventSubscriber(ObjectType::Table, 5026262, 'OnBeforeDeleteEvent', '', false, false)]
    local procedure CheckUserPermissionBeforeDeleteBudgetEntry(var Rec: Record "KVSPSA Job Budget Entry"; RunTrigger: Boolean)
    begin
        if ModificationIsNotAllowedBudgetEntry(Rec) then begin
            Error(C_KVS_BudgetEntryError);
        end;
    end;

    internal procedure CheckUserPermissionBeforeModificationBudgetEntry(var Rec: Record "KVSPSA Job Budget Entry"; var xRec: Record "KVSPSA Job Budget Entry"; RunTrigger: Boolean)
    var
        RealxRec: Record "KVSPSA Job Budget Entry";
        RecordRefLoc: RecordRef;
        RealxRecRefLoc: RecordRef;
        FieldRefLoc: FieldRef;
        xRecFieldRefLoc: FieldRef;
        ProblemChildLoc: Integer;
    begin
        // Directly used in Codeunit 50501
        if not RealxRec.Get(Rec."Entry No.") then begin  // May occure with bad code like "If not modify then insert"...
            exit;
        end;
        RecordRefLoc.GetTable(Rec);
        RealxRecRefLoc.GetTable(RealxRec);

        // List of relevant Fields Budget Entry

        IntegerTMP.Reset;
        IntegerTMP.DeleteAll(false);
        AddField(Rec.FieldNo("PSP Status"));
        AddField(Rec.FieldNo("Quantity (Base)"));
        AddField(Rec.FieldNo("Total Cost (LCY)"));
        AddField(Rec.FieldNo("Total Price (LCY)"));
        AddField(Rec.FieldNo("Line Discount %"));
        AddField(Rec.FieldNo("Line Discount Amount (LCY)"));
        AddField(Rec.FieldNo(Quantity));
        AddField(Rec.FieldNo("Total Price (ICY)"));
        AddField(Rec.FieldNo("Line Discount Amount (ICY)"));
        AddField(Rec.FieldNo("HISOverhead Level 1 (LCY)"));
        AddField(Rec.FieldNo("HISOverhead Level 2 (LCY)"));
        AddField(Rec.FieldNo("HISAdministrationOverhead(LCY)");
        AddField(Rec.FieldNo("HISSales Overhead (LCY)"));
        AddField(Rec.FieldNo("HISRisk Overhead (LCY)"));
        AddField(Rec.FieldNo("HISInterest Overhead (LCY)"));
        AddField(Rec.FieldNo("HISTotalCostwithOverhead (LCY)");

        IntegerTMP.FindSet(false);
        repeat
            FieldRefLoc := RecordRefLoc.Field(IntegerTMP.Number);
            xRecFieldRefLoc := RealxRecRefLoc.Field(IntegerTMP.Number);
            if FieldRefLoc.Value <> xRecFieldRefLoc.Value then begin
                ProblemChildLoc := IntegerTMP.Number;
            end;
        until (IntegerTMP.Next = 0) or (ProblemChildLoc <> 0);

        if ProblemChildLoc = 0 then begin
            exit;
        end;
        if ModificationIsNotAllowedBudgetEntry(Rec) then begin
            Error(C_KVS_BudgetEntryFieldError, FieldRefLoc.Caption);
        end;
    end;

    [EventSubscriber(ObjectType::Table, 5026264, 'OnBeforeInsertEvent', '', false, false)]
    local procedure CheckUserPermissionBeforeInsertPSPLine(var Rec: Record KVSPSAJobPSPLine; RunTrigger: Boolean)
    begin
        if ModificationIsNotAllowedPSPLine(Rec) then begin
            Error(C_KVS_PSPLineError, Rec.GetLineNoAndUniquePos);
        end;
    end;

    [EventSubscriber(ObjectType::Table, 5026264, 'OnBeforeDeleteEvent', '', false, false)]
    local procedure CheckUserPermissionBeforeDeletePSPLine(var Rec: Record KVSPSAJobPSPLine; RunTrigger: Boolean)
    begin
        if ModificationIsNotAllowedPSPLine(Rec) then begin
            Error(C_KVS_PSPLineError, Rec.GetLineNoAndUniquePos);
        end;
    end;

    internal procedure CheckUserPermissionBeforeModificationPSPLine(var Rec: Record KVSPSAJobPSPLine; var xRec: Record KVSPSAJobPSPLine; RunTrigger: Boolean)
    var
        RealxRec: Record KVSPSAJobPSPLine;
        RecordRefLoc: RecordRef;
        RealxRecRefLoc: RecordRef;
        FieldRefLoc: FieldRef;
        xRecFieldRefLoc: FieldRef;
        ProblemChildLoc: Integer;
    begin
        // Directly used in Codeunit 50501
        if not RealxRec.Get(Rec."Job No.", Rec."Job Budget Name", Rec."Version No.", Rec."Line No.") then begin
            exit; // May occure with bad code like  "If not modify then insert"
        end;

        // START KVS001.stw
        // Check xREc too - so no user might change the type.
        if (Rec.Type <> Rec.Type::"Work Package") and
           (RealxRec.Type <> RealxRec.Type::"Work Package")
        then
            exit;
        // STOP KVS001.stw

        RecordRefLoc.GetTable(Rec);
        RealxRecRefLoc.GetTable(RealxRec);

        // List of relevant Fields PSP Fields
        IntegerTMP.Reset;
        IntegerTMP.DeleteAll(false);
        with Rec do begin
            AddField(FieldNo(Type));
            AddField(FieldNo("No."));
            AddField(FieldNo(Quantity));
            AddField(FieldNo("Direct Unit Cost (LCY)"));
            AddField(FieldNo("Unit Cost (LCY)"));
            AddField(FieldNo("Unit Price (LCY)"));
            AddField(FieldNo("Manual Unit Price"));
            AddField(FieldNo("Total Cost (LCY)"));
            AddField(FieldNo("Total Price (LCY)"));
            AddField(FieldNo("Invoicing Quantity"));
            AddField(FieldNo("Manual Invoicing Quantity"));
            AddField(FieldNo(KVSPSAInvoicUnitOfMeasureCode));
            AddField(FieldNo("Unit of Measure Code"));
            AddField(FieldNo("Line Discount %"));
            AddField(FieldNo("Line Discount Amount (LCY)"));
            AddField(FieldNo("Cost Factor"));
            AddField(FieldNo(Status));
            AddField(FieldNo("Unit Price (ICY)"));
            AddField(FieldNo("Total Price (ICY)"));
            AddField(FieldNo("Line Discount Amount (ICY)"));
            AddField(FieldNo("HISPSP Overhead Level 1 (LCY)"));
            AddField(FieldNo("HISPSP Overhead Level 2 (LCY)"));
            AddField(FieldNo("HISPSPAdministration Oh. (LCY)"));
            AddField(FieldNo("HISPSP Sales Overhead (LCY)"));
            AddField(FieldNo("HISPSP Risk Overhead (LCY)"));
            AddField(FieldNo("HISPSP Interest Overhead (LCY)"));
            AddField(FieldNo("HISPSPTotalCost with Oh (LCY)"));
        end;

        IntegerTMP.FindSet(false);
        repeat
            FieldRefLoc := RecordRefLoc.Field(IntegerTMP.Number);
            xRecFieldRefLoc := RealxRecRefLoc.Field(IntegerTMP.Number);
            if FieldRefLoc.Value <> xRecFieldRefLoc.Value then begin
                ProblemChildLoc := IntegerTMP.Number;
            end;
        until (IntegerTMP.Next = 0) or (ProblemChildLoc <> 0);

        if ProblemChildLoc = 0 then begin
            exit;
        end;
        if ModificationIsNotAllowedPSPLine(Rec) then begin
            Error(C_KVS_PSPLineFieldError, FieldRefLoc.Caption, Rec.GetLineNoAndUniquePos);
        end;
    end;

    [EventSubscriber(ObjectType::Table, 5026261, 'OnBeforeInsertEvent', '', false, false)]
    local procedure CheckUserPermissionBeforeInsertBudgetline(var Rec: Record "KVSPSA Job Budget Line"; RunTrigger: Boolean)
    begin
        if ModificationIsNotAllowedBudgetLine(Rec) then begin
            Error(C_KVS_BudgetLineError, Rec.GetLineNoAndUniquePos);
        end;
    end;

    [EventSubscriber(ObjectType::Table, 5026261, 'OnBeforeDeleteEvent', '', false, false)]
    local procedure CheckUserPermissionBeforeDeleteBudgetLine(var Rec: Record "KVSPSA Job Budget Line"; RunTrigger: Boolean)
    begin
        if ModificationIsNotAllowedBudgetLine(Rec) then begin
            Error(C_KVS_BudgetLineError, Rec.GetLineNoAndUniquePos);
        end;
    end;

    internal procedure CheckUserPermissionBeforeModificationBudgetLine(var Rec: Record "KVSPSA Job Budget Line"; var xRec: Record "KVSPSA Job Budget Line"; RunTrigger: Boolean)
    var
        RealxRec: Record "KVSPSA Job Budget Line";
        RecordRefLoc: RecordRef;
        RealxRecRefLoc: RecordRef;
        FieldRefLoc: FieldRef;
        xRecFieldRefLoc: FieldRef;
        ProblemChildLoc: Integer;
    begin
        if not RealxRec.Get(Rec."Job No.", Rec."Job Budget Name", Rec."Version No.", Rec."PSP Line No.", Rec."Line No.") then begin
            exit; // May occure with bad code like "If not modify then insert"
        end;
        RecordRefLoc.GetTable(Rec);
        RealxRecRefLoc.GetTable(RealxRec);

        // List of relevant Fields Budget Line Fields
        IntegerTMP.Reset;
        IntegerTMP.DeleteAll(false);
        with Rec do begin
            AddField(FieldNo(Type));
            AddField(FieldNo("No."));
            AddField(FieldNo("Direct Unit Cost (LCY)"));
            AddField(FieldNo("Unit Cost (LCY)"));
            AddField(FieldNo("Unit Price (LCY)"));
            AddField(FieldNo("Line Discount %"));
            AddField(FieldNo("KVSPSAInvoicing Type"));
            AddField(FieldNo("Invoicing Qty. per UOM"));
            AddField(FieldNo("Invoicing Unit Cost (LCY)"));
            AddField(FieldNo(KVSPSAInvoicUnitOfMeasureCode));
            AddField(FieldNo("Invoicing Qty. %"));
            AddField(FieldNo("Sales Price in FCY"));
            AddField(FieldNo("Unit Price (ICY)"));
            AddField(FieldNo("Sales Unit Cost"));
            AddField(FieldNo("Purch. Unit Price"));
        end;

        IntegerTMP.FindSet(false);
        repeat
            FieldRefLoc := RecordRefLoc.Field(IntegerTMP.Number);
            xRecFieldRefLoc := RealxRecRefLoc.Field(IntegerTMP.Number);
            if FieldRefLoc.Value <> xRecFieldRefLoc.Value then begin
                ProblemChildLoc := IntegerTMP.Number;
            end;
        until (IntegerTMP.Next = 0) or (ProblemChildLoc <> 0);

        if ProblemChildLoc = 0 then begin
            exit;
        end;

        if ModificationIsNotAllowedBudgetLine(Rec) then begin
            Error(C_KVS_BudgetLineFieldError, FieldRefLoc.Caption, Rec.GetLineNoAndUniquePos);
        end;
    end;

    local procedure ModificationIsNotAllowedBudgetEntry(var PSAJobBudgetEntryVar: Record "KVSPSA Job Budget Entry"): Boolean
    begin
        with PSAJobBudgetEntryVar do begin
            if IsTemporary then begin
                exit(false);
            end;
            if "PSP Status" < "PSP Status"::Order then begin
                exit(false);
            end;

            if not RecordMustBeChecked then begin
                exit(false);
            end;
            exit(true);
        end;
    end;

    local procedure ModificationIsNotAllowedPSPLine(var PSAJobPSPLineVar: Record KVSPSAJobPSPLine): Boolean
    begin
        with PSAJobPSPLineVar do begin
            if IsTemporary then begin
                exit(false);
            end;
            if Status < Status::Order then begin
                exit(false);
            end;
            if not RecordMustBeChecked then begin
                exit(false);
            end;
            exit(true);
        end;
    end;

    local procedure ModificationIsNotAllowedBudgetLine(var PSAJobBudgetLineVar: Record "KVSPSA Job Budget Line"): Boolean
    begin
        with PSAJobBudgetLineVar do begin
            if IsTemporary then begin
                exit(false);
            end;
            CalcFields("PSP Line Status");
            if "PSP Line Status" < "PSP Line Status"::Order then begin
                exit(false);
            end;
            if not RecordMustBeChecked then begin
                exit(false);
            end;
            exit(true);
        end;
    end;

    local procedure RecordMustBeChecked(): Boolean
    begin
        if not CheckActivatedBySetup then begin
            exit(false);
        end;

        if UserHasPermission then begin
            exit(false);
        end;
        if SingleInstanceMgt.GetAllowUserJobStatusBudgetChange then begin
            exit(false);
        end;
        exit(true);
    end;

    local procedure CheckActivatedBySetup(): Boolean
    begin
        JobsSetup.Get;
        exit(JobsSetup."HISBudget Block in Order");
    end;

    local procedure UserHasPermission(): Boolean
    var
        UserSetupLoc: Record "User Setup";
    begin
        UserSetupLoc.Get(UserId);
        exit(UserSetupLoc."HISAllow Job Status Change");
    end;

    local procedure AddField(FieldNoPar: Integer)
    begin
        with IntegerTMP do begin
            Init;
            Number := FieldNoPar;
            Insert(false);
        end;
    end;

    [EventSubscriber(ObjectType::Table, 5026262, 'OnBeforeValidateEvent', 'Quantity (Base)', false, false)]
    internal procedure CheckUserPermissionBeforeValidateQuantityBaseInBudgetEntry(var Rec: Record "KVSPSA Job Budget Entry"; var xRec: Record "KVSPSA Job Budget Entry"; CurrFieldNo: Integer)
    begin
        with Rec do begin
            if CurrFieldNo <> FieldNo("Quantity (Base)") then begin
                exit;
            end;
            if Rec."Quantity (Base)" = xRec."Quantity (Base)" then begin
                exit;
            end;
            if not RecordMustBeChecked then begin
                exit;
            end;

            if ModificationIsNotAllowedBudgetEntry(Rec) then begin
                Error(C_KVS_BudgetEntryFieldError, FieldCaption("Quantity (Base)"));
            end;
        end;
    end;

    [EventSubscriber(ObjectType::Table, 5026262, 'OnBeforeValidateEvent', 'Total Cost (LCY)', false, false)]
    internal procedure CheckUserPermissionBeforeValidateTotalCostLCYInBudgetEntry(var Rec: Record "KVSPSA Job Budget Entry"; var xRec: Record "KVSPSA Job Budget Entry"; CurrFieldNo: Integer)
    begin
        with Rec do begin
            if CurrFieldNo <> FieldNo("Total Cost (LCY)") then begin
                exit;
            end;
            if Rec."Total Cost (LCY)" = xRec."Total Cost (LCY)" then begin
                exit;
            end;
            if not RecordMustBeChecked then begin
                exit;
            end;

            if ModificationIsNotAllowedBudgetEntry(Rec) then begin
                Error(C_KVS_BudgetEntryFieldError, FieldCaption("Total Cost (LCY)"));
            end;
        end;
    end;

    [EventSubscriber(ObjectType::Table, 5026262, 'OnBeforeValidateEvent', 'Total Price (LCY)', false, false)]
    internal procedure CheckUserPermissionBeforeValidateTotalPriceLCYInBudgetEntry(var Rec: Record "KVSPSA Job Budget Entry"; var xRec: Record "KVSPSA Job Budget Entry"; CurrFieldNo: Integer)
    begin
        with Rec do begin
            if CurrFieldNo <> FieldNo("Total Price (LCY)") then begin
                exit;
            end;
            if Rec."Total Price (LCY)" = xRec."Total Price (LCY)" then begin
                exit;
            end;
            if not RecordMustBeChecked then begin
                exit;
            end;

            if ModificationIsNotAllowedBudgetEntry(Rec) then begin
                Error(C_KVS_BudgetEntryFieldError, FieldCaption("Total Price (LCY)"));
            end;
        end;
    end;

    [EventSubscriber(ObjectType::Table, 5026262, 'OnBeforeValidateEvent', 'Line Discount %', false, false)]
    internal procedure CheckUserPermissionBeforeValidateLineDiscountInBudgetEntry(var Rec: Record "KVSPSA Job Budget Entry"; var xRec: Record "KVSPSA Job Budget Entry"; CurrFieldNo: Integer)
    begin
        with Rec do begin
            if CurrFieldNo <> FieldNo("Line Discount %") then begin
                exit;
            end;
            if Rec."Line Discount %" = xRec."Line Discount %" then begin
                exit;
            end;
            if not RecordMustBeChecked then begin
                exit;
            end;

            if ModificationIsNotAllowedBudgetEntry(Rec) then begin
                Error(C_KVS_BudgetEntryFieldError, FieldCaption("Line Discount %"));
            end;
        end;
    end;

    [EventSubscriber(ObjectType::Table, 5026262, 'OnBeforeValidateEvent', 'Line Discount Amount (LCY)', false, false)]
    internal procedure CheckUserPermissionBeforeValidateLineDiscountAmountLCYInBudgetEntry(var Rec: Record "KVSPSA Job Budget Entry"; var xRec: Record "KVSPSA Job Budget Entry"; CurrFieldNo: Integer)
    begin
        with Rec do begin
            if CurrFieldNo <> FieldNo("Line Discount Amount (LCY)") then begin
                exit;
            end;
            if Rec."Line Discount Amount (LCY)" = xRec."Line Discount Amount (LCY)" then begin
                exit;
            end;
            if not RecordMustBeChecked then begin
                exit;
            end;

            if ModificationIsNotAllowedBudgetEntry(Rec) then begin
                Error(C_KVS_BudgetEntryFieldError, FieldCaption("Line Discount Amount (LCY)"));
            end;
        end;
    end;

    [EventSubscriber(ObjectType::Table, 5026262, 'OnBeforeValidateEvent', 'Quantity', false, false)]
    internal procedure CheckUserPermissionBeforeValidateQuantityInBudgetEntry(var Rec: Record "KVSPSA Job Budget Entry"; var xRec: Record "KVSPSA Job Budget Entry"; CurrFieldNo: Integer)
    begin
        with Rec do begin
            if CurrFieldNo <> FieldNo(Quantity) then begin
                exit;
            end;
            if Rec.Quantity = xRec.Quantity then begin
                exit;
            end;
            if not RecordMustBeChecked then begin
                exit;
            end;

            if ModificationIsNotAllowedBudgetEntry(Rec) then begin
                Error(C_KVS_BudgetEntryFieldError, FieldCaption(Quantity));
            end;
        end;
    end;

    [EventSubscriber(ObjectType::Table, 5026262, 'OnBeforeValidateEvent', 'Total Price (ICY)', false, false)]
    internal procedure CheckUserPermissionBeforeValidateTotalPriceICYInBudgetEntry(var Rec: Record "KVSPSA Job Budget Entry"; var xRec: Record "KVSPSA Job Budget Entry"; CurrFieldNo: Integer)
    begin
        with Rec do begin
            if CurrFieldNo <> FieldNo("Total Price (ICY)") then begin
                exit;
            end;
            if Rec."Total Price (ICY)" = xRec."Total Price (ICY)" then begin
                exit;
            end;
            if not RecordMustBeChecked then begin
                exit;
            end;

            if ModificationIsNotAllowedBudgetEntry(Rec) then begin
                Error(C_KVS_BudgetEntryFieldError, FieldCaption("Total Price (ICY)"));
            end;
        end;
    end;

    [EventSubscriber(ObjectType::Table, 5026262, 'OnBeforeValidateEvent', 'Line Discount Amount (ICY)', false, false)]
    internal procedure CheckUserPermissionBeforeValidateLineDiscountAmountICYInBudgetEntry(var Rec: Record "KVSPSA Job Budget Entry"; var xRec: Record "KVSPSA Job Budget Entry"; CurrFieldNo: Integer)
    begin
        with Rec do begin
            if CurrFieldNo <> FieldNo("Line Discount Amount (ICY)") then begin
                exit;
            end;
            if Rec."Line Discount Amount (ICY)" = xRec."Line Discount Amount (ICY)" then begin
                exit;
            end;
            if not RecordMustBeChecked then begin
                exit;
            end;

            if ModificationIsNotAllowedBudgetEntry(Rec) then begin
                Error(C_KVS_BudgetEntryFieldError, FieldCaption("Line Discount Amount (ICY)"));
            end;
        end;
    end;

    [EventSubscriber(ObjectType::Table, 5026262, 'OnBeforeValidateEvent', 'HISOverhead Level 1 (LCY)', false, false)]
    internal procedure CheckUserPermissionBeforeValidateOverheadLevel1LCYInBudgetEntry(var Rec: Record "KVSPSA Job Budget Entry"; var xRec: Record "KVSPSA Job Budget Entry"; CurrFieldNo: Integer)
    begin
        with Rec do begin
            if CurrFieldNo <> FieldNo("HISOverhead Level 1 (LCY)") then begin
                exit;
            end;
            if Rec."HISOverhead Level 1 (LCY)" = xRec."HISOverhead Level 1 (LCY)" then begin
                exit;
            end;
            if not RecordMustBeChecked then begin
                exit;
            end;

            if ModificationIsNotAllowedBudgetEntry(Rec) then begin
                Error(C_KVS_BudgetEntryFieldError, FieldCaption("HISOverhead Level 1 (LCY)"));
            end;
        end;
    end;

    [EventSubscriber(ObjectType::Table, 5026262, 'OnBeforeValidateEvent', 'HISOverhead Level 2 (LCY)', false, false)]
    internal procedure CheckUserPermissionBeforeValidateOverheadLevel2LCYInBudgetEntry(var Rec: Record "KVSPSA Job Budget Entry"; var xRec: Record "KVSPSA Job Budget Entry"; CurrFieldNo: Integer)
    begin
        with Rec do begin
            if CurrFieldNo <> FieldNo("HISOverhead Level 2 (LCY)") then begin
                exit;
            end;
            if Rec."HISOverhead Level 2 (LCY)" = xRec."HISOverhead Level 2 (LCY)" then begin
                exit;
            end;
            if not RecordMustBeChecked then begin
                exit;
            end;

            if ModificationIsNotAllowedBudgetEntry(Rec) then begin
                Error(C_KVS_BudgetEntryFieldError, FieldCaption("HISOverhead Level 2 (LCY)"));
            end;
        end;
    end;

    [EventSubscriber(ObjectType::Table, 5026262, 'OnBeforeValidateEvent', 'HISAdministrationOverhead(LCY)', false, false)]
    internal procedure CheckUserPermissionBeforeValidateAdministrationOverheadLCYInBudgetEntry(var Rec: Record "KVSPSA Job Budget Entry"; var xRec: Record "KVSPSA Job Budget Entry"; CurrFieldNo: Integer)
    begin
        with Rec do begin
            if CurrFieldNo <> FieldNo("HISAdministrationOverhead(LCY)") then begin
                exit;
            end;
            if Rec."HISAdministrationOverhead(LCY)" = xRec."HISAdministrationOverhead(LCY)" then begin
                exit;
            end;
            if not RecordMustBeChecked then begin
                exit;
            end;

            if ModificationIsNotAllowedBudgetEntry(Rec) then begin
                Error(C_KVS_BudgetEntryFieldError, FieldCaption("HISAdministrationOverhead(LCY)"));
            end;
        end;
    end;

    [EventSubscriber(ObjectType::Table, 5026262, 'OnBeforeValidateEvent', 'HISSales Overhead (LCY)', false, false)]
    internal procedure CheckUserPermissionBeforeValidateSalesOverheadLCYInBudgetEntry(var Rec: Record "KVSPSA Job Budget Entry"; var xRec: Record "KVSPSA Job Budget Entry"; CurrFieldNo: Integer)
    begin
        with Rec do begin
            if CurrFieldNo <> FieldNo("HISSales Overhead (LCY)") then begin
                exit;
            end;
            if Rec."HISSales Overhead (LCY)" = xRec."HISSales Overhead (LCY)" then begin
                exit;
            end;
            if not RecordMustBeChecked then begin
                exit;
            end;

            if ModificationIsNotAllowedBudgetEntry(Rec) then begin
                Error(C_KVS_BudgetEntryFieldError, FieldCaption("HISSales Overhead (LCY)"));
            end;
        end;
    end;

    [EventSubscriber(ObjectType::Table, 5026262, 'OnBeforeValidateEvent', 'HISRisk Overhead (LCY)', false, false)]
    internal procedure CheckUserPermissionBeforeValidateRiskOverheadLCYInBudgetEntry(var Rec: Record "KVSPSA Job Budget Entry"; var xRec: Record "KVSPSA Job Budget Entry"; CurrFieldNo: Integer)
    begin
        with Rec do begin
            if CurrFieldNo <> FieldNo("HISRisk Overhead (LCY)") then begin
                exit;
            end;
            if Rec."HISRisk Overhead (LCY)" = xRec."HISRisk Overhead (LCY)" then begin
                exit;
            end;
            if not RecordMustBeChecked then begin
                exit;
            end;

            if ModificationIsNotAllowedBudgetEntry(Rec) then begin
                Error(C_KVS_BudgetEntryFieldError, FieldCaption("HISRisk Overhead (LCY)"));
            end;
        end;
    end;

    [EventSubscriber(ObjectType::Table, 5026262, 'OnBeforeValidateEvent', 'HISInterest Overhead (LCY)', false, false)]
    internal procedure CheckUserPermissionBeforeValidateInterestOverheadLCYInBudgetEntry(var Rec: Record "KVSPSA Job Budget Entry"; var xRec: Record "KVSPSA Job Budget Entry"; CurrFieldNo: Integer)
    begin
        with Rec do begin
            if CurrFieldNo <> FieldNo("HISInterest Overhead (LCY)") then begin
                exit;
            end;
            if Rec."HISInterest Overhead (LCY)" = xRec."HISInterest Overhead (LCY)" then begin
                exit;
            end;
            if not RecordMustBeChecked then begin
                exit;
            end;

            if ModificationIsNotAllowedBudgetEntry(Rec) then begin
                Error(C_KVS_BudgetEntryFieldError, FieldCaption("HISInterest Overhead (LCY)"));
            end;
        end;
    end;

    [EventSubscriber(ObjectType::Table, 5026262, 'OnBeforeValidateEvent', 'HISTotalCostwithOverhead (LCY)', false, false)]
    internal procedure CheckUserPermissionBeforeValidateTotalCostwithOverheadLCYInBudgetEntry(var Rec: Record "KVSPSA Job Budget Entry"; var xRec: Record "KVSPSA Job Budget Entry"; CurrFieldNo: Integer)
    begin
        with Rec do begin
            if CurrFieldNo <> FieldNo("HISTotalCostwithOverhead (LCY)") then begin
                exit;
            end;
            if Rec."HISTotalCostwithOverhead (LCY)" = xRec."HISTotalCostwithOverhead (LCY)" then begin
                exit;
            end;
            if not RecordMustBeChecked then begin
                exit;
            end;

            if ModificationIsNotAllowedBudgetEntry(Rec) then begin
                Error(C_KVS_BudgetEntryFieldError, FieldCaption("HISTotalCostwithOverhead (LCY)"));
            end;
        end;
    end;

    [EventSubscriber(ObjectType::Table, 5026264, 'OnBeforeValidateEvent', 'Type', false, false)]
    internal procedure CheckUserPermissionBeforeValidateTypeInPSPLine(var Rec: Record KVSPSAJobPSPLine; var xRec: Record KVSPSAJobPSPLine; CurrFieldNo: Integer)
    begin
        with Rec do begin
            if CurrFieldNo <> FieldNo(Type) then begin
                exit;
            end;
            if Rec.Type = xRec.Type then begin
                exit;
            end;
            if not RecordMustBeChecked then begin
                exit;
            end;

            if ModificationIsNotAllowedPSPLine(Rec) then begin
                Error(C_KVS_PSPLineFieldError, FieldCaption(Type), Rec.GetLineNoAndUniquePos);
            end;
        end;
    end;

    [EventSubscriber(ObjectType::Table, 5026264, 'OnBeforeValidateEvent', 'No.', false, false)]
    internal procedure CheckUserPermissionBeforeValidateNoInPSPLine(var Rec: Record KVSPSAJobPSPLine; var xRec: Record KVSPSAJobPSPLine; CurrFieldNo: Integer)
    begin
        with Rec do begin
            if CurrFieldNo <> FieldNo("No.") then begin
                exit;
            end;
            if Rec."No." = xRec."No." then begin
                exit;
            end;
            if not RecordMustBeChecked then begin
                exit;
            end;

            if ModificationIsNotAllowedPSPLine(Rec) then begin
                Error(C_KVS_PSPLineFieldError, FieldCaption("No."), Rec.GetLineNoAndUniquePos);
            end;
        end;
    end;

    [EventSubscriber(ObjectType::Table, 5026264, 'OnBeforeValidateEvent', 'Quantity', false, false)]
    internal procedure CheckUserPermissionBeforeValidateQuantityInPSPLine(var Rec: Record KVSPSAJobPSPLine; var xRec: Record KVSPSAJobPSPLine; CurrFieldNo: Integer)
    begin
        with Rec do begin
            if CurrFieldNo <> FieldNo(Quantity) then begin
                exit;
            end;
            if Rec.Quantity = xRec.Quantity then begin
                exit;
            end;
            if not RecordMustBeChecked then begin
                exit;
            end;

            if ModificationIsNotAllowedPSPLine(Rec) then begin
                Error(C_KVS_PSPLineFieldError, FieldCaption(Quantity), Rec.GetLineNoAndUniquePos);
            end;
        end;
    end;

    [EventSubscriber(ObjectType::Table, 5026264, 'OnBeforeValidateEvent', 'Direct Unit Cost (LCY)', false, false)]
    internal procedure CheckUserPermissionBeforeValidateDirectUnitCostLCYInPSPLine(var Rec: Record KVSPSAJobPSPLine; var xRec: Record KVSPSAJobPSPLine; CurrFieldNo: Integer)
    begin
        with Rec do begin
            if CurrFieldNo <> FieldNo("Direct Unit Cost (LCY)") then begin
                exit;
            end;
            if Rec."Direct Unit Cost (LCY)" = xRec."Direct Unit Cost (LCY)" then begin
                exit;
            end;
            if not RecordMustBeChecked then begin
                exit;
            end;

            if ModificationIsNotAllowedPSPLine(Rec) then begin
                Error(C_KVS_PSPLineFieldError, FieldCaption("Direct Unit Cost (LCY)"), Rec.GetLineNoAndUniquePos);
            end;
        end;
    end;

    [EventSubscriber(ObjectType::Table, 5026264, 'OnBeforeValidateEvent', 'Unit Cost (LCY)', false, false)]
    internal procedure CheckUserPermissionBeforeValidateUnitCostLCYInPSPLine(var Rec: Record KVSPSAJobPSPLine; var xRec: Record KVSPSAJobPSPLine; CurrFieldNo: Integer)
    begin
        with Rec do begin
            if CurrFieldNo <> FieldNo("Unit Cost (LCY)") then begin
                exit;
            end;
            if Rec."Unit Cost (LCY)" = xRec."Unit Cost (LCY)" then begin
                exit;
            end;
            if not RecordMustBeChecked then begin
                exit;
            end;

            if ModificationIsNotAllowedPSPLine(Rec) then begin
                Error(C_KVS_PSPLineFieldError, FieldCaption("Unit Cost (LCY)"), Rec.GetLineNoAndUniquePos);
            end;
        end;
    end;

    [EventSubscriber(ObjectType::Table, 5026264, 'OnBeforeValidateEvent', 'Unit Price (LCY)', false, false)]
    internal procedure CheckUserPermissionBeforeValidateUnitPriceLCYInPSPLine(var Rec: Record KVSPSAJobPSPLine; var xRec: Record KVSPSAJobPSPLine; CurrFieldNo: Integer)
    begin
        with Rec do begin
            if CurrFieldNo <> FieldNo("Unit Price (LCY)") then begin
                exit;
            end;
            if Rec."Unit Price (LCY)" = xRec."Unit Price (LCY)" then begin
                exit;
            end;
            if not RecordMustBeChecked then begin
                exit;
            end;

            if ModificationIsNotAllowedPSPLine(Rec) then begin
                Error(C_KVS_PSPLineFieldError, FieldCaption("Unit Price (LCY)"), Rec.GetLineNoAndUniquePos);
            end;
        end;
    end;

    [EventSubscriber(ObjectType::Table, 5026264, 'OnBeforeValidateEvent', 'Manual Unit Price', false, false)]
    internal procedure CheckUserPermissionBeforeValidateManualUnitPriceInPSPLine(var Rec: Record KVSPSAJobPSPLine; var xRec: Record KVSPSAJobPSPLine; CurrFieldNo: Integer)
    begin
        with Rec do begin
            if CurrFieldNo <> FieldNo("Manual Unit Price") then begin
                exit;
            end;
            if Rec."Manual Unit Price" = xRec."Manual Unit Price" then begin
                exit;
            end;
            if not RecordMustBeChecked then begin
                exit;
            end;

            if ModificationIsNotAllowedPSPLine(Rec) then begin
                Error(C_KVS_PSPLineFieldError, FieldCaption("Manual Unit Price"), Rec.GetLineNoAndUniquePos);
            end;
        end;
    end;

    [EventSubscriber(ObjectType::Table, 5026264, 'OnBeforeValidateEvent', 'Total Cost (LCY)', false, false)]
    internal procedure CheckUserPermissionBeforeValidateTotalCostLCYInPSPLine(var Rec: Record KVSPSAJobPSPLine; var xRec: Record KVSPSAJobPSPLine; CurrFieldNo: Integer)
    begin
        with Rec do begin
            if CurrFieldNo <> FieldNo("Total Cost (LCY)") then begin
                exit;
            end;
            if Rec."Total Cost (LCY)" = xRec."Total Cost (LCY)" then begin
                exit;
            end;
            if not RecordMustBeChecked then begin
                exit;
            end;

            if ModificationIsNotAllowedPSPLine(Rec) then begin
                Error(C_KVS_PSPLineFieldError, FieldCaption("Total Cost (LCY)"), Rec.GetLineNoAndUniquePos);
            end;
        end;
    end;

    [EventSubscriber(ObjectType::Table, 5026264, 'OnBeforeValidateEvent', 'Total Price (LCY)', false, false)]
    internal procedure CheckUserPermissionBeforeValidateTotalPriceLCYInPSPLine(var Rec: Record KVSPSAJobPSPLine; var xRec: Record KVSPSAJobPSPLine; CurrFieldNo: Integer)
    begin
        with Rec do begin
            if CurrFieldNo <> FieldNo("Total Price (LCY)") then begin
                exit;
            end;
            if Rec."Total Price (LCY)" = xRec."Total Price (LCY)" then begin
                exit;
            end;
            if not RecordMustBeChecked then begin
                exit;
            end;

            if ModificationIsNotAllowedPSPLine(Rec) then begin
                Error(C_KVS_PSPLineFieldError, FieldCaption("Total Price (LCY)"), Rec.GetLineNoAndUniquePos);
            end;
        end;
    end;

    [EventSubscriber(ObjectType::Table, 5026264, 'OnBeforeValidateEvent', 'Invoicing Quantity', false, false)]
    internal procedure CheckUserPermissionBeforeValidateInvoicingQuantityInPSPLine(var Rec: Record KVSPSAJobPSPLine; var xRec: Record KVSPSAJobPSPLine; CurrFieldNo: Integer)
    begin
        with Rec do begin
            if CurrFieldNo <> FieldNo("Invoicing Quantity") then begin
                exit;
            end;
            if Rec."Invoicing Quantity" = xRec."Invoicing Quantity" then begin
                exit;
            end;
            if not RecordMustBeChecked then begin
                exit;
            end;

            if ModificationIsNotAllowedPSPLine(Rec) then begin
                Error(C_KVS_PSPLineFieldError, FieldCaption("Invoicing Quantity"), Rec.GetLineNoAndUniquePos);
            end;
        end;
    end;

    [EventSubscriber(ObjectType::Table, 5026264, 'OnBeforeValidateEvent', 'Manual Invoicing Quantity', false, false)]
    internal procedure CheckUserPermissionBeforeValidateManualInvoicingQuantityInPSPLine(var Rec: Record KVSPSAJobPSPLine; var xRec: Record KVSPSAJobPSPLine; CurrFieldNo: Integer)
    begin
        with Rec do begin
            if CurrFieldNo <> FieldNo("Manual Invoicing Quantity") then begin
                exit;
            end;
            if Rec."Manual Invoicing Quantity" = xRec."Manual Invoicing Quantity" then begin
                exit;
            end;
            if not RecordMustBeChecked then begin
                exit;
            end;

            if ModificationIsNotAllowedPSPLine(Rec) then begin
                Error(C_KVS_PSPLineFieldError, FieldCaption("Manual Invoicing Quantity"), Rec.GetLineNoAndUniquePos);
            end;
        end;
    end;

    [EventSubscriber(ObjectType::Table, 5026264, 'OnBeforeValidateEvent', 'KVSPSAInvoicUnitOfMeasureCode', false, false)]
    internal procedure CheckUserPermissionBeforeValidateInvoicingUnitofMeasureCodeInPSPLine(var Rec: Record KVSPSAJobPSPLine; var xRec: Record KVSPSAJobPSPLine; CurrFieldNo: Integer)
    begin
        with Rec do begin
            if CurrFieldNo <> FieldNo(KVSPSAInvoicUnitOfMeasureCode) then begin
                exit;
            end;
            if Rec.KVSPSAInvoicUnitOfMeasureCode = xRec.KVSPSAInvoicUnitOfMeasureCode then begin
                exit;
            end;
            if not RecordMustBeChecked then begin
                exit;
            end;

            if ModificationIsNotAllowedPSPLine(Rec) then begin
                Error(C_KVS_PSPLineFieldError, FieldCaption(KVSPSAInvoicUnitOfMeasureCode), Rec.GetLineNoAndUniquePos);
            end;
        end;
    end;

    [EventSubscriber(ObjectType::Table, 5026264, 'OnBeforeValidateEvent', 'Unit of Measure Code', false, false)]
    internal procedure CheckUserPermissionBeforeValidateUnitofMeasureCodeInPSPLine(var Rec: Record KVSPSAJobPSPLine; var xRec: Record KVSPSAJobPSPLine; CurrFieldNo: Integer)
    begin
        with Rec do begin
            if CurrFieldNo <> FieldNo("Unit of Measure Code") then begin
                exit;
            end;
            if Rec."Unit of Measure Code" = xRec."Unit of Measure Code" then begin
                exit;
            end;
            if not RecordMustBeChecked then begin
                exit;
            end;

            if ModificationIsNotAllowedPSPLine(Rec) then begin
                Error(C_KVS_PSPLineFieldError, FieldCaption("Unit of Measure Code"), Rec.GetLineNoAndUniquePos);
            end;
        end;
    end;

    [EventSubscriber(ObjectType::Table, 5026264, 'OnBeforeValidateEvent', 'Line Discount %', false, false)]
    internal procedure CheckUserPermissionBeforeValidateLineDiscountInPSPLine(var Rec: Record KVSPSAJobPSPLine; var xRec: Record KVSPSAJobPSPLine; CurrFieldNo: Integer)
    begin
        with Rec do begin
            if CurrFieldNo <> FieldNo("Line Discount %") then begin
                exit;
            end;
            if Rec."Line Discount %" = xRec."Line Discount %" then begin
                exit;
            end;
            if not RecordMustBeChecked then begin
                exit;
            end;

            if ModificationIsNotAllowedPSPLine(Rec) then begin
                Error(C_KVS_PSPLineFieldError, FieldCaption("Line Discount %"), Rec.GetLineNoAndUniquePos);
            end;
        end;
    end;

    [EventSubscriber(ObjectType::Table, 5026264, 'OnBeforeValidateEvent', 'Line Discount Amount (LCY)', false, false)]
    internal procedure CheckUserPermissionBeforeValidateLineDiscountAmountLCYInPSPLine(var Rec: Record KVSPSAJobPSPLine; var xRec: Record KVSPSAJobPSPLine; CurrFieldNo: Integer)
    begin
        with Rec do begin
            if CurrFieldNo <> FieldNo("Line Discount Amount (LCY)") then begin
                exit;
            end;
            if Rec."Line Discount Amount (LCY)" = xRec."Line Discount Amount (LCY)" then begin
                exit;
            end;
            if not RecordMustBeChecked then begin
                exit;
            end;

            if ModificationIsNotAllowedPSPLine(Rec) then begin
                Error(C_KVS_PSPLineFieldError, FieldCaption("Line Discount Amount (LCY)"), Rec.GetLineNoAndUniquePos);
            end;
        end;
    end;

    [EventSubscriber(ObjectType::Table, 5026264, 'OnBeforeValidateEvent', 'Cost Factor', false, false)]
    internal procedure CheckUserPermissionBeforeValidateCostFactorInPSPLine(var Rec: Record KVSPSAJobPSPLine; var xRec: Record KVSPSAJobPSPLine; CurrFieldNo: Integer)
    begin
        with Rec do begin
            if CurrFieldNo <> FieldNo("Cost Factor") then begin
                exit;
            end;
            if Rec."Cost Factor" = xRec."Cost Factor" then begin
                exit;
            end;
            if not RecordMustBeChecked then begin
                exit;
            end;

            if ModificationIsNotAllowedPSPLine(Rec) then begin
                Error(C_KVS_PSPLineFieldError, FieldCaption("Cost Factor"), Rec.GetLineNoAndUniquePos);
            end;
        end;
    end;

    [EventSubscriber(ObjectType::Table, 5026264, 'OnBeforeValidateEvent', 'Status', false, false)]
    internal procedure CheckUserPermissionBeforeValidateStatusInPSPLine(var Rec: Record KVSPSAJobPSPLine; var xRec: Record KVSPSAJobPSPLine; CurrFieldNo: Integer)
    begin
        with Rec do begin
            if CurrFieldNo <> FieldNo(Status) then begin
                exit;
            end;
            if Rec.Status = xRec.Status then begin
                exit;
            end;
            if not RecordMustBeChecked then begin
                exit;
            end;

            if ModificationIsNotAllowedPSPLine(Rec) or
               (Rec.Status <> xRec.Status)
            then begin
                Error(C_KVS_PSPLineFieldError, FieldCaption(Status), Rec.GetLineNoAndUniquePos);
            end;
        end;
    end;

    [EventSubscriber(ObjectType::Table, 5026264, 'OnBeforeValidateEvent', 'Unit Price (ICY)', false, false)]
    internal procedure CheckUserPermissionBeforeValidateUnitPriceICYInPSPLine(var Rec: Record KVSPSAJobPSPLine; var xRec: Record KVSPSAJobPSPLine; CurrFieldNo: Integer)
    begin
        with Rec do begin
            if CurrFieldNo <> FieldNo("Unit Price (ICY)") then begin
                exit;
            end;
            if Rec."Unit Price (ICY)" = xRec."Unit Price (ICY)" then begin
                exit;
            end;
            if not RecordMustBeChecked then begin
                exit;
            end;

            if ModificationIsNotAllowedPSPLine(Rec) then begin
                Error(C_KVS_PSPLineFieldError, FieldCaption("Unit Price (ICY)"), Rec.GetLineNoAndUniquePos);
            end;
        end;
    end;

    [EventSubscriber(ObjectType::Table, 5026264, 'OnBeforeValidateEvent', 'Total Price (ICY)', false, false)]
    internal procedure CheckUserPermissionBeforeValidateTotalPriceICYInPSPLine(var Rec: Record KVSPSAJobPSPLine; var xRec: Record KVSPSAJobPSPLine; CurrFieldNo: Integer)
    begin
        with Rec do begin
            if CurrFieldNo <> FieldNo("Total Price (ICY)") then begin
                exit;
            end;
            if Rec."Total Price (ICY)" = xRec."Total Price (ICY)" then begin
                exit;
            end;
            if not RecordMustBeChecked then begin
                exit;
            end;

            if ModificationIsNotAllowedPSPLine(Rec) then begin
                Error(C_KVS_PSPLineFieldError, FieldCaption("Total Price (ICY)"), Rec.GetLineNoAndUniquePos);
            end;
        end;
    end;

    [EventSubscriber(ObjectType::Table, 5026264, 'OnBeforeValidateEvent', 'Line Discount Amount (ICY)', false, false)]
    internal procedure CheckUserPermissionBeforeValidateLineDiscountAmountICYInPSPLine(var Rec: Record KVSPSAJobPSPLine; var xRec: Record KVSPSAJobPSPLine; CurrFieldNo: Integer)
    begin
        with Rec do begin
            if CurrFieldNo <> FieldNo("Line Discount Amount (ICY)") then begin
                exit;
            end;
            if Rec."Line Discount Amount (ICY)" = xRec."Line Discount Amount (ICY)" then begin
                exit;
            end;
            if not RecordMustBeChecked then begin
                exit;
            end;

            if ModificationIsNotAllowedPSPLine(Rec) then begin
                Error(C_KVS_PSPLineFieldError, FieldCaption("Line Discount Amount (ICY)"), Rec.GetLineNoAndUniquePos);
            end;
        end;
    end;

    [EventSubscriber(ObjectType::Table, 5026264, 'OnBeforeValidateEvent', 'HISPSP Overhead Level 1 (LCY)', false, false)]
    internal procedure CheckUserPermissionBeforeValidatePSPOverheadLevel1LCYInPSPLine(var Rec: Record KVSPSAJobPSPLine; var xRec: Record KVSPSAJobPSPLine; CurrFieldNo: Integer)
    begin
        with Rec do begin
            if CurrFieldNo <> FieldNo("HISPSP Overhead Level 1 (LCY)") then begin
                exit;
            end;
            if Rec."HISPSP Overhead Level 1 (LCY)" = xRec."HISPSP Overhead Level 1 (LCY)" then begin
                exit;
            end;
            if not RecordMustBeChecked then begin
                exit;
            end;

            if ModificationIsNotAllowedPSPLine(Rec) then begin
                Error(C_KVS_PSPLineFieldError, FieldCaption("HISPSP Overhead Level 1 (LCY)"), Rec.GetLineNoAndUniquePos);
            end;
        end;
    end;

    [EventSubscriber(ObjectType::Table, 5026264, 'OnBeforeValidateEvent', 'HISPSP Overhead Level 2 (LCY)', false, false)]
    internal procedure CheckUserPermissionBeforeValidatePSPOverheadLevel2LCYInPSPLine(var Rec: Record KVSPSAJobPSPLine; var xRec: Record KVSPSAJobPSPLine; CurrFieldNo: Integer)
    begin
        with Rec do begin
            if CurrFieldNo <> FieldNo("HISPSP Overhead Level 2 (LCY)") then begin
                exit;
            end;
            if Rec."HISPSP Overhead Level 2 (LCY)" = xRec."HISPSP Overhead Level 2 (LCY)" then begin
                exit;
            end;
            if not RecordMustBeChecked then begin
                exit;
            end;

            if ModificationIsNotAllowedPSPLine(Rec) then begin
                Error(C_KVS_PSPLineFieldError, FieldCaption("HISPSP Overhead Level 2 (LCY)"), Rec.GetLineNoAndUniquePos);
            end;
        end;
    end;

    [EventSubscriber(ObjectType::Table, 5026264, 'OnBeforeValidateEvent', 'HISPSPAdministration Oh. (LCY)', false, false)]
    internal procedure CheckUserPermissionBeforeValidatePSPAdministrationOhLCYInPSPLine(var Rec: Record KVSPSAJobPSPLine; var xRec: Record KVSPSAJobPSPLine; CurrFieldNo: Integer)
    begin
        with Rec do begin
            if CurrFieldNo <> FieldNo("HISPSPAdministration Oh. (LCY)") then begin
                exit;
            end;
            if Rec."HISPSPAdministration Oh. (LCY)" = xRec."HISPSPAdministration Oh. (LCY)" then begin
                exit;
            end;
            if not RecordMustBeChecked then begin
                exit;
            end;

            if ModificationIsNotAllowedPSPLine(Rec) then begin
                Error(C_KVS_PSPLineFieldError, FieldCaption("HISPSPAdministration Oh. (LCY)"), Rec.GetLineNoAndUniquePos);
            end;
        end;
    end;

    [EventSubscriber(ObjectType::Table, 5026264, 'OnBeforeValidateEvent', 'HISPSP Sales Overhead (LCY)', false, false)]
    internal procedure CheckUserPermissionBeforeValidatePSPSalesOverheadLCYInPSPLine(var Rec: Record KVSPSAJobPSPLine; var xRec: Record KVSPSAJobPSPLine; CurrFieldNo: Integer)
    begin
        with Rec do begin
            if CurrFieldNo <> FieldNo("HISPSP Sales Overhead (LCY)") then begin
                exit;
            end;
            if Rec."HISPSP Sales Overhead (LCY)" = xRec."HISPSP Sales Overhead (LCY)" then begin
                exit;
            end;
            if not RecordMustBeChecked then begin
                exit;
            end;

            if ModificationIsNotAllowedPSPLine(Rec) then begin
                Error(C_KVS_PSPLineFieldError, FieldCaption("HISPSP Sales Overhead (LCY)"), Rec.GetLineNoAndUniquePos);
            end;
        end;
    end;

    [EventSubscriber(ObjectType::Table, 5026264, 'OnBeforeValidateEvent', 'HISPSP Risk Overhead (LCY)', false, false)]
    internal procedure CheckUserPermissionBeforeValidatePSPRiskOverheadLCYInPSPLine(var Rec: Record KVSPSAJobPSPLine; var xRec: Record KVSPSAJobPSPLine; CurrFieldNo: Integer)
    begin
        with Rec do begin
            if CurrFieldNo <> FieldNo("HISPSP Risk Overhead (LCY)") then begin
                exit;
            end;
            if Rec."HISPSP Risk Overhead (LCY)" = xRec."HISPSP Risk Overhead (LCY)" then begin
                exit;
            end;
            if not RecordMustBeChecked then begin
                exit;
            end;

            if ModificationIsNotAllowedPSPLine(Rec) then begin
                Error(C_KVS_PSPLineFieldError, FieldCaption("HISPSP Risk Overhead (LCY)"), Rec.GetLineNoAndUniquePos);
            end;
        end;
    end;

    [EventSubscriber(ObjectType::Table, 5026264, 'OnBeforeValidateEvent', 'HISPSP Interest Overhead (LCY)', false, false)]
    internal procedure CheckUserPermissionBeforeValidatePSPInterestOverheadLCYInPSPLine(var Rec: Record KVSPSAJobPSPLine; var xRec: Record KVSPSAJobPSPLine; CurrFieldNo: Integer)
    begin
        with Rec do begin
            if CurrFieldNo <> FieldNo("HISPSP Interest Overhead (LCY)") then begin
                exit;
            end;
            if Rec."HISPSP Interest Overhead (LCY)" = xRec."HISPSP Interest Overhead (LCY)" then begin
                exit;
            end;
            if not RecordMustBeChecked then begin
                exit;
            end;

            if ModificationIsNotAllowedPSPLine(Rec) then begin
                Error(C_KVS_PSPLineFieldError, FieldCaption("HISPSP Interest Overhead (LCY)"), Rec.GetLineNoAndUniquePos);
            end;
        end;
    end;

    [EventSubscriber(ObjectType::Table, 5026264, 'OnBeforeValidateEvent', 'HISPSPTotalCost with Oh (LCY)', false, false)]
    internal procedure CheckUserPermissionBeforeValidatePSPTotalCostwithOhLCYInPSPLine(var Rec: Record KVSPSAJobPSPLine; var xRec: Record KVSPSAJobPSPLine; CurrFieldNo: Integer)
    begin
        with Rec do begin
            if CurrFieldNo <> FieldNo("HISPSPTotalCost with Oh (LCY)") then begin
                exit;
            end;
            if Rec."HISPSPTotalCost with Oh (LCY)" = xRec."HISPSPTotalCost with Oh (LCY)" then begin
                exit;
            end;
            if not RecordMustBeChecked then begin
                exit;
            end;

            if ModificationIsNotAllowedPSPLine(Rec) then begin
                Error(C_KVS_PSPLineFieldError, FieldCaption("HISPSPTotalCost with Oh (LCY)"), Rec.GetLineNoAndUniquePos);
            end;
        end;
    end;

    [EventSubscriber(ObjectType::Table, 5026261, 'OnBeforeValidateEvent', 'Type', false, false)]
    internal procedure CheckUserPermissionBeforeValidateTypeInBudgetLine(var Rec: Record "KVSPSA Job Budget Line"; var xRec: Record "KVSPSA Job Budget Line"; CurrFieldNo: Integer)
    begin
        with Rec do begin
            if CurrFieldNo <> FieldNo(Type) then begin
                exit;
            end;
            if Rec.Type = xRec.Type then begin
                exit;
            end;
            if not RecordMustBeChecked then begin
                exit;
            end;

            if ModificationIsNotAllowedBudgetLine(Rec) then begin
                Error(C_KVS_BudgetLineFieldError, FieldCaption(Type), Rec.GetLineNoAndUniquePos);
            end;
        end;
    end;

    [EventSubscriber(ObjectType::Table, 5026261, 'OnBeforeValidateEvent', 'No.', false, false)]
    internal procedure CheckUserPermissionBeforeValidateNoInBudgetLine(var Rec: Record "KVSPSA Job Budget Line"; var xRec: Record "KVSPSA Job Budget Line"; CurrFieldNo: Integer)
    begin
        with Rec do begin
            if CurrFieldNo <> FieldNo("No.") then begin
                exit;
            end;
            if Rec."No." = xRec."No." then begin
                exit;
            end;
            if not RecordMustBeChecked then begin
                exit;
            end;

            if ModificationIsNotAllowedBudgetLine(Rec) then begin
                Error(C_KVS_BudgetLineFieldError, FieldCaption("No."), Rec.GetLineNoAndUniquePos);
            end;
        end;
    end;

    [EventSubscriber(ObjectType::Table, 5026261, 'OnBeforeValidateEvent', 'Direct Unit Cost (LCY)', false, false)]
    internal procedure CheckUserPermissionBeforeValidateDirectUnitCostLCYInBudgetLine(var Rec: Record "KVSPSA Job Budget Line"; var xRec: Record "KVSPSA Job Budget Line"; CurrFieldNo: Integer)
    begin
        with Rec do begin
            if CurrFieldNo <> FieldNo("Direct Unit Cost (LCY)") then begin
                exit;
            end;
            if Rec."Direct Unit Cost (LCY)" = xRec."Direct Unit Cost (LCY)" then begin
                exit;
            end;
            if not RecordMustBeChecked then begin
                exit;
            end;

            if ModificationIsNotAllowedBudgetLine(Rec) then begin
                Error(C_KVS_BudgetLineFieldError, FieldCaption("Direct Unit Cost (LCY)"), Rec.GetLineNoAndUniquePos);
            end;
        end;
    end;

    [EventSubscriber(ObjectType::Table, 5026261, 'OnBeforeValidateEvent', 'Unit Cost (LCY)', false, false)]
    internal procedure CheckUserPermissionBeforeValidateUnitCostLCYInBudgetLine(var Rec: Record "KVSPSA Job Budget Line"; var xRec: Record "KVSPSA Job Budget Line"; CurrFieldNo: Integer)
    begin
        with Rec do begin
            if CurrFieldNo <> FieldNo("Unit Cost (LCY)") then begin
                exit;
            end;
            if Rec."Unit Cost (LCY)" = xRec."Unit Cost (LCY)" then begin
                exit;
            end;
            if not RecordMustBeChecked then begin
                exit;
            end;

            if ModificationIsNotAllowedBudgetLine(Rec) then begin
                Error(C_KVS_BudgetLineFieldError, FieldCaption("Unit Cost (LCY)"), Rec.GetLineNoAndUniquePos);
            end;
        end;
    end;

    [EventSubscriber(ObjectType::Table, 5026261, 'OnBeforeValidateEvent', 'Unit Price (LCY)', false, false)]
    internal procedure CheckUserPermissionBeforeValidateUnitPriceLCYInBudgetLine(var Rec: Record "KVSPSA Job Budget Line"; var xRec: Record "KVSPSA Job Budget Line"; CurrFieldNo: Integer)
    begin
        with Rec do begin
            if CurrFieldNo <> FieldNo("Unit Price (LCY)") then begin
                exit;
            end;
            if Rec."Unit Price (LCY)" = xRec."Unit Price (LCY)" then begin
                exit;
            end;
            if not RecordMustBeChecked then begin
                exit;
            end;

            if ModificationIsNotAllowedBudgetLine(Rec) then begin
                Error(C_KVS_BudgetLineFieldError, FieldCaption("Unit Price (LCY)"), Rec.GetLineNoAndUniquePos);
            end;
        end;
    end;

    [EventSubscriber(ObjectType::Table, 5026261, 'OnBeforeValidateEvent', 'Line Discount %', false, false)]
    internal procedure CheckUserPermissionBeforeValidateLineDiscountInBudgetLine(var Rec: Record "KVSPSA Job Budget Line"; var xRec: Record "KVSPSA Job Budget Line"; CurrFieldNo: Integer)
    begin
        with Rec do begin
            if CurrFieldNo <> FieldNo("Line Discount %") then begin
                exit;
            end;
            if Rec."Line Discount %" = xRec."Line Discount %" then begin
                exit;
            end;
            if not RecordMustBeChecked then begin
                exit;
            end;

            if ModificationIsNotAllowedBudgetLine(Rec) then begin
                Error(C_KVS_BudgetLineFieldError, FieldCaption("Line Discount %"), Rec.GetLineNoAndUniquePos);
            end;
        end;
    end;

    [EventSubscriber(ObjectType::Table, 5026261, 'OnBeforeValidateEvent', 'KVSPSAInvoicing Type', false, false)]
    internal procedure CheckUserPermissionBeforeValidateInvoicingTypeInBudgetLine(var Rec: Record "KVSPSA Job Budget Line"; var xRec: Record "KVSPSA Job Budget Line"; CurrFieldNo: Integer)
    begin
        with Rec do begin
            if CurrFieldNo <> FieldNo("KVSPSAInvoicing Type") then begin
                exit;
            end;
            if Rec."KVSPSAInvoicing Type" = xRec."KVSPSAInvoicing Type" then begin
                exit;
            end;
            if not RecordMustBeChecked then begin
                exit;
            end;

            if ModificationIsNotAllowedBudgetLine(Rec) then begin
                Error(C_KVS_BudgetLineFieldError, FieldCaption("KVSPSAInvoicing Type"), Rec.GetLineNoAndUniquePos);
            end;
        end;
    end;

    [EventSubscriber(ObjectType::Table, 5026261, 'OnBeforeValidateEvent', 'Invoicing Qty. per UOM', false, false)]
    internal procedure CheckUserPermissionBeforeValidateInvoicingQtyperUOMInBudgetLine(var Rec: Record "KVSPSA Job Budget Line"; var xRec: Record "KVSPSA Job Budget Line"; CurrFieldNo: Integer)
    begin
        with Rec do begin
            if CurrFieldNo <> FieldNo("Invoicing Qty. per UOM") then begin
                exit;
            end;
            if Rec."Invoicing Qty. per UOM" = xRec."Invoicing Qty. per UOM" then begin
                exit;
            end;
            if not RecordMustBeChecked then begin
                exit;
            end;

            if ModificationIsNotAllowedBudgetLine(Rec) then begin
                Error(C_KVS_BudgetLineFieldError, FieldCaption("Invoicing Qty. per UOM"), Rec.GetLineNoAndUniquePos);
            end;
        end;
    end;

    [EventSubscriber(ObjectType::Table, 5026261, 'OnBeforeValidateEvent', 'Invoicing Unit Cost (LCY)', false, false)]
    internal procedure CheckUserPermissionBeforeValidateInvoicingUnitCostLCYInBudgetLine(var Rec: Record "KVSPSA Job Budget Line"; var xRec: Record "KVSPSA Job Budget Line"; CurrFieldNo: Integer)
    begin
        with Rec do begin
            if CurrFieldNo <> FieldNo("Invoicing Unit Cost (LCY)") then begin
                exit;
            end;
            if Rec."Invoicing Unit Cost (LCY)" = xRec."Invoicing Unit Cost (LCY)" then begin
                exit;
            end;
            if not RecordMustBeChecked then begin
                exit;
            end;

            if ModificationIsNotAllowedBudgetLine(Rec) then begin
                Error(C_KVS_BudgetLineFieldError, FieldCaption("Invoicing Unit Cost (LCY)"), Rec.GetLineNoAndUniquePos);
            end;
        end;
    end;

    [EventSubscriber(ObjectType::Table, 5026261, 'OnBeforeValidateEvent', 'KVSPSAInvoicUnitOfMeasureCode', false, false)]
    internal procedure CheckUserPermissionBeforeValidateInvoicingUnitofMeasureCodeInBudgetLine(var Rec: Record "KVSPSA Job Budget Line"; var xRec: Record "KVSPSA Job Budget Line"; CurrFieldNo: Integer)
    begin
        with Rec do begin
            if CurrFieldNo <> FieldNo(KVSPSAInvoicUnitOfMeasureCode) then begin
                exit;
            end;
            if Rec.KVSPSAInvoicUnitOfMeasureCode = xRec.KVSPSAInvoicUnitOfMeasureCode then begin
                exit;
            end;
            if not RecordMustBeChecked then begin
                exit;
            end;

            if ModificationIsNotAllowedBudgetLine(Rec) then begin
                Error(C_KVS_BudgetLineFieldError, FieldCaption(KVSPSAInvoicUnitOfMeasureCode), Rec.GetLineNoAndUniquePos);
            end;
        end;
    end;

    [EventSubscriber(ObjectType::Table, 5026261, 'OnBeforeValidateEvent', 'Invoicing Qty. %', false, false)]
    internal procedure CheckUserPermissionBeforeValidateInvoicingQtyInBudgetLine(var Rec: Record "KVSPSA Job Budget Line"; var xRec: Record "KVSPSA Job Budget Line"; CurrFieldNo: Integer)
    begin
        with Rec do begin
            if CurrFieldNo <> FieldNo("Invoicing Qty. %") then begin
                exit;
            end;
            if Rec."Invoicing Qty. %" = xRec."Invoicing Qty. %" then begin
                exit;
            end;
            if not RecordMustBeChecked then begin
                exit;
            end;

            if ModificationIsNotAllowedBudgetLine(Rec) then begin
                Error(C_KVS_BudgetLineFieldError, FieldCaption("Invoicing Qty. %"), Rec.GetLineNoAndUniquePos);
            end;
        end;
    end;

    [EventSubscriber(ObjectType::Table, 5026261, 'OnBeforeValidateEvent', 'Sales Price in FCY', false, false)]
    internal procedure CheckUserPermissionBeforeValidateSalesPriceinFCYInBudgetLine(var Rec: Record "KVSPSA Job Budget Line"; var xRec: Record "KVSPSA Job Budget Line"; CurrFieldNo: Integer)
    begin
        with Rec do begin
            if CurrFieldNo <> FieldNo("Sales Price in FCY") then begin
                exit;
            end;
            if Rec."Sales Price in FCY" = xRec."Sales Price in FCY" then begin
                exit;
            end;
            if not RecordMustBeChecked then begin
                exit;
            end;

            if ModificationIsNotAllowedBudgetLine(Rec) then begin
                Error(C_KVS_BudgetLineFieldError, FieldCaption("Sales Price in FCY"), Rec.GetLineNoAndUniquePos);
            end;
        end;
    end;

    [EventSubscriber(ObjectType::Table, 5026261, 'OnBeforeValidateEvent', 'Unit Price (ICY)', false, false)]
    internal procedure CheckUserPermissionBeforeValidateUnitPriceICYInBudgetLine(var Rec: Record "KVSPSA Job Budget Line"; var xRec: Record "KVSPSA Job Budget Line"; CurrFieldNo: Integer)
    begin
        with Rec do begin
            if CurrFieldNo <> FieldNo("Unit Price (ICY)") then begin
                exit;
            end;
            if Rec."Unit Price (ICY)" = xRec."Unit Price (ICY)" then begin
                exit;
            end;
            if not RecordMustBeChecked then begin
                exit;
            end;

            if ModificationIsNotAllowedBudgetLine(Rec) then begin
                Error(C_KVS_BudgetLineFieldError, FieldCaption("Unit Price (ICY)"), Rec.GetLineNoAndUniquePos);
            end;
        end;
    end;

    [EventSubscriber(ObjectType::Table, 5026261, 'OnBeforeValidateEvent', 'Sales Unit Cost', false, false)]
    internal procedure CheckUserPermissionBeforeValidateSalesUnitCostInBudgetLine(var Rec: Record "KVSPSA Job Budget Line"; var xRec: Record "KVSPSA Job Budget Line"; CurrFieldNo: Integer)
    begin
        with Rec do begin
            if CurrFieldNo <> FieldNo("Sales Unit Cost") then begin
                exit;
            end;
            if Rec."Sales Unit Cost" = xRec."Sales Unit Cost" then begin
                exit;
            end;
            if not RecordMustBeChecked then begin
                exit;
            end;

            if ModificationIsNotAllowedBudgetLine(Rec) then begin
                Error(C_KVS_BudgetLineFieldError, FieldCaption("Sales Unit Cost"), Rec.GetLineNoAndUniquePos);
            end;
        end;
    end;

    [EventSubscriber(ObjectType::Table, 5026261, 'OnBeforeValidateEvent', 'Purch. Unit Price', false, false)]
    internal procedure CheckUserPermissionBeforeValidatePurchUnitPriceInBudgetLine(var Rec: Record "KVSPSA Job Budget Line"; var xRec: Record "KVSPSA Job Budget Line"; CurrFieldNo: Integer)
    begin
        with Rec do begin
            if CurrFieldNo <> FieldNo("Purch. Unit Price") then begin
                exit;
            end;
            if Rec."Purch. Unit Price" = xRec."Purch. Unit Price" then begin
                exit;
            end;
            if not RecordMustBeChecked then begin
                exit;
            end;

            if ModificationIsNotAllowedBudgetLine(Rec) then begin
                Error(C_KVS_BudgetLineFieldError, FieldCaption("Purch. Unit Price"), Rec.GetLineNoAndUniquePos);
            end;
        end;
    end;

    local procedure SetJobLost(var JobVar: Record Job)
    var
        UserSetupLoc: Record "User Setup";
        JobLossReasonLoc: Record "HISJob Loss Reason";
    begin
        if CheckActivatedBySetup and
           not UserHasPermission
        then begin
            Error(C_KVS_NoAllowancetoChangeStatusErr, UserSetupLoc.FieldCaption("HISAllow Job Status Change"));
        end;

        if not (JobVar.Status in [JobVar.Status::Quote, JobVar.Status::Planning, JobVar.Status::Lost]) then begin
            JobVar.FieldError(Status);
        end;

        JobLossReasonLoc.Reset;
        JobLossReasonLoc.Code := JobVar."HISJob Loss Reason Code";
        if PAGE.RunModal(0, JobLossReasonLoc) <> ACTION::LookupOK then begin
            if JobVar.Status = JobVar.Status::Lost then begin
                if Confirm(C_KVS_ResetStatusQst, false, JobVar.FieldCaption("HISJob Loss Reason Code")) then begin
                    JobVar."HISJob Loss Reason Code" := '';
                    JobVar.Validate(Status, JobVar.Status::Quote);
                    JobVar.Modify(true);
                    exit;
                end;
            end;
            exit;
        end;

        JobVar."HISJob Loss Reason Code" := JobLossReasonLoc.Code;
        JobVar.Validate(Status, JobVar.Status::Lost);
        JobVar.Modify(true);
    end;

    [EventSubscriber(ObjectType::Page, 88, 'OnAfterActionEvent', 'SetLoss', false, false)]
    local procedure SetJobLossOnJobCard(var Rec: Record Job)
    begin
        SetJobLost(Rec);
    end;

    [EventSubscriber(ObjectType::Table, 38, 'OnAfterValidateEvent', 'KVSPSAJob No.', false, false)]
    local procedure CheckFinalInvoiceInJobAfterValidateJobNoInPurchaseHeader(var Rec: Record "Purchase Header"; var xRec: Record "Purchase Header"; CurrFieldNo: Integer)
    begin
        if Rec."Document Type" = Rec."Document Type"::Order then begin
            CheckFinalInvoiceInJob(Rec."KVSPSAJob No.", xRec."KVSPSAJob No.");
        end;
    end;

    [EventSubscriber(ObjectType::Table, 39, 'OnAfterValidateEvent', 'Job No.', false, false)]
    local procedure CheckFinalInvoiceInJobAfterValidateJobNoInPurchaseLine(var Rec: Record "Purchase Line"; var xRec: Record "Purchase Line"; CurrFieldNo: Integer)
    var
        PurchaseHeaderLoc: Record "Purchase Header";
    begin
        if Rec."Document Type" = Rec."Document Type"::Order then begin
            // skip CheckFinalInvoiceInJob if message is already displayed on purchase header
            PurchaseHeaderLoc.Get(Rec."Document Type", Rec."Document No.");
            if PurchaseHeaderLoc."KVSPSAJob No." <> Rec."Job No." then begin
                CheckFinalInvoiceInJob(Rec."Job No.", xRec."Job No.");
            end;
        end;
    end;

    local procedure CheckFinalInvoiceInJob(JobNoPar: Code[20]; xRecJobNoPar: Code[20])
    var
        JobLoc: Record Job;
    begin
        if (JobNoPar = '') or
           (xRecJobNoPar = JobNoPar)
        then begin
            exit;
        end;

        JobLoc.Get(JobNoPar);
        if JobLoc."kvspsaclosing Invoice Created" then begin
            if not Confirm(C_KVS_JobFinalInvoiceErr, false, JobNoPar) then begin
                Error(C_KVS_CancelByUserErr);
            end;
        end;
    end;

    [EventSubscriber(ObjectType::Table, 36, 'OnCheckSalesPostRestrictions', '', false, false)]
    local procedure CheckJobPostingSetupCheckSalesPostRestrictions(var Sender: Record "Sales Header")
    begin
        CheckJobSalesSetup(Sender);
    end;

    [EventSubscriber(ObjectType::Table, 38, 'OnCheckPurchasePostRestrictions', '', false, false)]
    local procedure CheckJobPostingSetupCheckPurchasePostRestrictions(var Sender: Record "Purchase Header")
    begin
        CheckJobPurchaseSetup(Sender);
    end;

    local procedure CheckJobSalesSetup(SalesHeaderPar: Record "Sales Header")
    var
        SalesReceivablesSetupLoc: Record "Sales & Receivables Setup";
        UserSetupLoc: Record "User Setup";
        SalesLineLoc: Record "Sales Line";
        LinewithoutJobFoundLoc: Boolean;
    begin
        SalesReceivablesSetupLoc.Get;
        if not SalesReceivablesSetupLoc."HISNo Document Posting wo Job No." then begin
            exit;
        end;

        UserSetupLoc.Get(UserId);
        if UserSetupLoc."HISAllow Sales Posting wo Job No." then begin
            exit;
        end;

        SalesLineLoc.Reset;
        SalesLineLoc.SetRange("Document Type", SalesHeaderPar."Document Type");
        SalesLineLoc.SetRange("Document No.", SalesHeaderPar."No.");
        SalesLineLoc.SetRange(Type, SalesLineLoc.Type::"G/L Account", SalesLineLoc.Type::Resource);
        SalesLineLoc.SetFilter("No.", '<>%1', '');
        SalesLineLoc.SetRange("Job No.", '');

        if SalesHeaderPar.Ship then begin
            SalesLineLoc.SetFilter("Qty. to Ship", '<>0');
            LinewithoutJobFoundLoc := not SalesLineLoc.IsEmpty;
            SalesLineLoc.SetRange("Qty. to Ship");
        end;

        if not LinewithoutJobFoundLoc then begin
            if SalesHeaderPar.Invoice then begin
                SalesLineLoc.SetFilter("Qty. to Invoice", '<>0');
                LinewithoutJobFoundLoc := not SalesLineLoc.IsEmpty;
                SalesLineLoc.SetRange("Qty. to Invoice");
            end;
        end;
        if not LinewithoutJobFoundLoc then begin
            if SalesHeaderPar.Receive then begin
                SalesLineLoc.SetFilter("Return Qty. to Receive", '<>0');
                LinewithoutJobFoundLoc := not SalesLineLoc.IsEmpty;
                SalesLineLoc.SetRange("Return Qty. to Receive");
            end;
        end;

        if LinewithoutJobFoundLoc then begin
            Error(C_KVS_JobLinkMissingErr, SalesHeaderPar."Document Type", SalesHeaderPar."No.");
        end;
    end;

    local procedure CheckJobPurchaseSetup(PurchaseHeaderPar: Record "Purchase Header")
    var
        PurchasesPayablesSetupLoc: Record "Purchases & Payables Setup";
        UserSetupLoc: Record "User Setup";
        PurchaseLineLoc: Record "Purchase Line";
        LinewithoutJobFoundLoc: Boolean;
    begin
        PurchasesPayablesSetupLoc.Get;
        if not PurchasesPayablesSetupLoc."HISNo Document Posting wo Job No." then begin
            exit;
        end;

        UserSetupLoc.Get(UserId);
        if UserSetupLoc."HISAllow Purch Posting wo Job No." then begin
            exit;
        end;

        PurchaseLineLoc.Reset;
        PurchaseLineLoc.SetRange("Document Type", PurchaseHeaderPar."Document Type");
        PurchaseLineLoc.SetRange("Document No.", PurchaseHeaderPar."No.");
        PurchaseLineLoc.SetRange(Type, PurchaseLineLoc.Type::"G/L Account", PurchaseLineLoc.Type::Resource);
        PurchaseLineLoc.SetFilter("No.", '<>%1', '');
        PurchaseLineLoc.SetRange("Job No.", '');

        if PurchaseHeaderPar.Receive then begin
            PurchaseLineLoc.SetFilter("Qty. to Receive", '<>0');
            LinewithoutJobFoundLoc := not PurchaseLineLoc.IsEmpty;
            PurchaseLineLoc.SetRange("Qty. to Receive");
        end;

        if not LinewithoutJobFoundLoc then begin
            if PurchaseHeaderPar.Invoice then begin
                PurchaseLineLoc.SetFilter("Qty. to Invoice", '<>0');
                LinewithoutJobFoundLoc := not PurchaseLineLoc.IsEmpty;
                PurchaseLineLoc.SetRange("Qty. to Invoice");
            end;
        end;
        if not LinewithoutJobFoundLoc then begin
            if PurchaseHeaderPar.Ship then begin
                PurchaseLineLoc.SetFilter("Return Qty. to Ship", '<>0');
                LinewithoutJobFoundLoc := not PurchaseLineLoc.IsEmpty;
                PurchaseLineLoc.SetRange("Return Qty. to Ship");
            end;
        end;

        if LinewithoutJobFoundLoc then begin
            Error(C_KVS_JobLinkMissingErr, PurchaseHeaderPar."Document Type", PurchaseHeaderPar."No.");
        end;
    end;
}

