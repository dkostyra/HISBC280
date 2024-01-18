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
        SingleInstanceMgt: Codeunit "Single Instance Mgt";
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

    [EventSubscriber(ObjectType::Table, 167, 'OnBeforeValidateEvent', 'Job Posting in Quote', false, false)]
    local procedure CheckUserPermOnJobPostingBeforeValidateInJob(var Rec: Record Job; var xRec: Record Job; CurrFieldNo: Integer)
    var
        UserSetupLoc: Record "User Setup";
    begin
        if Rec."Job Posting in Quote" = xRec."Job Posting in Quote" then begin
            exit;
        end;
        UserSetupLoc.Get(UserId);
        if not UserSetupLoc."Allow Job Posting Quote Change" then begin
            Error(C_KVS_NoAllowancetoChangePostingQuoteErr, UserSetupLoc.FieldCaption("Allow Job Posting Quote Change"), Rec.FieldCaption("Job Posting in Quote"));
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

        Error(C_KVS_NoAllowancetoChangeStatusErr, UserSetupLoc.FieldCaption("Allow Job Status Change"));
    end;

    [EventSubscriber(ObjectType::Table, 5026262, 'OnBeforeInsertEvent', '', false, false)]
    local procedure CheckUserPermissionBeforeInsertBudgetEntry(var Rec: Record "PSA Job Budget Entry"; RunTrigger: Boolean)
    begin
        if ModificationIsNotAllowedBudgetEntry(Rec) then begin
            Error(C_KVS_BudgetEntryError);
        end;
    end;

    [EventSubscriber(ObjectType::Table, 5026262, 'OnBeforeDeleteEvent', '', false, false)]
    local procedure CheckUserPermissionBeforeDeleteBudgetEntry(var Rec: Record "PSA Job Budget Entry"; RunTrigger: Boolean)
    begin
        if ModificationIsNotAllowedBudgetEntry(Rec) then begin
            Error(C_KVS_BudgetEntryError);
        end;
    end;

    [Scope('Internal')]
    procedure CheckUserPermissionBeforeModificationBudgetEntry(var Rec: Record "PSA Job Budget Entry"; var xRec: Record "PSA Job Budget Entry"; RunTrigger: Boolean)
    var
        RealxRec: Record "PSA Job Budget Entry";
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
        AddField(Rec.FieldNo("Overhead Level 1 (LCY)"));
        AddField(Rec.FieldNo("Overhead Level 2 (LCY)"));
        AddField(Rec.FieldNo("Administration Overhead (LCY)"));
        AddField(Rec.FieldNo("Sales Overhead (LCY)"));
        AddField(Rec.FieldNo("Risk Overhead (LCY)"));
        AddField(Rec.FieldNo("Interest Overhead (LCY)"));
        AddField(Rec.FieldNo("Total Cost with Overhead (LCY)"));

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
    local procedure CheckUserPermissionBeforeInsertPSPLine(var Rec: Record "PSA Job PSP Line"; RunTrigger: Boolean)
    begin
        if ModificationIsNotAllowedPSPLine(Rec) then begin
            Error(C_KVS_PSPLineError, Rec.GetLineNoAndUniquePos);
        end;
    end;

    [EventSubscriber(ObjectType::Table, 5026264, 'OnBeforeDeleteEvent', '', false, false)]
    local procedure CheckUserPermissionBeforeDeletePSPLine(var Rec: Record "PSA Job PSP Line"; RunTrigger: Boolean)
    begin
        if ModificationIsNotAllowedPSPLine(Rec) then begin
            Error(C_KVS_PSPLineError, Rec.GetLineNoAndUniquePos);
        end;
    end;

    [Scope('Internal')]
    procedure CheckUserPermissionBeforeModificationPSPLine(var Rec: Record "PSA Job PSP Line"; var xRec: Record "PSA Job PSP Line"; RunTrigger: Boolean)
    var
        RealxRec: Record "PSA Job PSP Line";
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
            AddField(FieldNo("Invoicing Unit of Measure Code"));
            AddField(FieldNo("Unit of Measure Code"));
            AddField(FieldNo("Line Discount %"));
            AddField(FieldNo("Line Discount Amount (LCY)"));
            AddField(FieldNo("Cost Factor"));
            AddField(FieldNo(Status));
            AddField(FieldNo("Unit Price (ICY)"));
            AddField(FieldNo("Total Price (ICY)"));
            AddField(FieldNo("Line Discount Amount (ICY)"));
            AddField(FieldNo("PSP Overhead Level 1 (LCY)"));
            AddField(FieldNo("PSP Overhead Level 2 (LCY)"));
            AddField(FieldNo("PSP Administration Oh. (LCY)"));
            AddField(FieldNo("PSP Sales Overhead (LCY)"));
            AddField(FieldNo("PSP Risk Overhead (LCY)"));
            AddField(FieldNo("PSP Interest Overhead (LCY)"));
            AddField(FieldNo("PSP Total Cost with Oh. (LCY)"));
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
    local procedure CheckUserPermissionBeforeInsertBudgetline(var Rec: Record "PSA Job Budget Line"; RunTrigger: Boolean)
    begin
        if ModificationIsNotAllowedBudgetLine(Rec) then begin
            Error(C_KVS_BudgetLineError, Rec.GetLineNoAndUniquePos);
        end;
    end;

    [EventSubscriber(ObjectType::Table, 5026261, 'OnBeforeDeleteEvent', '', false, false)]
    local procedure CheckUserPermissionBeforeDeleteBudgetLine(var Rec: Record "PSA Job Budget Line"; RunTrigger: Boolean)
    begin
        if ModificationIsNotAllowedBudgetLine(Rec) then begin
            Error(C_KVS_BudgetLineError, Rec.GetLineNoAndUniquePos);
        end;
    end;

    [Scope('Internal')]
    procedure CheckUserPermissionBeforeModificationBudgetLine(var Rec: Record "PSA Job Budget Line"; var xRec: Record "PSA Job Budget Line"; RunTrigger: Boolean)
    var
        RealxRec: Record "PSA Job Budget Line";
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
            AddField(FieldNo("Invoicing Type"));
            AddField(FieldNo("Invoicing Qty. per UOM"));
            AddField(FieldNo("Invoicing Unit Cost (LCY)"));
            AddField(FieldNo("Invoicing Unit of Measure Code"));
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

    local procedure ModificationIsNotAllowedBudgetEntry(var PSAJobBudgetEntryVar: Record "PSA Job Budget Entry"): Boolean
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

    local procedure ModificationIsNotAllowedPSPLine(var PSAJobPSPLineVar: Record "PSA Job PSP Line"): Boolean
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

    local procedure ModificationIsNotAllowedBudgetLine(var PSAJobBudgetLineVar: Record "PSA Job Budget Line"): Boolean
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
        exit(JobsSetup."Budget Block in Order");
    end;

    local procedure UserHasPermission(): Boolean
    var
        UserSetupLoc: Record "User Setup";
    begin
        UserSetupLoc.Get(UserId);
        exit(UserSetupLoc."Allow Job Status Change");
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
    [Scope('Internal')]
    procedure CheckUserPermissionBeforeValidateQuantityBaseInBudgetEntry(var Rec: Record "PSA Job Budget Entry"; var xRec: Record "PSA Job Budget Entry"; CurrFieldNo: Integer)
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
    [Scope('Internal')]
    procedure CheckUserPermissionBeforeValidateTotalCostLCYInBudgetEntry(var Rec: Record "PSA Job Budget Entry"; var xRec: Record "PSA Job Budget Entry"; CurrFieldNo: Integer)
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
    [Scope('Internal')]
    procedure CheckUserPermissionBeforeValidateTotalPriceLCYInBudgetEntry(var Rec: Record "PSA Job Budget Entry"; var xRec: Record "PSA Job Budget Entry"; CurrFieldNo: Integer)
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
    [Scope('Internal')]
    procedure CheckUserPermissionBeforeValidateLineDiscountInBudgetEntry(var Rec: Record "PSA Job Budget Entry"; var xRec: Record "PSA Job Budget Entry"; CurrFieldNo: Integer)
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
    [Scope('Internal')]
    procedure CheckUserPermissionBeforeValidateLineDiscountAmountLCYInBudgetEntry(var Rec: Record "PSA Job Budget Entry"; var xRec: Record "PSA Job Budget Entry"; CurrFieldNo: Integer)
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
    [Scope('Internal')]
    procedure CheckUserPermissionBeforeValidateQuantityInBudgetEntry(var Rec: Record "PSA Job Budget Entry"; var xRec: Record "PSA Job Budget Entry"; CurrFieldNo: Integer)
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
    [Scope('Internal')]
    procedure CheckUserPermissionBeforeValidateTotalPriceICYInBudgetEntry(var Rec: Record "PSA Job Budget Entry"; var xRec: Record "PSA Job Budget Entry"; CurrFieldNo: Integer)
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
    [Scope('Internal')]
    procedure CheckUserPermissionBeforeValidateLineDiscountAmountICYInBudgetEntry(var Rec: Record "PSA Job Budget Entry"; var xRec: Record "PSA Job Budget Entry"; CurrFieldNo: Integer)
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

    [EventSubscriber(ObjectType::Table, 5026262, 'OnBeforeValidateEvent', 'Overhead Level 1 (LCY)', false, false)]
    [Scope('Internal')]
    procedure CheckUserPermissionBeforeValidateOverheadLevel1LCYInBudgetEntry(var Rec: Record "PSA Job Budget Entry"; var xRec: Record "PSA Job Budget Entry"; CurrFieldNo: Integer)
    begin
        with Rec do begin
            if CurrFieldNo <> FieldNo("Overhead Level 1 (LCY)") then begin
                exit;
            end;
            if Rec."Overhead Level 1 (LCY)" = xRec."Overhead Level 1 (LCY)" then begin
                exit;
            end;
            if not RecordMustBeChecked then begin
                exit;
            end;

            if ModificationIsNotAllowedBudgetEntry(Rec) then begin
                Error(C_KVS_BudgetEntryFieldError, FieldCaption("Overhead Level 1 (LCY)"));
            end;
        end;
    end;

    [EventSubscriber(ObjectType::Table, 5026262, 'OnBeforeValidateEvent', 'Overhead Level 2 (LCY)', false, false)]
    [Scope('Internal')]
    procedure CheckUserPermissionBeforeValidateOverheadLevel2LCYInBudgetEntry(var Rec: Record "PSA Job Budget Entry"; var xRec: Record "PSA Job Budget Entry"; CurrFieldNo: Integer)
    begin
        with Rec do begin
            if CurrFieldNo <> FieldNo("Overhead Level 2 (LCY)") then begin
                exit;
            end;
            if Rec."Overhead Level 2 (LCY)" = xRec."Overhead Level 2 (LCY)" then begin
                exit;
            end;
            if not RecordMustBeChecked then begin
                exit;
            end;

            if ModificationIsNotAllowedBudgetEntry(Rec) then begin
                Error(C_KVS_BudgetEntryFieldError, FieldCaption("Overhead Level 2 (LCY)"));
            end;
        end;
    end;

    [EventSubscriber(ObjectType::Table, 5026262, 'OnBeforeValidateEvent', 'Administration Overhead (LCY)', false, false)]
    [Scope('Internal')]
    procedure CheckUserPermissionBeforeValidateAdministrationOverheadLCYInBudgetEntry(var Rec: Record "PSA Job Budget Entry"; var xRec: Record "PSA Job Budget Entry"; CurrFieldNo: Integer)
    begin
        with Rec do begin
            if CurrFieldNo <> FieldNo("Administration Overhead (LCY)") then begin
                exit;
            end;
            if Rec."Administration Overhead (LCY)" = xRec."Administration Overhead (LCY)" then begin
                exit;
            end;
            if not RecordMustBeChecked then begin
                exit;
            end;

            if ModificationIsNotAllowedBudgetEntry(Rec) then begin
                Error(C_KVS_BudgetEntryFieldError, FieldCaption("Administration Overhead (LCY)"));
            end;
        end;
    end;

    [EventSubscriber(ObjectType::Table, 5026262, 'OnBeforeValidateEvent', 'Sales Overhead (LCY)', false, false)]
    [Scope('Internal')]
    procedure CheckUserPermissionBeforeValidateSalesOverheadLCYInBudgetEntry(var Rec: Record "PSA Job Budget Entry"; var xRec: Record "PSA Job Budget Entry"; CurrFieldNo: Integer)
    begin
        with Rec do begin
            if CurrFieldNo <> FieldNo("Sales Overhead (LCY)") then begin
                exit;
            end;
            if Rec."Sales Overhead (LCY)" = xRec."Sales Overhead (LCY)" then begin
                exit;
            end;
            if not RecordMustBeChecked then begin
                exit;
            end;

            if ModificationIsNotAllowedBudgetEntry(Rec) then begin
                Error(C_KVS_BudgetEntryFieldError, FieldCaption("Sales Overhead (LCY)"));
            end;
        end;
    end;

    [EventSubscriber(ObjectType::Table, 5026262, 'OnBeforeValidateEvent', 'Risk Overhead (LCY)', false, false)]
    [Scope('Internal')]
    procedure CheckUserPermissionBeforeValidateRiskOverheadLCYInBudgetEntry(var Rec: Record "PSA Job Budget Entry"; var xRec: Record "PSA Job Budget Entry"; CurrFieldNo: Integer)
    begin
        with Rec do begin
            if CurrFieldNo <> FieldNo("Risk Overhead (LCY)") then begin
                exit;
            end;
            if Rec."Risk Overhead (LCY)" = xRec."Risk Overhead (LCY)" then begin
                exit;
            end;
            if not RecordMustBeChecked then begin
                exit;
            end;

            if ModificationIsNotAllowedBudgetEntry(Rec) then begin
                Error(C_KVS_BudgetEntryFieldError, FieldCaption("Risk Overhead (LCY)"));
            end;
        end;
    end;

    [EventSubscriber(ObjectType::Table, 5026262, 'OnBeforeValidateEvent', 'Interest Overhead (LCY)', false, false)]
    [Scope('Internal')]
    procedure CheckUserPermissionBeforeValidateInterestOverheadLCYInBudgetEntry(var Rec: Record "PSA Job Budget Entry"; var xRec: Record "PSA Job Budget Entry"; CurrFieldNo: Integer)
    begin
        with Rec do begin
            if CurrFieldNo <> FieldNo("Interest Overhead (LCY)") then begin
                exit;
            end;
            if Rec."Interest Overhead (LCY)" = xRec."Interest Overhead (LCY)" then begin
                exit;
            end;
            if not RecordMustBeChecked then begin
                exit;
            end;

            if ModificationIsNotAllowedBudgetEntry(Rec) then begin
                Error(C_KVS_BudgetEntryFieldError, FieldCaption("Interest Overhead (LCY)"));
            end;
        end;
    end;

    [EventSubscriber(ObjectType::Table, 5026262, 'OnBeforeValidateEvent', 'Total Cost with Overhead (LCY)', false, false)]
    [Scope('Internal')]
    procedure CheckUserPermissionBeforeValidateTotalCostwithOverheadLCYInBudgetEntry(var Rec: Record "PSA Job Budget Entry"; var xRec: Record "PSA Job Budget Entry"; CurrFieldNo: Integer)
    begin
        with Rec do begin
            if CurrFieldNo <> FieldNo("Total Cost with Overhead (LCY)") then begin
                exit;
            end;
            if Rec."Total Cost with Overhead (LCY)" = xRec."Total Cost with Overhead (LCY)" then begin
                exit;
            end;
            if not RecordMustBeChecked then begin
                exit;
            end;

            if ModificationIsNotAllowedBudgetEntry(Rec) then begin
                Error(C_KVS_BudgetEntryFieldError, FieldCaption("Total Cost with Overhead (LCY)"));
            end;
        end;
    end;

    [EventSubscriber(ObjectType::Table, 5026264, 'OnBeforeValidateEvent', 'Type', false, false)]
    [Scope('Internal')]
    procedure CheckUserPermissionBeforeValidateTypeInPSPLine(var Rec: Record "PSA Job PSP Line"; var xRec: Record "PSA Job PSP Line"; CurrFieldNo: Integer)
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
    [Scope('Internal')]
    procedure CheckUserPermissionBeforeValidateNoInPSPLine(var Rec: Record "PSA Job PSP Line"; var xRec: Record "PSA Job PSP Line"; CurrFieldNo: Integer)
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
    [Scope('Internal')]
    procedure CheckUserPermissionBeforeValidateQuantityInPSPLine(var Rec: Record "PSA Job PSP Line"; var xRec: Record "PSA Job PSP Line"; CurrFieldNo: Integer)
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
    [Scope('Internal')]
    procedure CheckUserPermissionBeforeValidateDirectUnitCostLCYInPSPLine(var Rec: Record "PSA Job PSP Line"; var xRec: Record "PSA Job PSP Line"; CurrFieldNo: Integer)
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
    [Scope('Internal')]
    procedure CheckUserPermissionBeforeValidateUnitCostLCYInPSPLine(var Rec: Record "PSA Job PSP Line"; var xRec: Record "PSA Job PSP Line"; CurrFieldNo: Integer)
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
    [Scope('Internal')]
    procedure CheckUserPermissionBeforeValidateUnitPriceLCYInPSPLine(var Rec: Record "PSA Job PSP Line"; var xRec: Record "PSA Job PSP Line"; CurrFieldNo: Integer)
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
    [Scope('Internal')]
    procedure CheckUserPermissionBeforeValidateManualUnitPriceInPSPLine(var Rec: Record "PSA Job PSP Line"; var xRec: Record "PSA Job PSP Line"; CurrFieldNo: Integer)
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
    [Scope('Internal')]
    procedure CheckUserPermissionBeforeValidateTotalCostLCYInPSPLine(var Rec: Record "PSA Job PSP Line"; var xRec: Record "PSA Job PSP Line"; CurrFieldNo: Integer)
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
    [Scope('Internal')]
    procedure CheckUserPermissionBeforeValidateTotalPriceLCYInPSPLine(var Rec: Record "PSA Job PSP Line"; var xRec: Record "PSA Job PSP Line"; CurrFieldNo: Integer)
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
    [Scope('Internal')]
    procedure CheckUserPermissionBeforeValidateInvoicingQuantityInPSPLine(var Rec: Record "PSA Job PSP Line"; var xRec: Record "PSA Job PSP Line"; CurrFieldNo: Integer)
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
    [Scope('Internal')]
    procedure CheckUserPermissionBeforeValidateManualInvoicingQuantityInPSPLine(var Rec: Record "PSA Job PSP Line"; var xRec: Record "PSA Job PSP Line"; CurrFieldNo: Integer)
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

    [EventSubscriber(ObjectType::Table, 5026264, 'OnBeforeValidateEvent', 'Invoicing Unit of Measure Code', false, false)]
    [Scope('Internal')]
    procedure CheckUserPermissionBeforeValidateInvoicingUnitofMeasureCodeInPSPLine(var Rec: Record "PSA Job PSP Line"; var xRec: Record "PSA Job PSP Line"; CurrFieldNo: Integer)
    begin
        with Rec do begin
            if CurrFieldNo <> FieldNo("Invoicing Unit of Measure Code") then begin
                exit;
            end;
            if Rec."Invoicing Unit of Measure Code" = xRec."Invoicing Unit of Measure Code" then begin
                exit;
            end;
            if not RecordMustBeChecked then begin
                exit;
            end;

            if ModificationIsNotAllowedPSPLine(Rec) then begin
                Error(C_KVS_PSPLineFieldError, FieldCaption("Invoicing Unit of Measure Code"), Rec.GetLineNoAndUniquePos);
            end;
        end;
    end;

    [EventSubscriber(ObjectType::Table, 5026264, 'OnBeforeValidateEvent', 'Unit of Measure Code', false, false)]
    [Scope('Internal')]
    procedure CheckUserPermissionBeforeValidateUnitofMeasureCodeInPSPLine(var Rec: Record "PSA Job PSP Line"; var xRec: Record "PSA Job PSP Line"; CurrFieldNo: Integer)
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
    [Scope('Internal')]
    procedure CheckUserPermissionBeforeValidateLineDiscountInPSPLine(var Rec: Record "PSA Job PSP Line"; var xRec: Record "PSA Job PSP Line"; CurrFieldNo: Integer)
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
    [Scope('Internal')]
    procedure CheckUserPermissionBeforeValidateLineDiscountAmountLCYInPSPLine(var Rec: Record "PSA Job PSP Line"; var xRec: Record "PSA Job PSP Line"; CurrFieldNo: Integer)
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
    [Scope('Internal')]
    procedure CheckUserPermissionBeforeValidateCostFactorInPSPLine(var Rec: Record "PSA Job PSP Line"; var xRec: Record "PSA Job PSP Line"; CurrFieldNo: Integer)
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
    [Scope('Internal')]
    procedure CheckUserPermissionBeforeValidateStatusInPSPLine(var Rec: Record "PSA Job PSP Line"; var xRec: Record "PSA Job PSP Line"; CurrFieldNo: Integer)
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
    [Scope('Internal')]
    procedure CheckUserPermissionBeforeValidateUnitPriceICYInPSPLine(var Rec: Record "PSA Job PSP Line"; var xRec: Record "PSA Job PSP Line"; CurrFieldNo: Integer)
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
    [Scope('Internal')]
    procedure CheckUserPermissionBeforeValidateTotalPriceICYInPSPLine(var Rec: Record "PSA Job PSP Line"; var xRec: Record "PSA Job PSP Line"; CurrFieldNo: Integer)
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
    [Scope('Internal')]
    procedure CheckUserPermissionBeforeValidateLineDiscountAmountICYInPSPLine(var Rec: Record "PSA Job PSP Line"; var xRec: Record "PSA Job PSP Line"; CurrFieldNo: Integer)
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

    [EventSubscriber(ObjectType::Table, 5026264, 'OnBeforeValidateEvent', 'PSP Overhead Level 1 (LCY)', false, false)]
    [Scope('Internal')]
    procedure CheckUserPermissionBeforeValidatePSPOverheadLevel1LCYInPSPLine(var Rec: Record "PSA Job PSP Line"; var xRec: Record "PSA Job PSP Line"; CurrFieldNo: Integer)
    begin
        with Rec do begin
            if CurrFieldNo <> FieldNo("PSP Overhead Level 1 (LCY)") then begin
                exit;
            end;
            if Rec."PSP Overhead Level 1 (LCY)" = xRec."PSP Overhead Level 1 (LCY)" then begin
                exit;
            end;
            if not RecordMustBeChecked then begin
                exit;
            end;

            if ModificationIsNotAllowedPSPLine(Rec) then begin
                Error(C_KVS_PSPLineFieldError, FieldCaption("PSP Overhead Level 1 (LCY)"), Rec.GetLineNoAndUniquePos);
            end;
        end;
    end;

    [EventSubscriber(ObjectType::Table, 5026264, 'OnBeforeValidateEvent', 'PSP Overhead Level 2 (LCY)', false, false)]
    [Scope('Internal')]
    procedure CheckUserPermissionBeforeValidatePSPOverheadLevel2LCYInPSPLine(var Rec: Record "PSA Job PSP Line"; var xRec: Record "PSA Job PSP Line"; CurrFieldNo: Integer)
    begin
        with Rec do begin
            if CurrFieldNo <> FieldNo("PSP Overhead Level 2 (LCY)") then begin
                exit;
            end;
            if Rec."PSP Overhead Level 2 (LCY)" = xRec."PSP Overhead Level 2 (LCY)" then begin
                exit;
            end;
            if not RecordMustBeChecked then begin
                exit;
            end;

            if ModificationIsNotAllowedPSPLine(Rec) then begin
                Error(C_KVS_PSPLineFieldError, FieldCaption("PSP Overhead Level 2 (LCY)"), Rec.GetLineNoAndUniquePos);
            end;
        end;
    end;

    [EventSubscriber(ObjectType::Table, 5026264, 'OnBeforeValidateEvent', 'PSP Administration Oh. (LCY)', false, false)]
    [Scope('Internal')]
    procedure CheckUserPermissionBeforeValidatePSPAdministrationOhLCYInPSPLine(var Rec: Record "PSA Job PSP Line"; var xRec: Record "PSA Job PSP Line"; CurrFieldNo: Integer)
    begin
        with Rec do begin
            if CurrFieldNo <> FieldNo("PSP Administration Oh. (LCY)") then begin
                exit;
            end;
            if Rec."PSP Administration Oh. (LCY)" = xRec."PSP Administration Oh. (LCY)" then begin
                exit;
            end;
            if not RecordMustBeChecked then begin
                exit;
            end;

            if ModificationIsNotAllowedPSPLine(Rec) then begin
                Error(C_KVS_PSPLineFieldError, FieldCaption("PSP Administration Oh. (LCY)"), Rec.GetLineNoAndUniquePos);
            end;
        end;
    end;

    [EventSubscriber(ObjectType::Table, 5026264, 'OnBeforeValidateEvent', 'PSP Sales Overhead (LCY)', false, false)]
    [Scope('Internal')]
    procedure CheckUserPermissionBeforeValidatePSPSalesOverheadLCYInPSPLine(var Rec: Record "PSA Job PSP Line"; var xRec: Record "PSA Job PSP Line"; CurrFieldNo: Integer)
    begin
        with Rec do begin
            if CurrFieldNo <> FieldNo("PSP Sales Overhead (LCY)") then begin
                exit;
            end;
            if Rec."PSP Sales Overhead (LCY)" = xRec."PSP Sales Overhead (LCY)" then begin
                exit;
            end;
            if not RecordMustBeChecked then begin
                exit;
            end;

            if ModificationIsNotAllowedPSPLine(Rec) then begin
                Error(C_KVS_PSPLineFieldError, FieldCaption("PSP Sales Overhead (LCY)"), Rec.GetLineNoAndUniquePos);
            end;
        end;
    end;

    [EventSubscriber(ObjectType::Table, 5026264, 'OnBeforeValidateEvent', 'PSP Risk Overhead (LCY)', false, false)]
    [Scope('Internal')]
    procedure CheckUserPermissionBeforeValidatePSPRiskOverheadLCYInPSPLine(var Rec: Record "PSA Job PSP Line"; var xRec: Record "PSA Job PSP Line"; CurrFieldNo: Integer)
    begin
        with Rec do begin
            if CurrFieldNo <> FieldNo("PSP Risk Overhead (LCY)") then begin
                exit;
            end;
            if Rec."PSP Risk Overhead (LCY)" = xRec."PSP Risk Overhead (LCY)" then begin
                exit;
            end;
            if not RecordMustBeChecked then begin
                exit;
            end;

            if ModificationIsNotAllowedPSPLine(Rec) then begin
                Error(C_KVS_PSPLineFieldError, FieldCaption("PSP Risk Overhead (LCY)"), Rec.GetLineNoAndUniquePos);
            end;
        end;
    end;

    [EventSubscriber(ObjectType::Table, 5026264, 'OnBeforeValidateEvent', 'PSP Interest Overhead (LCY)', false, false)]
    [Scope('Internal')]
    procedure CheckUserPermissionBeforeValidatePSPInterestOverheadLCYInPSPLine(var Rec: Record "PSA Job PSP Line"; var xRec: Record "PSA Job PSP Line"; CurrFieldNo: Integer)
    begin
        with Rec do begin
            if CurrFieldNo <> FieldNo("PSP Interest Overhead (LCY)") then begin
                exit;
            end;
            if Rec."PSP Interest Overhead (LCY)" = xRec."PSP Interest Overhead (LCY)" then begin
                exit;
            end;
            if not RecordMustBeChecked then begin
                exit;
            end;

            if ModificationIsNotAllowedPSPLine(Rec) then begin
                Error(C_KVS_PSPLineFieldError, FieldCaption("PSP Interest Overhead (LCY)"), Rec.GetLineNoAndUniquePos);
            end;
        end;
    end;

    [EventSubscriber(ObjectType::Table, 5026264, 'OnBeforeValidateEvent', 'PSP Total Cost with Oh. (LCY)', false, false)]
    [Scope('Internal')]
    procedure CheckUserPermissionBeforeValidatePSPTotalCostwithOhLCYInPSPLine(var Rec: Record "PSA Job PSP Line"; var xRec: Record "PSA Job PSP Line"; CurrFieldNo: Integer)
    begin
        with Rec do begin
            if CurrFieldNo <> FieldNo("PSP Total Cost with Oh. (LCY)") then begin
                exit;
            end;
            if Rec."PSP Total Cost with Oh. (LCY)" = xRec."PSP Total Cost with Oh. (LCY)" then begin
                exit;
            end;
            if not RecordMustBeChecked then begin
                exit;
            end;

            if ModificationIsNotAllowedPSPLine(Rec) then begin
                Error(C_KVS_PSPLineFieldError, FieldCaption("PSP Total Cost with Oh. (LCY)"), Rec.GetLineNoAndUniquePos);
            end;
        end;
    end;

    [EventSubscriber(ObjectType::Table, 5026261, 'OnBeforeValidateEvent', 'Type', false, false)]
    [Scope('Internal')]
    procedure CheckUserPermissionBeforeValidateTypeInBudgetLine(var Rec: Record "PSA Job Budget Line"; var xRec: Record "PSA Job Budget Line"; CurrFieldNo: Integer)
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
    [Scope('Internal')]
    procedure CheckUserPermissionBeforeValidateNoInBudgetLine(var Rec: Record "PSA Job Budget Line"; var xRec: Record "PSA Job Budget Line"; CurrFieldNo: Integer)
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
    [Scope('Internal')]
    procedure CheckUserPermissionBeforeValidateDirectUnitCostLCYInBudgetLine(var Rec: Record "PSA Job Budget Line"; var xRec: Record "PSA Job Budget Line"; CurrFieldNo: Integer)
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
    [Scope('Internal')]
    procedure CheckUserPermissionBeforeValidateUnitCostLCYInBudgetLine(var Rec: Record "PSA Job Budget Line"; var xRec: Record "PSA Job Budget Line"; CurrFieldNo: Integer)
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
    [Scope('Internal')]
    procedure CheckUserPermissionBeforeValidateUnitPriceLCYInBudgetLine(var Rec: Record "PSA Job Budget Line"; var xRec: Record "PSA Job Budget Line"; CurrFieldNo: Integer)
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
    [Scope('Internal')]
    procedure CheckUserPermissionBeforeValidateLineDiscountInBudgetLine(var Rec: Record "PSA Job Budget Line"; var xRec: Record "PSA Job Budget Line"; CurrFieldNo: Integer)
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

    [EventSubscriber(ObjectType::Table, 5026261, 'OnBeforeValidateEvent', 'Invoicing Type', false, false)]
    [Scope('Internal')]
    procedure CheckUserPermissionBeforeValidateInvoicingTypeInBudgetLine(var Rec: Record "PSA Job Budget Line"; var xRec: Record "PSA Job Budget Line"; CurrFieldNo: Integer)
    begin
        with Rec do begin
            if CurrFieldNo <> FieldNo("Invoicing Type") then begin
                exit;
            end;
            if Rec."Invoicing Type" = xRec."Invoicing Type" then begin
                exit;
            end;
            if not RecordMustBeChecked then begin
                exit;
            end;

            if ModificationIsNotAllowedBudgetLine(Rec) then begin
                Error(C_KVS_BudgetLineFieldError, FieldCaption("Invoicing Type"), Rec.GetLineNoAndUniquePos);
            end;
        end;
    end;

    [EventSubscriber(ObjectType::Table, 5026261, 'OnBeforeValidateEvent', 'Invoicing Qty. per UOM', false, false)]
    [Scope('Internal')]
    procedure CheckUserPermissionBeforeValidateInvoicingQtyperUOMInBudgetLine(var Rec: Record "PSA Job Budget Line"; var xRec: Record "PSA Job Budget Line"; CurrFieldNo: Integer)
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
    [Scope('Internal')]
    procedure CheckUserPermissionBeforeValidateInvoicingUnitCostLCYInBudgetLine(var Rec: Record "PSA Job Budget Line"; var xRec: Record "PSA Job Budget Line"; CurrFieldNo: Integer)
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

    [EventSubscriber(ObjectType::Table, 5026261, 'OnBeforeValidateEvent', 'Invoicing Unit of Measure Code', false, false)]
    [Scope('Internal')]
    procedure CheckUserPermissionBeforeValidateInvoicingUnitofMeasureCodeInBudgetLine(var Rec: Record "PSA Job Budget Line"; var xRec: Record "PSA Job Budget Line"; CurrFieldNo: Integer)
    begin
        with Rec do begin
            if CurrFieldNo <> FieldNo("Invoicing Unit of Measure Code") then begin
                exit;
            end;
            if Rec."Invoicing Unit of Measure Code" = xRec."Invoicing Unit of Measure Code" then begin
                exit;
            end;
            if not RecordMustBeChecked then begin
                exit;
            end;

            if ModificationIsNotAllowedBudgetLine(Rec) then begin
                Error(C_KVS_BudgetLineFieldError, FieldCaption("Invoicing Unit of Measure Code"), Rec.GetLineNoAndUniquePos);
            end;
        end;
    end;

    [EventSubscriber(ObjectType::Table, 5026261, 'OnBeforeValidateEvent', 'Invoicing Qty. %', false, false)]
    [Scope('Internal')]
    procedure CheckUserPermissionBeforeValidateInvoicingQtyInBudgetLine(var Rec: Record "PSA Job Budget Line"; var xRec: Record "PSA Job Budget Line"; CurrFieldNo: Integer)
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
    [Scope('Internal')]
    procedure CheckUserPermissionBeforeValidateSalesPriceinFCYInBudgetLine(var Rec: Record "PSA Job Budget Line"; var xRec: Record "PSA Job Budget Line"; CurrFieldNo: Integer)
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
    [Scope('Internal')]
    procedure CheckUserPermissionBeforeValidateUnitPriceICYInBudgetLine(var Rec: Record "PSA Job Budget Line"; var xRec: Record "PSA Job Budget Line"; CurrFieldNo: Integer)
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
    [Scope('Internal')]
    procedure CheckUserPermissionBeforeValidateSalesUnitCostInBudgetLine(var Rec: Record "PSA Job Budget Line"; var xRec: Record "PSA Job Budget Line"; CurrFieldNo: Integer)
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
    [Scope('Internal')]
    procedure CheckUserPermissionBeforeValidatePurchUnitPriceInBudgetLine(var Rec: Record "PSA Job Budget Line"; var xRec: Record "PSA Job Budget Line"; CurrFieldNo: Integer)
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
        JobLossReasonLoc: Record "Job Loss Reason";
    begin
        if CheckActivatedBySetup and
           not UserHasPermission
        then begin
            Error(C_KVS_NoAllowancetoChangeStatusErr, UserSetupLoc.FieldCaption("Allow Job Status Change"));
        end;

        if not (JobVar.Status in [JobVar.Status::Quote, JobVar.Status::Planning, JobVar.Status::Lost]) then begin
            JobVar.FieldError(Status);
        end;

        JobLossReasonLoc.Reset;
        JobLossReasonLoc.Code := JobVar."Job Loss Reason Code";
        if PAGE.RunModal(0, JobLossReasonLoc) <> ACTION::LookupOK then begin
            if JobVar.Status = JobVar.Status::Lost then begin
                if Confirm(C_KVS_ResetStatusQst, false, JobVar.FieldCaption("Job Loss Reason Code")) then begin
                    JobVar."Job Loss Reason Code" := '';
                    JobVar.Validate(Status, JobVar.Status::Quote);
                    JobVar.Modify(true);
                    exit;
                end;
            end;
            exit;
        end;

        JobVar."Job Loss Reason Code" := JobLossReasonLoc.Code;
        JobVar.Validate(Status, JobVar.Status::Lost);
        JobVar.Modify(true);
    end;

    [EventSubscriber(ObjectType::Page, 88, 'OnAfterActionEvent', 'SetLoss', false, false)]
    local procedure SetJobLossOnJobCard(var Rec: Record Job)
    begin
        SetJobLost(Rec);
    end;

    [EventSubscriber(ObjectType::Table, 38, 'OnAfterValidateEvent', 'Job No.', false, false)]
    local procedure CheckFinalInvoiceInJobAfterValidateJobNoInPurchaseHeader(var Rec: Record "Purchase Header"; var xRec: Record "Purchase Header"; CurrFieldNo: Integer)
    begin
        if Rec."Document Type" = Rec."Document Type"::Order then begin
            CheckFinalInvoiceInJob(Rec."Job No.", xRec."Job No.");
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
            if PurchaseHeaderLoc."Job No." <> Rec."Job No." then begin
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
        if JobLoc."Final Invoice Created" then begin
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
        if not SalesReceivablesSetupLoc."No Document Posting wo Job No." then begin
            exit;
        end;

        UserSetupLoc.Get(UserId);
        if UserSetupLoc."Allow Sales Posting wo Job No." then begin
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
        if not PurchasesPayablesSetupLoc."No Document Posting wo Job No." then begin
            exit;
        end;

        UserSetupLoc.Get(UserId);
        if UserSetupLoc."Allow Purch Posting wo Job No." then begin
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

