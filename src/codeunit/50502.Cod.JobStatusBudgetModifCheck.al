codeunit 50502 "Job Status/Budget Modif. Check"
{
    var
        IntegerTMP: Record "Integer" temporary;
        JobsSetup: Record "Jobs Setup";
        SingleInstanceMgt: Codeunit "HISSingle Instance Mgt";
        C_KVS_BudgetEntryError: Label 'You are not allowed to insert, delete or modify a Budget Entry in Status Order.';
        C_KVS_BudgetEntryFieldError: Label 'You are not allowed modify field %1 in a Budget Entry in Status Order.';
        C_KVS_BudgetLineError: Label 'You are not allowed to insert or delete budget line (%1) in Status Order.';
        C_KVS_BudgetLineFieldError: Label 'You are not allowed to modify field %1 a budget line in Status Order.';
        C_KVS_CancelByUserErr: Label 'Cancel by User.';
        C_KVS_JobFinalInvoiceErr: Label 'In Job %1, the final invoice has been created. No additional purchase order must be created. Do you want to continue?';
        C_KVS_JobLinkMissingErr: Label 'All lines must have a job no.. In document %1 %2, this is not fullfilled.';
        C_KVS_NoAllowancetoChangePostingQuoteErr: Label 'You have, regarding to field "%1" in user setup, no allowance to change field "%2".';
        C_KVS_NoAllowancetoChangeStatusErr: Label 'You have, regarding to field %1 in user setup, no allowance to change the job status.';
        C_KVS_PSPLineError: Label 'You are not allowed to insert or delete or PSP Line (%1) in Status Order.';
        C_KVS_PSPLineFieldError: Label 'You are not allowed to field %1 in PSP Line (%2) in Status Order.';
        C_KVS_ResetStatusQst: Label 'Do you want to reset the status to quote? %1 will be cleared.';
        C_KVS_UseSetLostFunctionErr: Label 'Status "Lost" must only be set with Function "Set Job Lost".';

    [EventSubscriber(ObjectType::Table, Database::Job, 'OnBeforeValidateEvent', 'HISJob Posting in Quote', false, false)]
    local procedure CheckUserPermOnJobPostingBeforeValidateInJob(var Rec: Record Job; var xRec: Record Job; CurrFieldNo: Integer)
    var
        UserSetupLoc: Record "User Setup";
    begin
        if Rec."HISJob Posting in Quote" = xRec."HISJob Posting in Quote" then
            exit;
        UserSetupLoc.Get(UserId);
        if not UserSetupLoc.HISAllowJobPostingQuoteChange then
            Error(C_KVS_NoAllowancetoChangePostingQuoteErr, UserSetupLoc.FieldCaption(HISAllowJobPostingQuoteChange), Rec.FieldCaption("HISJob Posting in Quote"));
    end;

    [EventSubscriber(ObjectType::Table, Database::Job, 'OnBeforeValidateEvent', 'Status', false, false)]
    local procedure CheckUserPermOnJobStatusChange(var Rec: Record Job; var xRec: Record Job; CurrFieldNo: Integer)
    var
        UserSetupLoc: Record "User Setup";
    begin
        if Rec.Status = xRec.Status then
            exit;

        if (CurrFieldNo = Rec.FieldNo(Status)) and
           (Rec.Status = Rec.Status::Lost)
        then
            Error(C_KVS_UseSetLostFunctionErr);

        if not RecordMustBeChecked() then
            exit;

        Error(C_KVS_NoAllowancetoChangeStatusErr, UserSetupLoc.FieldCaption("HISAllow Job Status Change"));
    end;

    [EventSubscriber(ObjectType::Table, Database::"KVSPSA Job Budget Entry", 'OnBeforeInsertEvent', '', false, false)]
    local procedure CheckUserPermissionBeforeInsertBudgetEntry(var Rec: Record "KVSPSA Job Budget Entry"; RunTrigger: Boolean)
    begin
        if ModificationIsNotAllowedBudgetEntry(Rec) then
            Error(C_KVS_BudgetEntryError);
    end;

    [EventSubscriber(ObjectType::Table, Database::"KVSPSA Job Budget Entry", 'OnBeforeDeleteEvent', '', false, false)]
    local procedure CheckUserPermissionBeforeDeleteBudgetEntry(var Rec: Record "KVSPSA Job Budget Entry"; RunTrigger: Boolean)
    begin
        if ModificationIsNotAllowedBudgetEntry(Rec) then
            Error(C_KVS_BudgetEntryError);
    end;

    internal procedure CheckUserPermissionBeforeModificationBudgetEntry(var Rec: Record "KVSPSA Job Budget Entry"; var xRec: Record "KVSPSA Job Budget Entry"; RunTrigger: Boolean)
    var
        RealxRec: Record "KVSPSA Job Budget Entry";
        RealxRecRefLoc: RecordRef;
        RecordRefLoc: RecordRef;
        FieldRefLoc: FieldRef;
        xRecFieldRefLoc: FieldRef;
        ProblemChildLoc: Integer;
    begin
        // Directly used in Codeunit 50501
        if not RealxRec.Get(Rec."Entry No.") then   // May occure with bad code like "If not modify then insert"...
            exit;
        RecordRefLoc.GetTable(Rec);
        RealxRecRefLoc.GetTable(RealxRec);

        // List of relevant Fields Budget Entry

        IntegerTMP.Reset();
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
        AddField(Rec.FieldNo("HISAdministrationOverhead(LCY)"));
        AddField(Rec.FieldNo("HISSales Overhead (LCY)"));
        AddField(Rec.FieldNo("HISRisk Overhead (LCY)"));
        AddField(Rec.FieldNo("HISInterest Overhead (LCY)"));
        AddField(Rec.FieldNo("HISTotalCostwithOverhead (LCY)"));

        IntegerTMP.FindSet(false);
        repeat
            FieldRefLoc := RecordRefLoc.Field(IntegerTMP.Number);
            xRecFieldRefLoc := RealxRecRefLoc.Field(IntegerTMP.Number);
            if FieldRefLoc.Value <> xRecFieldRefLoc.Value then
                ProblemChildLoc := IntegerTMP.Number;
        until (IntegerTMP.Next() = 0) or (ProblemChildLoc <> 0);

        if ProblemChildLoc = 0 then
            exit;
        if ModificationIsNotAllowedBudgetEntry(Rec) then
            Error(C_KVS_BudgetEntryFieldError, FieldRefLoc.Caption);
    end;

    [EventSubscriber(ObjectType::Table, Database::KVSPSAJobPSPLine, 'OnBeforeInsertEvent', '', false, false)]
    local procedure CheckUserPermissionBeforeInsertPSPLine(var Rec: Record KVSPSAJobPSPLine; RunTrigger: Boolean)
    begin
        if ModificationIsNotAllowedPSPLine(Rec) then
            Error(C_KVS_PSPLineError, Rec.GetLineNoAndUniquePos());
    end;

    [EventSubscriber(ObjectType::Table, Database::KVSPSAJobPSPLine, 'OnBeforeDeleteEvent', '', false, false)]
    local procedure CheckUserPermissionBeforeDeletePSPLine(var Rec: Record KVSPSAJobPSPLine; RunTrigger: Boolean)
    begin
        if ModificationIsNotAllowedPSPLine(Rec) then
            Error(C_KVS_PSPLineError, Rec.GetLineNoAndUniquePos());
    end;

    internal procedure CheckUserPermissionBeforeModificationPSPLine(var Rec: Record KVSPSAJobPSPLine; var xRec: Record KVSPSAJobPSPLine; RunTrigger: Boolean)
    var
        RealxRec: Record KVSPSAJobPSPLine;
        RealxRecRefLoc: RecordRef;
        RecordRefLoc: RecordRef;
        FieldRefLoc: FieldRef;
        xRecFieldRefLoc: FieldRef;
        ProblemChildLoc: Integer;
    begin
        // Directly used in Codeunit 50501
        if not RealxRec.Get(Rec."Job No.", Rec."Job Budget Name", Rec."Version No.", Rec."Line No.") then
            exit; // May occure with bad code like  "If not modify then insert"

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
        IntegerTMP.Reset();
        IntegerTMP.DeleteAll(false);
        AddField(Rec.FieldNo(Rec.Type));
        AddField(Rec.FieldNo(Rec."No."));
        AddField(Rec.FieldNo(Rec.Quantity));
        AddField(Rec.FieldNo(Rec."Direct Unit Cost (LCY)"));
        AddField(Rec.FieldNo(Rec."Unit Cost (LCY)"));
        AddField(Rec.FieldNo(Rec."Unit Price (LCY)"));
        AddField(Rec.FieldNo(Rec."Manual Unit Price"));
        AddField(Rec.FieldNo(Rec."Total Cost (LCY)"));
        AddField(Rec.FieldNo(Rec."Total Price (LCY)"));
        AddField(Rec.FieldNo(Rec."Invoicing Quantity"));
        AddField(Rec.FieldNo(Rec."Manual Invoicing Quantity"));
        AddField(Rec.FieldNo(Rec.KVSPSAInvoicUnitOfMeasureCode));
        AddField(Rec.FieldNo(Rec."Unit of Measure Code"));
        AddField(Rec.FieldNo(Rec."Line Discount %"));
        AddField(Rec.FieldNo(Rec."Line Discount Amount (LCY)"));
        AddField(Rec.FieldNo(Rec."Cost Factor"));
        AddField(Rec.FieldNo(Rec.PSPStatus));
        AddField(Rec.FieldNo(Rec."Unit Price (ICY)"));
        AddField(Rec.FieldNo(Rec."Total Price (ICY)"));
        AddField(Rec.FieldNo(Rec."Line Discount Amount (ICY)"));
        AddField(Rec.FieldNo(Rec."HISPSP Overhead Level 1 (LCY)"));
        AddField(Rec.FieldNo(Rec."HISPSP Overhead Level 2 (LCY)"));
        AddField(Rec.FieldNo(Rec."HISPSPAdministration Oh. (LCY)"));
        AddField(Rec.FieldNo(Rec."HISPSP Sales Overhead (LCY)"));
        AddField(Rec.FieldNo(Rec."HISPSP Risk Overhead (LCY)"));
        AddField(Rec.FieldNo(Rec."HISPSP Interest Overhead (LCY)"));
        AddField(Rec.FieldNo(Rec."HISPSPTotalCost with Oh (LCY)"));

        IntegerTMP.FindSet(false);
        repeat
            FieldRefLoc := RecordRefLoc.Field(IntegerTMP.Number);
            xRecFieldRefLoc := RealxRecRefLoc.Field(IntegerTMP.Number);
            if FieldRefLoc.Value <> xRecFieldRefLoc.Value then
                ProblemChildLoc := IntegerTMP.Number;
        until (IntegerTMP.Next() = 0) or (ProblemChildLoc <> 0);

        if ProblemChildLoc = 0 then
            exit;
        if ModificationIsNotAllowedPSPLine(Rec) then
            Error(C_KVS_PSPLineFieldError, FieldRefLoc.Caption, Rec.GetLineNoAndUniquePos());
    end;

    [EventSubscriber(ObjectType::Table, Database::"KVSPSA Job Budget Line", 'OnBeforeInsertEvent', '', false, false)]
    local procedure CheckUserPermissionBeforeInsertBudgetline(var Rec: Record "KVSPSA Job Budget Line"; RunTrigger: Boolean)
    begin
        if ModificationIsNotAllowedBudgetLine(Rec) then
            Error(C_KVS_BudgetLineError, Rec.GetLineNoAndUniquePos());
    end;

    [EventSubscriber(ObjectType::Table, Database::"KVSPSA Job Budget Line", 'OnBeforeDeleteEvent', '', false, false)]
    local procedure CheckUserPermissionBeforeDeleteBudgetLine(var Rec: Record "KVSPSA Job Budget Line"; RunTrigger: Boolean)
    begin
        if ModificationIsNotAllowedBudgetLine(Rec) then
            Error(C_KVS_BudgetLineError, Rec.GetLineNoAndUniquePos());
    end;

    internal procedure CheckUserPermissionBeforeModificationBudgetLine(var Rec: Record "KVSPSA Job Budget Line"; var xRec: Record "KVSPSA Job Budget Line"; RunTrigger: Boolean)
    var
        RealxRec: Record "KVSPSA Job Budget Line";
        RealxRecRefLoc: RecordRef;
        RecordRefLoc: RecordRef;
        FieldRefLoc: FieldRef;
        xRecFieldRefLoc: FieldRef;
        ProblemChildLoc: Integer;
    begin
        if not RealxRec.Get(Rec."Job No.", Rec."Job Budget Name", Rec."Version No.", Rec."PSP Line No.", Rec."Line No.") then
            exit; // May occure with bad code like "If not modify then insert"
        RecordRefLoc.GetTable(Rec);
        RealxRecRefLoc.GetTable(RealxRec);

        // List of relevant Fields Budget Line Fields
        IntegerTMP.Reset();
        IntegerTMP.DeleteAll(false);
        AddField(Rec.FieldNo(Rec.Type));
        AddField(Rec.FieldNo(Rec."No."));
        AddField(Rec.FieldNo(Rec."Direct Unit Cost (LCY)"));
        AddField(Rec.FieldNo(Rec."Unit Cost (LCY)"));
        AddField(Rec.FieldNo(Rec."Unit Price (LCY)"));
        AddField(Rec.FieldNo(Rec."Line Discount %"));
        AddField(Rec.FieldNo(Rec."KVSPSAInvoicing Type"));
        AddField(Rec.FieldNo(Rec."Invoicing Qty. per UOM"));
        AddField(Rec.FieldNo(Rec."Invoicing Unit Cost (LCY)"));
        AddField(Rec.FieldNo(Rec.KVSPSAInvoicUnitOfMeasureCode));
        AddField(Rec.FieldNo(Rec."Invoicing Qty. %"));
        AddField(Rec.FieldNo(Rec."Sales Price in FCY"));
        AddField(Rec.FieldNo(Rec."Unit Price (ICY)"));
        AddField(Rec.FieldNo(Rec."Sales Unit Cost"));
        AddField(Rec.FieldNo(Rec."Purch. Unit Price"));

        IntegerTMP.FindSet(false);
        repeat
            FieldRefLoc := RecordRefLoc.Field(IntegerTMP.Number);
            xRecFieldRefLoc := RealxRecRefLoc.Field(IntegerTMP.Number);
            if FieldRefLoc.Value <> xRecFieldRefLoc.Value then
                ProblemChildLoc := IntegerTMP.Number;
        until (IntegerTMP.Next() = 0) or (ProblemChildLoc <> 0);

        if ProblemChildLoc = 0 then
            exit;

        if ModificationIsNotAllowedBudgetLine(Rec) then
            Error(C_KVS_BudgetLineFieldError, FieldRefLoc.Caption, Rec.GetLineNoAndUniquePos());
    end;

    local procedure ModificationIsNotAllowedBudgetEntry(var PSAJobBudgetEntryVar: Record "KVSPSA Job Budget Entry"): Boolean
    begin
        if PSAJobBudgetEntryVar.IsTemporary then
            exit(false);

        if PSAJobBudgetEntryVar."PSP Status" in [Enum::"Job stAtus"::Planning, enum::"Job status"::quote] then
            exit(false);

        if not RecordMustBeChecked() then
            exit(false);
        exit(true);
    end;

    local procedure ModificationIsNotAllowedPSPLine(var PSAJobPSPLineVar: Record KVSPSAJobPSPLine): Boolean
    begin
        if PSAJobPSPLineVar.IsTemporary then
            exit(false);
        if PSAJobPSPLineVar.PSPStatus in [Enum::"Job stAtus"::Planning, enum::"Job status"::quote] then
            exit(false);
        if not RecordMustBeChecked() then
            exit(false);
        exit(true);
    end;

    local procedure ModificationIsNotAllowedBudgetLine(var PSAJobBudgetLineVar: Record "KVSPSA Job Budget Line"): Boolean
    begin
        if PSAJobBudgetLineVar.IsTemporary then
            exit(false);
        PSAJobBudgetLineVar.CalcFields(PSAJobBudgetLineVar.PSPLineStatus);
        if PSAJobBudgetLineVar.PSPLineStatus in [Enum::"Job stAtus"::Planning, enum::"Job status"::quote] then
            exit(false);
        if not RecordMustBeChecked() then
            exit(false);
        exit(true);
    end;

    local procedure RecordMustBeChecked(): Boolean
    begin
        if not CheckActivatedBySetup() then
            exit(false);

        if UserHasPermission() then
            exit(false);
        if SingleInstanceMgt.GetAllowUserJobStatusBudgetChange() then
            exit(false);
        exit(true);
    end;

    local procedure CheckActivatedBySetup(): Boolean
    begin
        JobsSetup.Get();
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
        IntegerTMP.Init();
        IntegerTMP.Number := FieldNoPar;
        IntegerTMP.Insert(false);
    end;

    [EventSubscriber(ObjectType::Table, Database::"KVSPSA Job Budget Entry", 'OnBeforeValidateEvent', 'Quantity (Base)', false, false)]
    internal procedure CheckUserPermissionBeforeValidateQuantityBaseInBudgetEntry(var Rec: Record "KVSPSA Job Budget Entry"; var xRec: Record "KVSPSA Job Budget Entry"; CurrFieldNo: Integer)
    begin
        if CurrFieldNo <> Rec.FieldNo(Rec."Quantity (Base)") then
            exit;
        if Rec."Quantity (Base)" = xRec."Quantity (Base)" then
            exit;
        if not RecordMustBeChecked() then
            exit;

        if ModificationIsNotAllowedBudgetEntry(Rec) then
            Error(C_KVS_BudgetEntryFieldError, Rec.FieldCaption(Rec."Quantity (Base)"));
    end;

    [EventSubscriber(ObjectType::Table, Database::"KVSPSA Job Budget Entry", 'OnBeforeValidateEvent', 'Total Cost (LCY)', false, false)]
    internal procedure CheckUserPermissionBeforeValidateTotalCostLCYInBudgetEntry(var Rec: Record "KVSPSA Job Budget Entry"; var xRec: Record "KVSPSA Job Budget Entry"; CurrFieldNo: Integer)
    begin
        if CurrFieldNo <> Rec.FieldNo(Rec."Total Cost (LCY)") then
            exit;
        if Rec."Total Cost (LCY)" = xRec."Total Cost (LCY)" then
            exit;
        if not RecordMustBeChecked() then
            exit;

        if ModificationIsNotAllowedBudgetEntry(Rec) then
            Error(C_KVS_BudgetEntryFieldError, Rec.FieldCaption(Rec."Total Cost (LCY)"));
    end;

    [EventSubscriber(ObjectType::Table, Database::"KVSPSA Job Budget Entry", 'OnBeforeValidateEvent', 'Total Price (LCY)', false, false)]
    internal procedure CheckUserPermissionBeforeValidateTotalPriceLCYInBudgetEntry(var Rec: Record "KVSPSA Job Budget Entry"; var xRec: Record "KVSPSA Job Budget Entry"; CurrFieldNo: Integer)
    begin
        if CurrFieldNo <> Rec.FieldNo(Rec."Total Price (LCY)") then
            exit;
        if Rec."Total Price (LCY)" = xRec."Total Price (LCY)" then
            exit;
        if not RecordMustBeChecked() then
            exit;

        if ModificationIsNotAllowedBudgetEntry(Rec) then
            Error(C_KVS_BudgetEntryFieldError, Rec.FieldCaption(Rec."Total Price (LCY)"));
    end;

    [EventSubscriber(ObjectType::Table, Database::"KVSPSA Job Budget Entry", 'OnBeforeValidateEvent', 'Line Discount %', false, false)]
    internal procedure CheckUserPermissionBeforeValidateLineDiscountInBudgetEntry(var Rec: Record "KVSPSA Job Budget Entry"; var xRec: Record "KVSPSA Job Budget Entry"; CurrFieldNo: Integer)
    begin
        if CurrFieldNo <> Rec.FieldNo(Rec."Line Discount %") then
            exit;
        if Rec."Line Discount %" = xRec."Line Discount %" then
            exit;
        if not RecordMustBeChecked() then
            exit;

        if ModificationIsNotAllowedBudgetEntry(Rec) then
            Error(C_KVS_BudgetEntryFieldError, Rec.FieldCaption(Rec."Line Discount %"));
    end;

    [EventSubscriber(ObjectType::Table, Database::"KVSPSA Job Budget Entry", 'OnBeforeValidateEvent', 'Line Discount Amount (LCY)', false, false)]
    internal procedure CheckUserPermissionBeforeValidateLineDiscountAmountLCYInBudgetEntry(var Rec: Record "KVSPSA Job Budget Entry"; var xRec: Record "KVSPSA Job Budget Entry"; CurrFieldNo: Integer)
    begin
        if CurrFieldNo <> Rec.FieldNo(Rec."Line Discount Amount (LCY)") then
            exit;
        if Rec."Line Discount Amount (LCY)" = xRec."Line Discount Amount (LCY)" then
            exit;
        if not RecordMustBeChecked() then
            exit;

        if ModificationIsNotAllowedBudgetEntry(Rec) then
            Error(C_KVS_BudgetEntryFieldError, Rec.FieldCaption(Rec."Line Discount Amount (LCY)"));
    end;

    [EventSubscriber(ObjectType::Table, Database::"KVSPSA Job Budget Entry", 'OnBeforeValidateEvent', 'Quantity', false, false)]
    internal procedure CheckUserPermissionBeforeValidateQuantityInBudgetEntry(var Rec: Record "KVSPSA Job Budget Entry"; var xRec: Record "KVSPSA Job Budget Entry"; CurrFieldNo: Integer)
    begin
        if CurrFieldNo <> Rec.FieldNo(Rec.Quantity) then
            exit;
        if Rec.Quantity = xRec.Quantity then
            exit;
        if not RecordMustBeChecked() then
            exit;

        if ModificationIsNotAllowedBudgetEntry(Rec) then
            Error(C_KVS_BudgetEntryFieldError, Rec.FieldCaption(Rec.Quantity));
    end;

    [EventSubscriber(ObjectType::Table, Database::"KVSPSA Job Budget Entry", 'OnBeforeValidateEvent', 'Total Price (ICY)', false, false)]
    internal procedure CheckUserPermissionBeforeValidateTotalPriceICYInBudgetEntry(var Rec: Record "KVSPSA Job Budget Entry"; var xRec: Record "KVSPSA Job Budget Entry"; CurrFieldNo: Integer)
    begin
        if CurrFieldNo <> Rec.FieldNo(Rec."Total Price (ICY)") then
            exit;
        if Rec."Total Price (ICY)" = xRec."Total Price (ICY)" then
            exit;
        if not RecordMustBeChecked() then
            exit;

        if ModificationIsNotAllowedBudgetEntry(Rec) then
            Error(C_KVS_BudgetEntryFieldError, Rec.FieldCaption(Rec."Total Price (ICY)"));
    end;

    [EventSubscriber(ObjectType::Table, Database::"KVSPSA Job Budget Entry", 'OnBeforeValidateEvent', 'Line Discount Amount (ICY)', false, false)]
    internal procedure CheckUserPermissionBeforeValidateLineDiscountAmountICYInBudgetEntry(var Rec: Record "KVSPSA Job Budget Entry"; var xRec: Record "KVSPSA Job Budget Entry"; CurrFieldNo: Integer)
    begin
        if CurrFieldNo <> Rec.FieldNo(Rec."Line Discount Amount (ICY)") then
            exit;
        if Rec."Line Discount Amount (ICY)" = xRec."Line Discount Amount (ICY)" then
            exit;
        if not RecordMustBeChecked() then
            exit;

        if ModificationIsNotAllowedBudgetEntry(Rec) then
            Error(C_KVS_BudgetEntryFieldError, Rec.FieldCaption(Rec."Line Discount Amount (ICY)"));
    end;

    [EventSubscriber(ObjectType::Table, Database::"KVSPSA Job Budget Entry", 'OnBeforeValidateEvent', 'HISOverhead Level 1 (LCY)', false, false)]
    internal procedure CheckUserPermissionBeforeValidateOverheadLevel1LCYInBudgetEntry(var Rec: Record "KVSPSA Job Budget Entry"; var xRec: Record "KVSPSA Job Budget Entry"; CurrFieldNo: Integer)
    begin
        if CurrFieldNo <> Rec.FieldNo(Rec."HISOverhead Level 1 (LCY)") then
            exit;
        if Rec."HISOverhead Level 1 (LCY)" = xRec."HISOverhead Level 1 (LCY)" then
            exit;
        if not RecordMustBeChecked() then
            exit;

        if ModificationIsNotAllowedBudgetEntry(Rec) then
            Error(C_KVS_BudgetEntryFieldError, Rec.FieldCaption(Rec."HISOverhead Level 1 (LCY)"));
    end;

    [EventSubscriber(ObjectType::Table, Database::"KVSPSA Job Budget Entry", 'OnBeforeValidateEvent', 'HISOverhead Level 2 (LCY)', false, false)]
    internal procedure CheckUserPermissionBeforeValidateOverheadLevel2LCYInBudgetEntry(var Rec: Record "KVSPSA Job Budget Entry"; var xRec: Record "KVSPSA Job Budget Entry"; CurrFieldNo: Integer)
    begin
        if CurrFieldNo <> Rec.FieldNo(Rec."HISOverhead Level 2 (LCY)") then
            exit;
        if Rec."HISOverhead Level 2 (LCY)" = xRec."HISOverhead Level 2 (LCY)" then
            exit;
        if not RecordMustBeChecked() then
            exit;

        if ModificationIsNotAllowedBudgetEntry(Rec) then
            Error(C_KVS_BudgetEntryFieldError, Rec.FieldCaption(Rec."HISOverhead Level 2 (LCY)"));
    end;

    [EventSubscriber(ObjectType::Table, Database::"KVSPSA Job Budget Entry", 'OnBeforeValidateEvent', 'HISAdministrationOverhead(LCY)', false, false)]
    internal procedure CheckUserPermissionBeforeValidateAdministrationOverheadLCYInBudgetEntry(var Rec: Record "KVSPSA Job Budget Entry"; var xRec: Record "KVSPSA Job Budget Entry"; CurrFieldNo: Integer)
    begin
        if CurrFieldNo <> Rec.FieldNo(Rec."HISAdministrationOverhead(LCY)") then
            exit;
        if Rec."HISAdministrationOverhead(LCY)" = xRec."HISAdministrationOverhead(LCY)" then
            exit;
        if not RecordMustBeChecked() then
            exit;

        if ModificationIsNotAllowedBudgetEntry(Rec) then
            Error(C_KVS_BudgetEntryFieldError, Rec.FieldCaption(Rec."HISAdministrationOverhead(LCY)"));
    end;

    [EventSubscriber(ObjectType::Table, Database::"KVSPSA Job Budget Entry", 'OnBeforeValidateEvent', 'HISSales Overhead (LCY)', false, false)]
    internal procedure CheckUserPermissionBeforeValidateSalesOverheadLCYInBudgetEntry(var Rec: Record "KVSPSA Job Budget Entry"; var xRec: Record "KVSPSA Job Budget Entry"; CurrFieldNo: Integer)
    begin
        if CurrFieldNo <> Rec.FieldNo(Rec."HISSales Overhead (LCY)") then
            exit;
        if Rec."HISSales Overhead (LCY)" = xRec."HISSales Overhead (LCY)" then
            exit;
        if not RecordMustBeChecked() then
            exit;

        if ModificationIsNotAllowedBudgetEntry(Rec) then
            Error(C_KVS_BudgetEntryFieldError, Rec.FieldCaption(Rec."HISSales Overhead (LCY)"));
    end;

    [EventSubscriber(ObjectType::Table, Database::"KVSPSA Job Budget Entry", 'OnBeforeValidateEvent', 'HISRisk Overhead (LCY)', false, false)]
    internal procedure CheckUserPermissionBeforeValidateRiskOverheadLCYInBudgetEntry(var Rec: Record "KVSPSA Job Budget Entry"; var xRec: Record "KVSPSA Job Budget Entry"; CurrFieldNo: Integer)
    begin
        if CurrFieldNo <> Rec.FieldNo(Rec."HISRisk Overhead (LCY)") then
            exit;
        if Rec."HISRisk Overhead (LCY)" = xRec."HISRisk Overhead (LCY)" then
            exit;
        if not RecordMustBeChecked() then
            exit;

        if ModificationIsNotAllowedBudgetEntry(Rec) then
            Error(C_KVS_BudgetEntryFieldError, Rec.FieldCaption(Rec."HISRisk Overhead (LCY)"));
    end;

    [EventSubscriber(ObjectType::Table, Database::"KVSPSA Job Budget Entry", 'OnBeforeValidateEvent', 'HISInterest Overhead (LCY)', false, false)]
    internal procedure CheckUserPermissionBeforeValidateInterestOverheadLCYInBudgetEntry(var Rec: Record "KVSPSA Job Budget Entry"; var xRec: Record "KVSPSA Job Budget Entry"; CurrFieldNo: Integer)
    begin
        if CurrFieldNo <> Rec.FieldNo(Rec."HISInterest Overhead (LCY)") then
            exit;
        if Rec."HISInterest Overhead (LCY)" = xRec."HISInterest Overhead (LCY)" then
            exit;
        if not RecordMustBeChecked() then
            exit;

        if ModificationIsNotAllowedBudgetEntry(Rec) then
            Error(C_KVS_BudgetEntryFieldError, Rec.FieldCaption(Rec."HISInterest Overhead (LCY)"));
    end;

    [EventSubscriber(ObjectType::Table, Database::"KVSPSA Job Budget Entry", 'OnBeforeValidateEvent', 'HISTotalCostwithOverhead (LCY)', false, false)]
    internal procedure CheckUserPermissionBeforeValidateTotalCostwithOverheadLCYInBudgetEntry(var Rec: Record "KVSPSA Job Budget Entry"; var xRec: Record "KVSPSA Job Budget Entry"; CurrFieldNo: Integer)
    begin
        if CurrFieldNo <> Rec.FieldNo(Rec."HISTotalCostwithOverhead (LCY)") then
            exit;
        if Rec."HISTotalCostwithOverhead (LCY)" = xRec."HISTotalCostwithOverhead (LCY)" then
            exit;
        if not RecordMustBeChecked() then
            exit;

        if ModificationIsNotAllowedBudgetEntry(Rec) then
            Error(C_KVS_BudgetEntryFieldError, Rec.FieldCaption(Rec."HISTotalCostwithOverhead (LCY)"));
    end;

    [EventSubscriber(ObjectType::Table, Database::KVSPSAJobPSPLine, 'OnBeforeValidateEvent', 'Type', false, false)]
    internal procedure CheckUserPermissionBeforeValidateTypeInPSPLine(var Rec: Record KVSPSAJobPSPLine; var xRec: Record KVSPSAJobPSPLine; CurrFieldNo: Integer)
    begin
        if CurrFieldNo <> Rec.FieldNo(Rec.Type) then
            exit;
        if Rec.Type = xRec.Type then
            exit;
        if not RecordMustBeChecked() then
            exit;

        if ModificationIsNotAllowedPSPLine(Rec) then
            Error(C_KVS_PSPLineFieldError, Rec.FieldCaption(Rec.Type), Rec.GetLineNoAndUniquePos());
    end;

    [EventSubscriber(ObjectType::Table, Database::KVSPSAJobPSPLine, 'OnBeforeValidateEvent', 'No.', false, false)]
    internal procedure CheckUserPermissionBeforeValidateNoInPSPLine(var Rec: Record KVSPSAJobPSPLine; var xRec: Record KVSPSAJobPSPLine; CurrFieldNo: Integer)
    begin
        if CurrFieldNo <> Rec.FieldNo(Rec."No.") then
            exit;
        if Rec."No." = xRec."No." then
            exit;
        if not RecordMustBeChecked() then
            exit;

        if ModificationIsNotAllowedPSPLine(Rec) then
            Error(C_KVS_PSPLineFieldError, Rec.FieldCaption(Rec."No."), Rec.GetLineNoAndUniquePos());
    end;

    [EventSubscriber(ObjectType::Table, Database::KVSPSAJobPSPLine, 'OnBeforeValidateEvent', 'Quantity', false, false)]
    internal procedure CheckUserPermissionBeforeValidateQuantityInPSPLine(var Rec: Record KVSPSAJobPSPLine; var xRec: Record KVSPSAJobPSPLine; CurrFieldNo: Integer)
    begin
        if CurrFieldNo <> Rec.FieldNo(Rec.Quantity) then
            exit;
        if Rec.Quantity = xRec.Quantity then
            exit;
        if not RecordMustBeChecked() then
            exit;

        if ModificationIsNotAllowedPSPLine(Rec) then
            Error(C_KVS_PSPLineFieldError, Rec.FieldCaption(Rec.Quantity), Rec.GetLineNoAndUniquePos());
    end;

    [EventSubscriber(ObjectType::Table, Database::KVSPSAJobPSPLine, 'OnBeforeValidateEvent', 'Direct Unit Cost (LCY)', false, false)]
    internal procedure CheckUserPermissionBeforeValidateDirectUnitCostLCYInPSPLine(var Rec: Record KVSPSAJobPSPLine; var xRec: Record KVSPSAJobPSPLine; CurrFieldNo: Integer)
    begin
        if CurrFieldNo <> Rec.FieldNo(Rec."Direct Unit Cost (LCY)") then
            exit;
        if Rec."Direct Unit Cost (LCY)" = xRec."Direct Unit Cost (LCY)" then
            exit;
        if not RecordMustBeChecked() then
            exit;

        if ModificationIsNotAllowedPSPLine(Rec) then
            Error(C_KVS_PSPLineFieldError, Rec.FieldCaption(Rec."Direct Unit Cost (LCY)"), Rec.GetLineNoAndUniquePos());
    end;

    [EventSubscriber(ObjectType::Table, Database::KVSPSAJobPSPLine, 'OnBeforeValidateEvent', 'Unit Cost (LCY)', false, false)]
    internal procedure CheckUserPermissionBeforeValidateUnitCostLCYInPSPLine(var Rec: Record KVSPSAJobPSPLine; var xRec: Record KVSPSAJobPSPLine; CurrFieldNo: Integer)
    begin
        if CurrFieldNo <> Rec.FieldNo(Rec."Unit Cost (LCY)") then
            exit;
        if Rec."Unit Cost (LCY)" = xRec."Unit Cost (LCY)" then
            exit;
        if not RecordMustBeChecked() then
            exit;

        if ModificationIsNotAllowedPSPLine(Rec) then
            Error(C_KVS_PSPLineFieldError, Rec.FieldCaption(Rec."Unit Cost (LCY)"), Rec.GetLineNoAndUniquePos());
    end;

    [EventSubscriber(ObjectType::Table, Database::KVSPSAJobPSPLine, 'OnBeforeValidateEvent', 'Unit Price (LCY)', false, false)]
    internal procedure CheckUserPermissionBeforeValidateUnitPriceLCYInPSPLine(var Rec: Record KVSPSAJobPSPLine; var xRec: Record KVSPSAJobPSPLine; CurrFieldNo: Integer)
    begin
        if CurrFieldNo <> Rec.FieldNo(Rec."Unit Price (LCY)") then
            exit;
        if Rec."Unit Price (LCY)" = xRec."Unit Price (LCY)" then
            exit;
        if not RecordMustBeChecked() then
            exit;

        if ModificationIsNotAllowedPSPLine(Rec) then
            Error(C_KVS_PSPLineFieldError, Rec.FieldCaption(Rec."Unit Price (LCY)"), Rec.GetLineNoAndUniquePos());
    end;

    [EventSubscriber(ObjectType::Table, Database::KVSPSAJobPSPLine, 'OnBeforeValidateEvent', 'Manual Unit Price', false, false)]
    internal procedure CheckUserPermissionBeforeValidateManualUnitPriceInPSPLine(var Rec: Record KVSPSAJobPSPLine; var xRec: Record KVSPSAJobPSPLine; CurrFieldNo: Integer)
    begin
        if CurrFieldNo <> Rec.FieldNo(Rec."Manual Unit Price") then
            exit;
        if Rec."Manual Unit Price" = xRec."Manual Unit Price" then
            exit;
        if not RecordMustBeChecked() then
            exit;

        if ModificationIsNotAllowedPSPLine(Rec) then
            Error(C_KVS_PSPLineFieldError, Rec.FieldCaption(Rec."Manual Unit Price"), Rec.GetLineNoAndUniquePos());
    end;

    [EventSubscriber(ObjectType::Table, Database::KVSPSAJobPSPLine, 'OnBeforeValidateEvent', 'Total Cost (LCY)', false, false)]
    internal procedure CheckUserPermissionBeforeValidateTotalCostLCYInPSPLine(var Rec: Record KVSPSAJobPSPLine; var xRec: Record KVSPSAJobPSPLine; CurrFieldNo: Integer)
    begin
        if CurrFieldNo <> Rec.FieldNo(Rec."Total Cost (LCY)") then
            exit;
        if Rec."Total Cost (LCY)" = xRec."Total Cost (LCY)" then
            exit;
        if not RecordMustBeChecked() then
            exit;

        if ModificationIsNotAllowedPSPLine(Rec) then
            Error(C_KVS_PSPLineFieldError, Rec.FieldCaption(Rec."Total Cost (LCY)"), Rec.GetLineNoAndUniquePos());
    end;

    [EventSubscriber(ObjectType::Table, Database::KVSPSAJobPSPLine, 'OnBeforeValidateEvent', 'Total Price (LCY)', false, false)]
    internal procedure CheckUserPermissionBeforeValidateTotalPriceLCYInPSPLine(var Rec: Record KVSPSAJobPSPLine; var xRec: Record KVSPSAJobPSPLine; CurrFieldNo: Integer)
    begin
        if CurrFieldNo <> Rec.FieldNo(Rec."Total Price (LCY)") then
            exit;
        if Rec."Total Price (LCY)" = xRec."Total Price (LCY)" then
            exit;
        if not RecordMustBeChecked() then
            exit;

        if ModificationIsNotAllowedPSPLine(Rec) then
            Error(C_KVS_PSPLineFieldError, Rec.FieldCaption(Rec."Total Price (LCY)"), Rec.GetLineNoAndUniquePos());
    end;

    [EventSubscriber(ObjectType::Table, Database::KVSPSAJobPSPLine, 'OnBeforeValidateEvent', 'Invoicing Quantity', false, false)]
    internal procedure CheckUserPermissionBeforeValidateInvoicingQuantityInPSPLine(var Rec: Record KVSPSAJobPSPLine; var xRec: Record KVSPSAJobPSPLine; CurrFieldNo: Integer)
    begin
        if CurrFieldNo <> Rec.FieldNo(Rec."Invoicing Quantity") then
            exit;
        if Rec."Invoicing Quantity" = xRec."Invoicing Quantity" then
            exit;
        if not RecordMustBeChecked() then
            exit;

        if ModificationIsNotAllowedPSPLine(Rec) then
            Error(C_KVS_PSPLineFieldError, Rec.FieldCaption(Rec."Invoicing Quantity"), Rec.GetLineNoAndUniquePos());
    end;

    [EventSubscriber(ObjectType::Table, Database::KVSPSAJobPSPLine, 'OnBeforeValidateEvent', 'Manual Invoicing Quantity', false, false)]
    internal procedure CheckUserPermissionBeforeValidateManualInvoicingQuantityInPSPLine(var Rec: Record KVSPSAJobPSPLine; var xRec: Record KVSPSAJobPSPLine; CurrFieldNo: Integer)
    begin
        if CurrFieldNo <> Rec.FieldNo(Rec."Manual Invoicing Quantity") then
            exit;
        if Rec."Manual Invoicing Quantity" = xRec."Manual Invoicing Quantity" then
            exit;
        if not RecordMustBeChecked() then
            exit;

        if ModificationIsNotAllowedPSPLine(Rec) then
            Error(C_KVS_PSPLineFieldError, Rec.FieldCaption(Rec."Manual Invoicing Quantity"), Rec.GetLineNoAndUniquePos());
    end;

    [EventSubscriber(ObjectType::Table, Database::KVSPSAJobPSPLine, 'OnBeforeValidateEvent', 'KVSPSAInvoicUnitOfMeasureCode', false, false)]
    internal procedure CheckUserPermissionBeforeValidateInvoicingUnitofMeasureCodeInPSPLine(var Rec: Record KVSPSAJobPSPLine; var xRec: Record KVSPSAJobPSPLine; CurrFieldNo: Integer)
    begin
        if CurrFieldNo <> Rec.FieldNo(Rec.KVSPSAInvoicUnitOfMeasureCode) then
            exit;
        if Rec.KVSPSAInvoicUnitOfMeasureCode = xRec.KVSPSAInvoicUnitOfMeasureCode then
            exit;
        if not RecordMustBeChecked() then
            exit;

        if ModificationIsNotAllowedPSPLine(Rec) then
            Error(C_KVS_PSPLineFieldError, Rec.FieldCaption(Rec.KVSPSAInvoicUnitOfMeasureCode), Rec.GetLineNoAndUniquePos());
    end;

    [EventSubscriber(ObjectType::Table, Database::KVSPSAJobPSPLine, 'OnBeforeValidateEvent', 'Unit of Measure Code', false, false)]
    internal procedure CheckUserPermissionBeforeValidateUnitofMeasureCodeInPSPLine(var Rec: Record KVSPSAJobPSPLine; var xRec: Record KVSPSAJobPSPLine; CurrFieldNo: Integer)
    begin
        if CurrFieldNo <> Rec.FieldNo(Rec."Unit of Measure Code") then
            exit;
        if Rec."Unit of Measure Code" = xRec."Unit of Measure Code" then
            exit;
        if not RecordMustBeChecked() then
            exit;

        if ModificationIsNotAllowedPSPLine(Rec) then
            Error(C_KVS_PSPLineFieldError, Rec.FieldCaption(Rec."Unit of Measure Code"), Rec.GetLineNoAndUniquePos());
    end;

    [EventSubscriber(ObjectType::Table, Database::KVSPSAJobPSPLine, 'OnBeforeValidateEvent', 'Line Discount %', false, false)]
    internal procedure CheckUserPermissionBeforeValidateLineDiscountInPSPLine(var Rec: Record KVSPSAJobPSPLine; var xRec: Record KVSPSAJobPSPLine; CurrFieldNo: Integer)
    begin
        if CurrFieldNo <> Rec.FieldNo(Rec."Line Discount %") then
            exit;
        if Rec."Line Discount %" = xRec."Line Discount %" then
            exit;
        if not RecordMustBeChecked() then
            exit;

        if ModificationIsNotAllowedPSPLine(Rec) then
            Error(C_KVS_PSPLineFieldError, Rec.FieldCaption(Rec."Line Discount %"), Rec.GetLineNoAndUniquePos());
    end;

    [EventSubscriber(ObjectType::Table, Database::KVSPSAJobPSPLine, 'OnBeforeValidateEvent', 'Line Discount Amount (LCY)', false, false)]
    internal procedure CheckUserPermissionBeforeValidateLineDiscountAmountLCYInPSPLine(var Rec: Record KVSPSAJobPSPLine; var xRec: Record KVSPSAJobPSPLine; CurrFieldNo: Integer)
    begin
        if CurrFieldNo <> Rec.FieldNo(Rec."Line Discount Amount (LCY)") then
            exit;
        if Rec."Line Discount Amount (LCY)" = xRec."Line Discount Amount (LCY)" then
            exit;
        if not RecordMustBeChecked() then
            exit;

        if ModificationIsNotAllowedPSPLine(Rec) then
            Error(C_KVS_PSPLineFieldError, Rec.FieldCaption(Rec."Line Discount Amount (LCY)"), Rec.GetLineNoAndUniquePos());
    end;

    [EventSubscriber(ObjectType::Table, Database::KVSPSAJobPSPLine, 'OnBeforeValidateEvent', 'Cost Factor', false, false)]
    internal procedure CheckUserPermissionBeforeValidateCostFactorInPSPLine(var Rec: Record KVSPSAJobPSPLine; var xRec: Record KVSPSAJobPSPLine; CurrFieldNo: Integer)
    begin
        if CurrFieldNo <> Rec.FieldNo(Rec."Cost Factor") then
            exit;
        if Rec."Cost Factor" = xRec."Cost Factor" then
            exit;
        if not RecordMustBeChecked() then
            exit;

        if ModificationIsNotAllowedPSPLine(Rec) then
            Error(C_KVS_PSPLineFieldError, Rec.FieldCaption(Rec."Cost Factor"), Rec.GetLineNoAndUniquePos());
    end;

    [EventSubscriber(ObjectType::Table, Database::KVSPSAJobPSPLine, 'OnBeforeValidateEvent', 'Status', false, false)]
    internal procedure CheckUserPermissionBeforeValidateStatusInPSPLine(var Rec: Record KVSPSAJobPSPLine; var xRec: Record KVSPSAJobPSPLine; CurrFieldNo: Integer)
    begin
        if CurrFieldNo <> Rec.FieldNo(Rec.PSPStatus) then
            exit;
        if Rec.PSPStatus = xRec.PSPStatus then
            exit;
        if not RecordMustBeChecked() then
            exit;

        if ModificationIsNotAllowedPSPLine(Rec) or
           (Rec.PSPStatus <> xRec.PSPStatus)
        then
            Error(C_KVS_PSPLineFieldError, Rec.FieldCaption(Rec.PSPStatus), Rec.GetLineNoAndUniquePos());
    end;

    [EventSubscriber(ObjectType::Table, Database::KVSPSAJobPSPLine, 'OnBeforeValidateEvent', 'Unit Price (ICY)', false, false)]
    internal procedure CheckUserPermissionBeforeValidateUnitPriceICYInPSPLine(var Rec: Record KVSPSAJobPSPLine; var xRec: Record KVSPSAJobPSPLine; CurrFieldNo: Integer)
    begin
        if CurrFieldNo <> Rec.FieldNo(Rec."Unit Price (ICY)") then
            exit;
        if Rec."Unit Price (ICY)" = xRec."Unit Price (ICY)" then
            exit;
        if not RecordMustBeChecked() then
            exit;

        if ModificationIsNotAllowedPSPLine(Rec) then
            Error(C_KVS_PSPLineFieldError, Rec.FieldCaption(Rec."Unit Price (ICY)"), Rec.GetLineNoAndUniquePos());
    end;

    [EventSubscriber(ObjectType::Table, Database::KVSPSAJobPSPLine, 'OnBeforeValidateEvent', 'Total Price (ICY)', false, false)]
    internal procedure CheckUserPermissionBeforeValidateTotalPriceICYInPSPLine(var Rec: Record KVSPSAJobPSPLine; var xRec: Record KVSPSAJobPSPLine; CurrFieldNo: Integer)
    begin
        if CurrFieldNo <> Rec.FieldNo(Rec."Total Price (ICY)") then
            exit;
        if Rec."Total Price (ICY)" = xRec."Total Price (ICY)" then
            exit;
        if not RecordMustBeChecked() then
            exit;

        if ModificationIsNotAllowedPSPLine(Rec) then
            Error(C_KVS_PSPLineFieldError, Rec.FieldCaption(Rec."Total Price (ICY)"), Rec.GetLineNoAndUniquePos());
    end;

    [EventSubscriber(ObjectType::Table, Database::KVSPSAJobPSPLine, 'OnBeforeValidateEvent', 'Line Discount Amount (ICY)', false, false)]
    internal procedure CheckUserPermissionBeforeValidateLineDiscountAmountICYInPSPLine(var Rec: Record KVSPSAJobPSPLine; var xRec: Record KVSPSAJobPSPLine; CurrFieldNo: Integer)
    begin
        if CurrFieldNo <> Rec.FieldNo(Rec."Line Discount Amount (ICY)") then
            exit;
        if Rec."Line Discount Amount (ICY)" = xRec."Line Discount Amount (ICY)" then
            exit;
        if not RecordMustBeChecked() then
            exit;

        if ModificationIsNotAllowedPSPLine(Rec) then
            Error(C_KVS_PSPLineFieldError, Rec.FieldCaption(Rec."Line Discount Amount (ICY)"), Rec.GetLineNoAndUniquePos());
    end;

    [EventSubscriber(ObjectType::Table, Database::KVSPSAJobPSPLine, 'OnBeforeValidateEvent', 'HISPSP Overhead Level 1 (LCY)', false, false)]
    internal procedure CheckUserPermissionBeforeValidatePSPOverheadLevel1LCYInPSPLine(var Rec: Record KVSPSAJobPSPLine; var xRec: Record KVSPSAJobPSPLine; CurrFieldNo: Integer)
    begin
        if CurrFieldNo <> Rec.FieldNo(Rec."HISPSP Overhead Level 1 (LCY)") then
            exit;
        if Rec."HISPSP Overhead Level 1 (LCY)" = xRec."HISPSP Overhead Level 1 (LCY)" then
            exit;
        if not RecordMustBeChecked() then
            exit;

        if ModificationIsNotAllowedPSPLine(Rec) then
            Error(C_KVS_PSPLineFieldError, Rec.FieldCaption(Rec."HISPSP Overhead Level 1 (LCY)"), Rec.GetLineNoAndUniquePos());
    end;

    [EventSubscriber(ObjectType::Table, Database::KVSPSAJobPSPLine, 'OnBeforeValidateEvent', 'HISPSP Overhead Level 2 (LCY)', false, false)]
    internal procedure CheckUserPermissionBeforeValidatePSPOverheadLevel2LCYInPSPLine(var Rec: Record KVSPSAJobPSPLine; var xRec: Record KVSPSAJobPSPLine; CurrFieldNo: Integer)
    begin
        if CurrFieldNo <> Rec.FieldNo(Rec."HISPSP Overhead Level 2 (LCY)") then
            exit;
        if Rec."HISPSP Overhead Level 2 (LCY)" = xRec."HISPSP Overhead Level 2 (LCY)" then
            exit;
        if not RecordMustBeChecked() then
            exit;

        if ModificationIsNotAllowedPSPLine(Rec) then
            Error(C_KVS_PSPLineFieldError, Rec.FieldCaption(Rec."HISPSP Overhead Level 2 (LCY)"), Rec.GetLineNoAndUniquePos());
    end;

    [EventSubscriber(ObjectType::Table, Database::KVSPSAJobPSPLine, 'OnBeforeValidateEvent', 'HISPSPAdministration Oh. (LCY)', false, false)]
    internal procedure CheckUserPermissionBeforeValidatePSPAdministrationOhLCYInPSPLine(var Rec: Record KVSPSAJobPSPLine; var xRec: Record KVSPSAJobPSPLine; CurrFieldNo: Integer)
    begin
        if CurrFieldNo <> Rec.FieldNo(Rec."HISPSPAdministration Oh. (LCY)") then
            exit;
        if Rec."HISPSPAdministration Oh. (LCY)" = xRec."HISPSPAdministration Oh. (LCY)" then
            exit;
        if not RecordMustBeChecked() then
            exit;

        if ModificationIsNotAllowedPSPLine(Rec) then
            Error(C_KVS_PSPLineFieldError, Rec.FieldCaption(Rec."HISPSPAdministration Oh. (LCY)"), Rec.GetLineNoAndUniquePos());
    end;

    [EventSubscriber(ObjectType::Table, Database::KVSPSAJobPSPLine, 'OnBeforeValidateEvent', 'HISPSP Sales Overhead (LCY)', false, false)]
    internal procedure CheckUserPermissionBeforeValidatePSPSalesOverheadLCYInPSPLine(var Rec: Record KVSPSAJobPSPLine; var xRec: Record KVSPSAJobPSPLine; CurrFieldNo: Integer)
    begin
        if CurrFieldNo <> Rec.FieldNo(Rec."HISPSP Sales Overhead (LCY)") then
            exit;
        if Rec."HISPSP Sales Overhead (LCY)" = xRec."HISPSP Sales Overhead (LCY)" then
            exit;
        if not RecordMustBeChecked() then
            exit;

        if ModificationIsNotAllowedPSPLine(Rec) then
            Error(C_KVS_PSPLineFieldError, Rec.FieldCaption(Rec."HISPSP Sales Overhead (LCY)"), Rec.GetLineNoAndUniquePos());
    end;

    [EventSubscriber(ObjectType::Table, Database::KVSPSAJobPSPLine, 'OnBeforeValidateEvent', 'HISPSP Risk Overhead (LCY)', false, false)]
    internal procedure CheckUserPermissionBeforeValidatePSPRiskOverheadLCYInPSPLine(var Rec: Record KVSPSAJobPSPLine; var xRec: Record KVSPSAJobPSPLine; CurrFieldNo: Integer)
    begin
        if CurrFieldNo <> Rec.FieldNo(Rec."HISPSP Risk Overhead (LCY)") then
            exit;
        if Rec."HISPSP Risk Overhead (LCY)" = xRec."HISPSP Risk Overhead (LCY)" then
            exit;
        if not RecordMustBeChecked() then
            exit;

        if ModificationIsNotAllowedPSPLine(Rec) then
            Error(C_KVS_PSPLineFieldError, Rec.FieldCaption(Rec."HISPSP Risk Overhead (LCY)"), Rec.GetLineNoAndUniquePos());
    end;

    [EventSubscriber(ObjectType::Table, Database::KVSPSAJobPSPLine, 'OnBeforeValidateEvent', 'HISPSP Interest Overhead (LCY)', false, false)]
    internal procedure CheckUserPermissionBeforeValidatePSPInterestOverheadLCYInPSPLine(var Rec: Record KVSPSAJobPSPLine; var xRec: Record KVSPSAJobPSPLine; CurrFieldNo: Integer)
    begin
        if CurrFieldNo <> Rec.FieldNo(Rec."HISPSP Interest Overhead (LCY)") then
            exit;
        if Rec."HISPSP Interest Overhead (LCY)" = xRec."HISPSP Interest Overhead (LCY)" then
            exit;
        if not RecordMustBeChecked() then
            exit;

        if ModificationIsNotAllowedPSPLine(Rec) then
            Error(C_KVS_PSPLineFieldError, Rec.FieldCaption(Rec."HISPSP Interest Overhead (LCY)"), Rec.GetLineNoAndUniquePos());
    end;

    [EventSubscriber(ObjectType::Table, Database::KVSPSAJobPSPLine, 'OnBeforeValidateEvent', 'HISPSPTotalCost with Oh (LCY)', false, false)]
    internal procedure CheckUserPermissionBeforeValidatePSPTotalCostwithOhLCYInPSPLine(var Rec: Record KVSPSAJobPSPLine; var xRec: Record KVSPSAJobPSPLine; CurrFieldNo: Integer)
    begin
        if CurrFieldNo <> Rec.FieldNo(Rec."HISPSPTotalCost with Oh (LCY)") then
            exit;
        if Rec."HISPSPTotalCost with Oh (LCY)" = xRec."HISPSPTotalCost with Oh (LCY)" then
            exit;
        if not RecordMustBeChecked() then
            exit;

        if ModificationIsNotAllowedPSPLine(Rec) then
            Error(C_KVS_PSPLineFieldError, Rec.FieldCaption(Rec."HISPSPTotalCost with Oh (LCY)"), Rec.GetLineNoAndUniquePos());
    end;

    [EventSubscriber(ObjectType::Table, Database::"KVSPSA Job Budget Line", 'OnBeforeValidateEvent', 'Type', false, false)]
    internal procedure CheckUserPermissionBeforeValidateTypeInBudgetLine(var Rec: Record "KVSPSA Job Budget Line"; var xRec: Record "KVSPSA Job Budget Line"; CurrFieldNo: Integer)
    begin
        if CurrFieldNo <> Rec.FieldNo(Rec.Type) then
            exit;
        if Rec.Type = xRec.Type then
            exit;
        if not RecordMustBeChecked() then
            exit;

        if ModificationIsNotAllowedBudgetLine(Rec) then
            Error(C_KVS_BudgetLineFieldError, Rec.FieldCaption(Rec.Type), Rec.GetLineNoAndUniquePos());
    end;

    [EventSubscriber(ObjectType::Table, Database::"KVSPSA Job Budget Line", 'OnBeforeValidateEvent', 'No.', false, false)]
    internal procedure CheckUserPermissionBeforeValidateNoInBudgetLine(var Rec: Record "KVSPSA Job Budget Line"; var xRec: Record "KVSPSA Job Budget Line"; CurrFieldNo: Integer)
    begin
        if CurrFieldNo <> Rec.FieldNo(Rec."No.") then
            exit;
        if Rec."No." = xRec."No." then
            exit;
        if not RecordMustBeChecked() then
            exit;

        if ModificationIsNotAllowedBudgetLine(Rec) then
            Error(C_KVS_BudgetLineFieldError, Rec.FieldCaption(Rec."No."), Rec.GetLineNoAndUniquePos());
    end;

    [EventSubscriber(ObjectType::Table, Database::"KVSPSA Job Budget Line", 'OnBeforeValidateEvent', 'Direct Unit Cost (LCY)', false, false)]
    internal procedure CheckUserPermissionBeforeValidateDirectUnitCostLCYInBudgetLine(var Rec: Record "KVSPSA Job Budget Line"; var xRec: Record "KVSPSA Job Budget Line"; CurrFieldNo: Integer)
    begin
        if CurrFieldNo <> Rec.FieldNo(Rec."Direct Unit Cost (LCY)") then
            exit;
        if Rec."Direct Unit Cost (LCY)" = xRec."Direct Unit Cost (LCY)" then
            exit;
        if not RecordMustBeChecked() then
            exit;

        if ModificationIsNotAllowedBudgetLine(Rec) then
            Error(C_KVS_BudgetLineFieldError, Rec.FieldCaption(Rec."Direct Unit Cost (LCY)"), Rec.GetLineNoAndUniquePos());
    end;

    [EventSubscriber(ObjectType::Table, Database::"KVSPSA Job Budget Line", 'OnBeforeValidateEvent', 'Unit Cost (LCY)', false, false)]
    internal procedure CheckUserPermissionBeforeValidateUnitCostLCYInBudgetLine(var Rec: Record "KVSPSA Job Budget Line"; var xRec: Record "KVSPSA Job Budget Line"; CurrFieldNo: Integer)
    begin
        if CurrFieldNo <> Rec.FieldNo(Rec."Unit Cost (LCY)") then
            exit;
        if Rec."Unit Cost (LCY)" = xRec."Unit Cost (LCY)" then
            exit;
        if not RecordMustBeChecked() then
            exit;

        if ModificationIsNotAllowedBudgetLine(Rec) then
            Error(C_KVS_BudgetLineFieldError, Rec.FieldCaption(Rec."Unit Cost (LCY)"), Rec.GetLineNoAndUniquePos());
    end;

    [EventSubscriber(ObjectType::Table, Database::"KVSPSA Job Budget Line", 'OnBeforeValidateEvent', 'Unit Price (LCY)', false, false)]
    internal procedure CheckUserPermissionBeforeValidateUnitPriceLCYInBudgetLine(var Rec: Record "KVSPSA Job Budget Line"; var xRec: Record "KVSPSA Job Budget Line"; CurrFieldNo: Integer)
    begin
        if CurrFieldNo <> Rec.FieldNo(Rec."Unit Price (LCY)") then
            exit;
        if Rec."Unit Price (LCY)" = xRec."Unit Price (LCY)" then
            exit;
        if not RecordMustBeChecked() then
            exit;

        if ModificationIsNotAllowedBudgetLine(Rec) then
            Error(C_KVS_BudgetLineFieldError, Rec.FieldCaption(Rec."Unit Price (LCY)"), Rec.GetLineNoAndUniquePos());
    end;

    [EventSubscriber(ObjectType::Table, Database::"KVSPSA Job Budget Line", 'OnBeforeValidateEvent', 'Line Discount %', false, false)]
    internal procedure CheckUserPermissionBeforeValidateLineDiscountInBudgetLine(var Rec: Record "KVSPSA Job Budget Line"; var xRec: Record "KVSPSA Job Budget Line"; CurrFieldNo: Integer)
    begin
        if CurrFieldNo <> Rec.FieldNo(Rec."Line Discount %") then
            exit;
        if Rec."Line Discount %" = xRec."Line Discount %" then
            exit;
        if not RecordMustBeChecked() then
            exit;

        if ModificationIsNotAllowedBudgetLine(Rec) then
            Error(C_KVS_BudgetLineFieldError, Rec.FieldCaption(Rec."Line Discount %"), Rec.GetLineNoAndUniquePos());
    end;

    [EventSubscriber(ObjectType::Table, Database::"KVSPSA Job Budget Line", 'OnBeforeValidateEvent', 'KVSPSAInvoicing Type', false, false)]
    internal procedure CheckUserPermissionBeforeValidateInvoicingTypeInBudgetLine(var Rec: Record "KVSPSA Job Budget Line"; var xRec: Record "KVSPSA Job Budget Line"; CurrFieldNo: Integer)
    begin
        if CurrFieldNo <> Rec.FieldNo(Rec."KVSPSAInvoicing Type") then
            exit;
        if Rec."KVSPSAInvoicing Type" = xRec."KVSPSAInvoicing Type" then
            exit;
        if not RecordMustBeChecked() then
            exit;

        if ModificationIsNotAllowedBudgetLine(Rec) then
            Error(C_KVS_BudgetLineFieldError, Rec.FieldCaption(Rec."KVSPSAInvoicing Type"), Rec.GetLineNoAndUniquePos());
    end;

    [EventSubscriber(ObjectType::Table, Database::"KVSPSA Job Budget Line", 'OnBeforeValidateEvent', 'Invoicing Qty. per UOM', false, false)]
    internal procedure CheckUserPermissionBeforeValidateInvoicingQtyperUOMInBudgetLine(var Rec: Record "KVSPSA Job Budget Line"; var xRec: Record "KVSPSA Job Budget Line"; CurrFieldNo: Integer)
    begin
        if CurrFieldNo <> Rec.FieldNo(Rec."Invoicing Qty. per UOM") then
            exit;
        if Rec."Invoicing Qty. per UOM" = xRec."Invoicing Qty. per UOM" then
            exit;
        if not RecordMustBeChecked() then
            exit;

        if ModificationIsNotAllowedBudgetLine(Rec) then
            Error(C_KVS_BudgetLineFieldError, Rec.FieldCaption(Rec."Invoicing Qty. per UOM"), Rec.GetLineNoAndUniquePos());
    end;

    [EventSubscriber(ObjectType::Table, Database::"KVSPSA Job Budget Line", 'OnBeforeValidateEvent', 'Invoicing Unit Cost (LCY)', false, false)]
    internal procedure CheckUserPermissionBeforeValidateInvoicingUnitCostLCYInBudgetLine(var Rec: Record "KVSPSA Job Budget Line"; var xRec: Record "KVSPSA Job Budget Line"; CurrFieldNo: Integer)
    begin
        if CurrFieldNo <> Rec.FieldNo(Rec."Invoicing Unit Cost (LCY)") then
            exit;
        if Rec."Invoicing Unit Cost (LCY)" = xRec."Invoicing Unit Cost (LCY)" then
            exit;
        if not RecordMustBeChecked() then
            exit;

        if ModificationIsNotAllowedBudgetLine(Rec) then
            Error(C_KVS_BudgetLineFieldError, Rec.FieldCaption(Rec."Invoicing Unit Cost (LCY)"), Rec.GetLineNoAndUniquePos());
    end;

    [EventSubscriber(ObjectType::Table, Database::"KVSPSA Job Budget Line", 'OnBeforeValidateEvent', 'KVSPSAInvoicUnitOfMeasureCode', false, false)]
    internal procedure CheckUserPermissionBeforeValidateInvoicingUnitofMeasureCodeInBudgetLine(var Rec: Record "KVSPSA Job Budget Line"; var xRec: Record "KVSPSA Job Budget Line"; CurrFieldNo: Integer)
    begin
        if CurrFieldNo <> Rec.FieldNo(Rec.KVSPSAInvoicUnitOfMeasureCode) then
            exit;
        if Rec.KVSPSAInvoicUnitOfMeasureCode = xRec.KVSPSAInvoicUnitOfMeasureCode then
            exit;
        if not RecordMustBeChecked() then
            exit;

        if ModificationIsNotAllowedBudgetLine(Rec) then
            Error(C_KVS_BudgetLineFieldError, Rec.FieldCaption(Rec.KVSPSAInvoicUnitOfMeasureCode), Rec.GetLineNoAndUniquePos());
    end;

    [EventSubscriber(ObjectType::Table, Database::"KVSPSA Job Budget Line", 'OnBeforeValidateEvent', 'Invoicing Qty. %', false, false)]
    internal procedure CheckUserPermissionBeforeValidateInvoicingQtyInBudgetLine(var Rec: Record "KVSPSA Job Budget Line"; var xRec: Record "KVSPSA Job Budget Line"; CurrFieldNo: Integer)
    begin
        if CurrFieldNo <> Rec.FieldNo(Rec."Invoicing Qty. %") then
            exit;
        if Rec."Invoicing Qty. %" = xRec."Invoicing Qty. %" then
            exit;
        if not RecordMustBeChecked() then
            exit;

        if ModificationIsNotAllowedBudgetLine(Rec) then
            Error(C_KVS_BudgetLineFieldError, Rec.FieldCaption(Rec."Invoicing Qty. %"), Rec.GetLineNoAndUniquePos());
    end;

    [EventSubscriber(ObjectType::Table, Database::"KVSPSA Job Budget Line", 'OnBeforeValidateEvent', 'Sales Price in FCY', false, false)]
    internal procedure CheckUserPermissionBeforeValidateSalesPriceinFCYInBudgetLine(var Rec: Record "KVSPSA Job Budget Line"; var xRec: Record "KVSPSA Job Budget Line"; CurrFieldNo: Integer)
    begin
        if CurrFieldNo <> Rec.FieldNo(Rec."Sales Price in FCY") then
            exit;
        if Rec."Sales Price in FCY" = xRec."Sales Price in FCY" then
            exit;
        if not RecordMustBeChecked() then
            exit;

        if ModificationIsNotAllowedBudgetLine(Rec) then
            Error(C_KVS_BudgetLineFieldError, Rec.FieldCaption(Rec."Sales Price in FCY"), Rec.GetLineNoAndUniquePos());
    end;

    [EventSubscriber(ObjectType::Table, Database::"KVSPSA Job Budget Line", 'OnBeforeValidateEvent', 'Unit Price (ICY)', false, false)]
    internal procedure CheckUserPermissionBeforeValidateUnitPriceICYInBudgetLine(var Rec: Record "KVSPSA Job Budget Line"; var xRec: Record "KVSPSA Job Budget Line"; CurrFieldNo: Integer)
    begin
        if CurrFieldNo <> Rec.FieldNo(Rec."Unit Price (ICY)") then
            exit;
        if Rec."Unit Price (ICY)" = xRec."Unit Price (ICY)" then
            exit;
        if not RecordMustBeChecked() then
            exit;

        if ModificationIsNotAllowedBudgetLine(Rec) then
            Error(C_KVS_BudgetLineFieldError, Rec.FieldCaption(Rec."Unit Price (ICY)"), Rec.GetLineNoAndUniquePos());
    end;

    [EventSubscriber(ObjectType::Table, Database::"KVSPSA Job Budget Line", 'OnBeforeValidateEvent', 'Sales Unit Cost', false, false)]
    internal procedure CheckUserPermissionBeforeValidateSalesUnitCostInBudgetLine(var Rec: Record "KVSPSA Job Budget Line"; var xRec: Record "KVSPSA Job Budget Line"; CurrFieldNo: Integer)
    begin
        if CurrFieldNo <> Rec.FieldNo(Rec."Sales Unit Cost") then
            exit;
        if Rec."Sales Unit Cost" = xRec."Sales Unit Cost" then
            exit;
        if not RecordMustBeChecked() then
            exit;

        if ModificationIsNotAllowedBudgetLine(Rec) then
            Error(C_KVS_BudgetLineFieldError, Rec.FieldCaption(Rec."Sales Unit Cost"), Rec.GetLineNoAndUniquePos());
    end;

    [EventSubscriber(ObjectType::Table, Database::"KVSPSA Job Budget Line", 'OnBeforeValidateEvent', 'Purch. Unit Price', false, false)]
    internal procedure CheckUserPermissionBeforeValidatePurchUnitPriceInBudgetLine(var Rec: Record "KVSPSA Job Budget Line"; var xRec: Record "KVSPSA Job Budget Line"; CurrFieldNo: Integer)
    begin
        if CurrFieldNo <> Rec.FieldNo(Rec."Purch. Unit Price") then
            exit;
        if Rec."Purch. Unit Price" = xRec."Purch. Unit Price" then
            exit;
        if not RecordMustBeChecked() then
            exit;

        if ModificationIsNotAllowedBudgetLine(Rec) then
            Error(C_KVS_BudgetLineFieldError, Rec.FieldCaption(Rec."Purch. Unit Price"), Rec.GetLineNoAndUniquePos());
    end;

    local procedure SetJobLost(var JobVar: Record Job)
    var
        JobLossReasonLoc: Record "HISJob Loss Reason";
        UserSetupLoc: Record "User Setup";
    begin
        if CheckActivatedBySetup() and
           not UserHasPermission()
        then
            Error(C_KVS_NoAllowancetoChangeStatusErr, UserSetupLoc.FieldCaption("HISAllow Job Status Change"));

        if not (JobVar.Status in [JobVar.Status::Quote, JobVar.Status::Planning, JobVar.Status::Lost]) then
            JobVar.FieldError(Status);

        JobLossReasonLoc.Reset();
        JobLossReasonLoc.Code := JobVar."HISJob Loss Reason Code";
        if Page.RunModal(0, JobLossReasonLoc) <> Action::LookupOK then begin
            if JobVar.Status = JobVar.Status::Lost then
                if Confirm(C_KVS_ResetStatusQst, false, JobVar.FieldCaption("HISJob Loss Reason Code")) then begin
                    JobVar."HISJob Loss Reason Code" := '';
                    JobVar.Validate(Status, JobVar.Status::Quote);
                    JobVar.Modify(true);
                    exit;
                end;
            exit;
        end;

        JobVar."HISJob Loss Reason Code" := JobLossReasonLoc.Code;
        JobVar.Validate(Status, JobVar.Status::Lost);
        JobVar.Modify(true);
    end;

    [EventSubscriber(ObjectType::Page, Page::"Job Card", 'OnAfterActionEvent', 'HISSetLoss', false, false)]
    local procedure SetJobLossOnJobCard(var Rec: Record Job)
    begin
        SetJobLost(Rec);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Purchase Header", 'OnAfterValidateEvent', 'KVSPSAJob No.', false, false)]
    local procedure CheckFinalInvoiceInJobAfterValidateJobNoInPurchaseHeader(var Rec: Record "Purchase Header"; var xRec: Record "Purchase Header"; CurrFieldNo: Integer)
    begin
        if Rec."Document Type" = Rec."Document Type"::Order then
            CheckFinalInvoiceInJob(Rec."KVSPSAJob No.", xRec."KVSPSAJob No.");
    end;

    [EventSubscriber(ObjectType::Table, Database::"Purchase Line", 'OnAfterValidateEvent', 'Job No.', false, false)]
    local procedure CheckFinalInvoiceInJobAfterValidateJobNoInPurchaseLine(var Rec: Record "Purchase Line"; var xRec: Record "Purchase Line"; CurrFieldNo: Integer)
    var
        PurchaseHeaderLoc: Record "Purchase Header";
    begin
        if Rec."Document Type" = Rec."Document Type"::Order then begin
            // skip CheckFinalInvoiceInJob if message is already displayed on purchase header
            PurchaseHeaderLoc.Get(Rec."Document Type", Rec."Document No.");
            if PurchaseHeaderLoc."KVSPSAJob No." <> Rec."Job No." then
                CheckFinalInvoiceInJob(Rec."Job No.", xRec."Job No.");
        end;
    end;

    local procedure CheckFinalInvoiceInJob(JobNoPar: Code[20]; xRecJobNoPar: Code[20])
    var
        JobLoc: Record Job;
    begin
        if (JobNoPar = '') or
           (xRecJobNoPar = JobNoPar)
        then
            exit;

        JobLoc.Get(JobNoPar);
        if JobLoc."KVSPSAClosing Invoice created" then
            if not Confirm(C_KVS_JobFinalInvoiceErr, false, JobNoPar) then
                Error(C_KVS_CancelByUserErr);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Sales Header", 'OnCheckSalesPostRestrictions', '', false, false)]
    local procedure CheckJobPostingSetupCheckSalesPostRestrictions(var Sender: Record "Sales Header")
    begin
        CheckJobSalesSetup(Sender);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Purchase Header", 'OnCheckPurchasePostRestrictions', '', false, false)]
    local procedure CheckJobPostingSetupCheckPurchasePostRestrictions(var Sender: Record "Purchase Header")
    begin
        CheckJobPurchaseSetup(Sender);
    end;

    local procedure CheckJobSalesSetup(SalesHeaderPar: Record "Sales Header")
    var
        SalesReceivablesSetupLoc: Record "Sales & Receivables Setup";
        SalesLineLoc: Record "Sales Line";
        UserSetupLoc: Record "User Setup";
        LinewithoutJobFoundLoc: Boolean;
    begin
        SalesReceivablesSetupLoc.Get();
        if not SalesReceivablesSetupLoc.HISNoDocumentPostingwoJobNo then
            exit;

        UserSetupLoc.Get(UserId);
        if UserSetupLoc.HISAllowSalesPostingwoJobNo then
            exit;

        SalesLineLoc.Reset();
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

        if not LinewithoutJobFoundLoc then
            if SalesHeaderPar.Invoice then begin
                SalesLineLoc.SetFilter("Qty. to Invoice", '<>0');
                LinewithoutJobFoundLoc := not SalesLineLoc.IsEmpty;
                SalesLineLoc.SetRange("Qty. to Invoice");
            end;
        if not LinewithoutJobFoundLoc then
            if SalesHeaderPar.Receive then begin
                SalesLineLoc.SetFilter("Return Qty. to Receive", '<>0');
                LinewithoutJobFoundLoc := not SalesLineLoc.IsEmpty;
                SalesLineLoc.SetRange("Return Qty. to Receive");
            end;

        if LinewithoutJobFoundLoc then
            Error(C_KVS_JobLinkMissingErr, SalesHeaderPar."Document Type", SalesHeaderPar."No.");
    end;

    local procedure CheckJobPurchaseSetup(PurchaseHeaderPar: Record "Purchase Header")
    var
        PurchaseLineLoc: Record "Purchase Line";
        PurchasesPayablesSetupLoc: Record "Purchases & Payables Setup";
        UserSetupLoc: Record "User Setup";
        LinewithoutJobFoundLoc: Boolean;
    begin
        PurchasesPayablesSetupLoc.Get();
        if not PurchasesPayablesSetupLoc.HISNoDocumentPostingwoJobNo then
            exit;

        UserSetupLoc.Get(UserId);
        if UserSetupLoc."HISAllowPurchPostingwoJob No." then
            exit;

        PurchaseLineLoc.Reset();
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

        if not LinewithoutJobFoundLoc then
            if PurchaseHeaderPar.Invoice then begin
                PurchaseLineLoc.SetFilter("Qty. to Invoice", '<>0');
                LinewithoutJobFoundLoc := not PurchaseLineLoc.IsEmpty;
                PurchaseLineLoc.SetRange("Qty. to Invoice");
            end;
        if not LinewithoutJobFoundLoc then
            if PurchaseHeaderPar.Ship then begin
                PurchaseLineLoc.SetFilter("Return Qty. to Ship", '<>0');
                LinewithoutJobFoundLoc := not PurchaseLineLoc.IsEmpty;
                PurchaseLineLoc.SetRange("Return Qty. to Ship");
            end;

        if LinewithoutJobFoundLoc then
            Error(C_KVS_JobLinkMissingErr, PurchaseHeaderPar."Document Type", PurchaseHeaderPar."No.");
    end;
}
