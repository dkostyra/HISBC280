tableextension 50009 HISItem extends Item
{
    fields
    {
        modify("Item Category Code")
        {
            trigger OnAfterValidate()
            begin
                UpdateNo2(false);
            end;
        }
        field(50000; HISBin; Code[20])
        {
            CalcFormula = lookup("Bin Content"."Bin Code" where("Item No." = field("No."),
                                                                 "Bin Code" = filter(<> '*WAGEN')));
            Caption = 'Bin';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50004; "HISNo. of Attributes"; Integer)
        {
            CalcFormula = count("HISAssigned Attribute" where("Table No." = const(database::Item),
                                                            Reference = field("No.")));
            Caption = 'No. of Attributes';
            Editable = false;
            FieldClass = FlowField;

            trigger OnLookup()
            var
                HISAttributeMgt: Codeunit HISAttributeMgt;
            begin
                HISAttributeMgt.LookupFrom(Rec);
            end;
        }
        field(50005; "HISQty. to Complete PSA Budget"; Decimal)
        {
            CalcFormula = sum("KVSPSA Job Budget Line"."Qty. to Complete" where(
                Type = const(Item),
                "No." = field("No."),
                Status = filter("In Progress" .. Waiting),
                "Shortcut Dimension 1 Code" = field("Global Dimension 1 Filter"),
                "Shortcut Dimension 2 Code" = field("Global Dimension 2 Filter"),
                "Variant Code" = field("Variant Filter"),
                "Location Code" = field("Location Filter"),
                "Starting Date" = field("Date Filter")));
            Caption = 'Qty. to Complete PSA Budget';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50010; "HISEPlan No."; Code[100])
        {
            Caption = 'EPlan No.';
            DataClassification = CustomerContent;
        }
        field(50011; "HISEPlan Manufacturer Item No."; Code[30])
        {
            Caption = 'EPlan Manufacturer Item No.';
            DataClassification = CustomerContent;
        }
        field(50020; "HISSales Price Export"; Decimal)
        {
            Caption = 'Sales Price Export';
            DataClassification = CustomerContent;
        }
        field(50025; "HISDisableJobBudPrice Finding"; Boolean)
        {
            Caption = 'Disable Job Bud. Price Finding';
            DataClassification = CustomerContent;
        }
        field(50030; "HISVendor Name"; Text[100])
        {
            CalcFormula = lookup(Vendor.Name where("No." = field("Vendor No.")));
            Caption = 'Vendor Name';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50040; "HISLatest Direct Unit Cost"; Decimal)
        {
            Caption = 'Latest Direct Unit Cost';
            DataClassification = CustomerContent;
        }
        field(50041; "HISLatest Unit Price"; Decimal)
        {
            Caption = 'Latest Unit Price';
            DataClassification = CustomerContent;
        }
        field(50610; "HISEffort Type Code"; Code[20])
        {
            Caption = 'Effort Type Code';
            DataClassification = CustomerContent;
            TableRelation = "HISEffort Type";
        }
    }

    internal procedure UpdateNo2(UpdateAllItems: Boolean)
    var
        InventorySetup: Record "Inventory Setup";
        Item: Record Item;
        ItemCategory: Record "Item Category";
        NewNo2: Code[20];
        i: Integer;
        NoItemsFoundMsg: Label 'No Items updated.';
        NumberOfUpdatedItemsMsg: Label '%1 Items updated.';
    begin
        InventorySetup.Get();
        if not InventorySetup."HISCalculate No.2" then
            exit;
        if not UpdateAllItems then
            Item.SetRange("No.", Rec."No.");
        Item.SetRange(Blocked, false);
        if not Item.FindSet(true) then begin
            Message(NoItemsFoundMsg);
            exit;
        end;

        repeat
            if Item."Item Category Code" <> '' then
                if ItemCategory.Get(Item."Item Category Code") then
                    if ItemCategory."Parent Category" <> '' then begin
                        NewNo2 := CopyStr(ItemCategory.Code, 2, 1) + CopyStr(ItemCategory.Code, 1, 1) + Item."No.";
                        if Item."No. 2" <> NewNo2 then begin
                            Item."No. 2" := NewNo2;
                            Item.Modify();
                            i += 1;
                        end;
                    end;
        until Item.Next() = 0;
        Message(NumberOfUpdatedItemsMsg, i);
    end;

    procedure CalcDuplicates(): Integer
    var
        Item: Record Item;
        i: Integer;
    begin
        i := 0;
        Item.SetFilter("No.", '<>%1', Rec."No.");
        if Rec.Description <> '' then begin
            Item.SetRange(Description, Rec.Description);
            i += Item.Count;
            Item.SetRange(Description);
        end;

        Item.Reset();
        Item.SetFilter("No.", '<>%1', Rec."No.");
        if Rec."Vendor Item No." <> '' then begin
            Item.SetRange("Vendor Item No.", Rec."Vendor Item No.");
            i += Item.Count;
            Item.SetRange("Vendor Item No.");
        end;
        exit(i);
    end;

    /// <summary>
    /// KVSPSACalcJobBudgetOutstandingQuantity calculates the outstanding Qty. of this item in all open job budget lines.
    /// </summary>
    /// <returns></returns>
    [Obsolete('Ab PSA 23.5 KVSPSACalcJobBudgetOutstandingQuantity umhängen', '23.1')]
    procedure HISCalcJobBudgetOutstandingQuantity(): Decimal
    var
        JobBudgetLine: Record "KVSPSA Job Budget Line";
        OutstandingQty: Decimal;
    begin
#pragma warning disable AL0432
        HISSetJobBudgetFilter(JobBudgetLine);
#pragma warning restore AL0432
        OutstandingQty := 0;
        JobBudgetLine.SetAutoCalcFields(PSPLineStatus);
        JobBudgetLine.SetRange(PSPLineStatus, Enum::"Job Status"::Open);
        if JobBudgetLine.FindSet() then
            repeat
                OutstandingQty := OutstandingQty + JobBudgetLine.GetOutStandingQtyBase();
            until JobBudgetLine.Next() = 0;

        exit(OutstandingQty);
    end;

    [Obsolete('In PSA 23.5 obsolete', '23.1')]
    local procedure HISSetJobBudgetFilter(var JobBudgetLine: Record "KVSPSA Job Budget Line")
    begin
        JobBudgetLine.Reset();
        JobBudgetLine.SetRange(Type, Enum::KVSPSAJobBudgetLineType::Item);
        JobBudgetLine.SetRange("No.", "No.");
        JobBudgetLine.SetRange(Active, true);
        JobBudgetLine.SetRange(Requisition, true);

        CopyFilter("Date Filter", JobBudgetLine."Starting Date");
        CopyFilter("Location Filter", JobBudgetLine."Location Code");
        CopyFilter("Variant Filter", JobBudgetLine."Variant Code");
    end;

    internal procedure ShowDuplicates()
    var
        Item: Record Item;
        ItemList: Page "Item List";
    begin
        Item.SetFilter("No.", '<>%1', Rec."No.");
        if Rec.Description <> '' then begin
            Item.SetRange(Description, Rec.Description);
            if Item.FindSet() then
                repeat
                    Item.Mark(true);
                until Item.Next() = 0;
            Item.SetRange(Description);
        end;
        if Rec."Vendor Item No." <> '' then begin
            Item.SetRange("Vendor Item No.", Rec."Vendor Item No.");
            if Item.FindSet() then
                repeat
                    Item.Mark(true);
                until Item.Next() = 0;
            Item.SetRange("Vendor Item No.");
        end;
        Item.MarkedOnly(true);
        if Item.FindSet() then begin
            ItemList.SetRecord(Item);
            ItemList.SetTableView(Item);
            ItemList.RunModal();
        end;
    end;
}
