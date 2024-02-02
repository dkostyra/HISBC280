codeunit 50113 "Ext. PSA Job Budget Line Templ"
{
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-11-11  stw     697          New Fields: Purchase by Vendor, Direct Unit Cost (LCY)


    trigger OnRun()
    begin
    end;

    [EventSubscriber(ObjectType::Table, 5025886, 'OnAfterValidateEvent', 'No.', false, false)]
    local procedure CalcUnitCostAfterValidateNo(var Rec: Record "KVSPSA Job BudgetLine Template"; var xRec: Record "KVSPSA Job BudgetLine Template"; CurrFieldNo: Integer)
    begin
        CalcUnitCost(Rec);
    end;

    [EventSubscriber(ObjectType::Table, 5025886, 'OnAfterValidateEvent', 'Quantity', false, false)]
    local procedure CalcUnitCostAfterValidateQuantity(var Rec: Record "KVSPSA Job BudgetLine Template"; var xRec: Record "KVSPSA Job BudgetLine Template"; CurrFieldNo: Integer)
    begin
        if Rec.Type <> Rec.Type::Item then begin
            exit;
        end;
        CalcUnitCost(Rec);
    end;

    [EventSubscriber(ObjectType::Table, 5025886, 'OnAfterValidateEvent', 'Work Type Code', false, false)]
    local procedure CalcUnitCostAfterValidateWorkType(var Rec: Record "KVSPSA Job BudgetLine Template"; var xRec: Record "KVSPSA Job BudgetLine Template"; CurrFieldNo: Integer)
    begin
        CalcUnitCost(Rec);
    end;

    [EventSubscriber(ObjectType::Table, 5025886, 'OnAfterValidateEvent', 'HISPurchase By Vendor', false, false)]
    local procedure CalcUnitCostAfterValidatePurchaseByVendor(var Rec: Record "KVSPSA Job BudgetLine Template"; var xRec: Record "KVSPSA Job BudgetLine Template"; CurrFieldNo: Integer)
    begin
        CalcUnitCost(Rec);
    end;

    local procedure CalcUnitCost(var PSAJobBudgetLineTemplateVar: Record "KVSPSA Job BudgetLine Template")
    var
        TempJobBudgetLineLoc: Record "KVSPSA Job Budget Line" temporary;
        JobBudgetLineLoc: Record "KVSPSA Job Budget Line";
        ResourceLoc: Record Resource;
        JobLoc: Record Job;
    begin
        if not (PSAJobBudgetLineTemplateVar.Type in [PSAJobBudgetLineTemplateVar.Type::Item, PSAJobBudgetLineTemplateVar.Type::Resource]) then begin
            exit;
        end;

        // Find open job to insert dummy values to temp budget line
        JobLoc.SetRange(Complete, false);
        JobLoc.SetRange("KVSPSAClosing Invoice created", false);
        JobLoc.SetRange(Status, JobLoc.Status::Planning, JobLoc.Status::Open);
        JobLoc.SetFilter("KVSPSAActive Job Budget Name", '<>%1', '');
        if JobLoc.FindFirst then begin
            JobLoc.CalcFields("KVSPSAActive Job Budget Name", "KVSPSAActive Version No.");
            TempJobBudgetLineLoc.Init;
            TempJobBudgetLineLoc."Job No." := JobLoc."No.";
            TempJobBudgetLineLoc."Job Budget Name" := JobLoc."KVSPSAActive Job Budget Name";
            TempJobBudgetLineLoc."Version No." := JobLoc."KVSPSAActive Version No.";
            TempJobBudgetLineLoc."PSP Line No." := 1;//PSAJobBudgetEntryLoc."PSP Line No.";
            TempJobBudgetLineLoc."Line No." := 1;
            TempJobBudgetLineLoc."Starting Date" := Today;
            TempJobBudgetLineLoc."Work Type Code" := PSAJobBudgetLineTemplateVar."Work Type Code";
            TempJobBudgetLineLoc.Type := PSAJobBudgetLineTemplateVar.Type;
            TempJobBudgetLineLoc."Purchase By Vendor" := PSAJobBudgetLineTemplateVar."HISPurchase By Vendor";
            TempJobBudgetLineLoc.Validate("No.", PSAJobBudgetLineTemplateVar."No.");
            if (PSAJobBudgetLineTemplateVar."Unit of Measure Code" = '') and (PSAJobBudgetLineTemplateVar.Type = PSAJobBudgetLineTemplateVar.Type::Resource) then begin
                ResourceLoc.Get(PSAJobBudgetLineTemplateVar."No.");
                TempJobBudgetLineLoc.Validate("Unit of Measure Code", ResourceLoc."Base Unit of Measure");
            end else begin
                TempJobBudgetLineLoc.Validate("Unit of Measure Code", PSAJobBudgetLineTemplateVar."Unit of Measure Code");
            end;
            TempJobBudgetLineLoc.SetDontCalcQty; // to avoid problem in function CalcEstimation
            TempJobBudgetLineLoc.Quantity := PSAJobBudgetLineTemplateVar.Quantity;
            TempJobBudgetLineLoc.Insert(false);
            TempJobBudgetLineLoc.FindUnitCost(0);
            PSAJobBudgetLineTemplateVar."HISDirect Unit Cost (LCY)" := TempJobBudgetLineLoc."Direct Unit Cost (LCY)";
        end;
    end;

    procedure LookupVendor(var PSAJobBudgetLineTemplateVar: Record "KVSPSA Job BudgetLine Template"; var VendorVar: Record Vendor): Boolean
    var
        ItemVendLoc: Record "Item Vendor";
    begin
        if (PSAJobBudgetLineTemplateVar.Type = PSAJobBudgetLineTemplateVar.Type::Item) and
          ItemVendLoc.ReadPermission
        then begin
            ItemVendLoc.Init;
            ItemVendLoc.SetRange("Item No.", PSAJobBudgetLineTemplateVar."No.");
            ItemVendLoc.SetRange("Vendor No.", PSAJobBudgetLineTemplateVar."HISPurchase By Vendor");
            if not ItemVendLoc.FindLast then begin
                ItemVendLoc."Item No." := PSAJobBudgetLineTemplateVar."No.";
                ItemVendLoc."Vendor No." := PSAJobBudgetLineTemplateVar."HISPurchase By Vendor";
            end;
            ItemVendLoc.SetRange("Vendor No.");
            if PAGE.RunModal(0, ItemVendLoc) = ACTION::LookupOK then begin
                VendorVar.Get(ItemVendLoc."Vendor No.");
                exit(true);
            end;
            exit(false);
        end else begin
            VendorVar."No." := PSAJobBudgetLineTemplateVar."HISPurchase By Vendor";
            exit(PAGE.RunModal(0, VendorVar) = ACTION::LookupOK);
        end;
    end;
}

