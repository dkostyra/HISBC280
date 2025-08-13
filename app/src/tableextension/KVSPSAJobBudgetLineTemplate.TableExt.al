tableextension 50138 HISKVSPSAJobBudgetLineTemplate extends "KVSPSA Job BudgetLine Template"
{
    fields
    {
        modify("No.")
        {
            trigger OnAfterValidate()
            begin
                CalcUnitCost();

                FillEffortType();
            end;
        }
        modify(Quantity)
        {
            trigger OnBeforeValidate()
            begin
                OldInvoicingQuantity := Rec."Invoicing Quantity";
            end;

            trigger OnAfterValidate()
            begin
                Rec.Validate("Invoicing Quantity", OldInvoicingQuantity);
                if Rec.Type = Enum::KVSPSAJobBudgetLineType::Item then
                    CalcUnitCost();
            end;
        }
        modify("Work Type Code")
        {
            trigger OnAfterValidate()
            begin
                CalcUnitCost();
            end;
        }
        field(50000; "HISPurchase By Vendor"; Code[20])
        {
            Caption = 'Purchase By Vendor';
            DataClassification = CustomerContent;
            TableRelation = Vendor;

            trigger OnValidate()
            begin
                CalcUnitCost();
            end;

            trigger OnLookup()
            var
                Vendor: Record Vendor;
            begin
                if LookupVendor(Vendor) then
                    Validate("HISPurchase By Vendor", Vendor."No.");
            end;
        }
        field(50001; "HISDirect Unit Cost (LCY)"; Decimal)
        {
            AutoFormatType = 2;
            Caption = 'Direct Unit Cost (LCY)';
            DataClassification = CustomerContent;
        }
        field(50050; "HISBudget Calculation"; Boolean)
        {
            Caption = 'Budget Calculation';
            DataClassification = CustomerContent;
            Description = 'HIS301.DAKO';
        }
        field(50610; HISEffortTypeCode; Code[20])
        {
            Caption = 'Effort Type Code';
            DataClassification = CustomerContent;
            TableRelation = HISEffortType;
        }
    }
    var
        OldInvoicingQuantity: Decimal;

    local procedure CalcUnitCost()
    var
        JobLoc: Record Job;
        TempJobBudgetLineLoc: Record "KVSPSA Job Budget Line" temporary;
        ResourceLoc: Record Resource;
    begin
        if not (Rec.Type in [Enum::KVSPSAJobBudgetLineType::Item, Enum::KVSPSAJobBudgetLineType::Resource]) then
            exit;

        // Find open job to insert dummy values to temp budget line
        JobLoc.SetRange(Complete, false);
        JobLoc.SetRange("KVSPSAClosing Invoice created", false);
        JobLoc.SetRange(Status, Enum::"Job Status"::Planning, Enum::"Job Status"::Open);
        JobLoc.SetFilter("KVSPSAActive Job Budget Name", '<>%1', '');
        if JobLoc.FindFirst() then begin
            JobLoc.CalcFields("KVSPSAActive Job Budget Name", "KVSPSAActive Version No.");
            TempJobBudgetLineLoc.Init();
            TempJobBudgetLineLoc."Job No." := JobLoc."No.";
            TempJobBudgetLineLoc."Job Budget Name" := JobLoc."KVSPSAActive Job Budget Name";
            TempJobBudgetLineLoc."Version No." := JobLoc."KVSPSAActive Version No.";
            TempJobBudgetLineLoc."PSP Line No." := 1;//PSAJobBudgetEntryLoc."PSP Line No.";
            TempJobBudgetLineLoc."Line No." := 1;
            TempJobBudgetLineLoc."Starting Date" := Today;
            TempJobBudgetLineLoc."Work Type Code" := Rec."Work Type Code";
            TempJobBudgetLineLoc.Type := Rec.Type;
            TempJobBudgetLineLoc."Purchase By Vendor" := Rec."HISPurchase By Vendor";
            TempJobBudgetLineLoc.Validate("No.", Rec."No.");
            if (Rec."Unit of Measure Code" = '') and (Rec.Type = Enum::KVSPSAJobBudgetLineType::Resource) then begin
                ResourceLoc.Get(Rec."No.");
                TempJobBudgetLineLoc.Validate("Unit of Measure Code", ResourceLoc."Base Unit of Measure");
            end else
                TempJobBudgetLineLoc.Validate("Unit of Measure Code", Rec."Unit of Measure Code");
            TempJobBudgetLineLoc.SetDontCalcQty(); // to avoid problem in function CalcEstimation
            TempJobBudgetLineLoc.Quantity := Rec.Quantity;
            TempJobBudgetLineLoc.Insert(false);
            TempJobBudgetLineLoc.FindUnitCost(0);
            Rec."HISDirect Unit Cost (LCY)" := TempJobBudgetLineLoc."Direct Unit Cost (LCY)";
        end;
    end;

    local procedure FillEffortType()
    var
        GLAccountLoc: Record "G/L Account";
        ItemLoc: Record Item;
        ResourceLoc: Record Resource;
        ResourceGroupLoc: Record "Resource Group";
    begin
        if Rec."No." = '' then
            exit;

        case Rec.Type of
            Enum::KVSPSAJobBudgetLineType::"G/L Account":
                begin
                    GLAccountLoc.Get(Rec."No.");
                    Rec.HISEffortTypeCode := GLAccountLoc.HISEffortTypeCode;
                end;
            Enum::KVSPSAJobBudgetLineType::"Group (Resource)":
                begin
                    ResourceGroupLoc.Get(Rec."No.");
                    Rec.HISEffortTypeCode := ResourceGroupLoc.HISEffortTypeCode;
                end;
            Enum::KVSPSAJobBudgetLineType::Item:
                begin
                    ItemLoc.Get(Rec."No.");
                    Rec.HISEffortTypeCode := ItemLoc.HISEffortTypeCode;
                end;
            Enum::KVSPSAJobBudgetLineType::Resource:
                begin
                    ResourceLoc.Get(Rec."No.");
                    Rec.HISEffortTypeCode := ResourceLoc.HISEffortTypeCode;
                end;
            else
                Rec.FieldError(Rec.Type);
        end;
    end;

    local procedure LookupVendor(var VendorVar: Record Vendor): Boolean
    var
        ItemVendor: Record "Item Vendor";
    begin
        if (Rec.Type <> Enum::KVSPSAJobBudgetLineType::Item) or
          not ItemVendor.ReadPermission
        then begin
            VendorVar."No." := Rec."HISPurchase By Vendor";
            exit(Page.RunModal(0, VendorVar) = Action::LookupOK);
        end;

        ItemVendor.Init();
        ItemVendor.SetRange("Item No.", Rec."No.");
        ItemVendor.SetRange("Vendor No.", Rec."HISPurchase By Vendor");
        if not ItemVendor.FindLast() then begin
            ItemVendor."Item No." := Rec."No.";
            ItemVendor."Vendor No." := Rec."HISPurchase By Vendor";
        end;
        ItemVendor.SetRange("Vendor No.");
        if Page.RunModal(0, ItemVendor) = Action::LookupOK then begin
            VendorVar.Get(ItemVendor."Vendor No.");
            exit(true);
        end;
        exit(false);
    end;
}