tableextension 50009 HISItem extends Item
{
    // #1..125
    //
    // ---------------------------------------------------------------
    // HÖRMANN INFORMATIONSSYSTEME GmbH
    // ---------------------------------------------------------------
    // No. Update  Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 002 HIS105  2020-08-27  DAKO                 New Field "EPlan No."
    // 003 HIS134  2020-10-13  DAKO    KT1286       New FieldGroup Field "Vendor Item No."
    // 004 HIS204  2021-02-09  DAKO    200043574    New Field "Qty. to Complete on PSA Budget"
    // 006 HIS251  2021-05-04  DAKO    200049639    New Field "Sales Price Export"
    // 007 HIS255  2021-05-11  DAKO    200050007    New FlowField "Vendor Name"
    // 008 HIS276  2021-06-15  DAKO    HIS276       New Field "Disable Job Bud. Price Finding"
    // 009 HIS278  2021-06-15  DAKO    HIS278       New Field "No. of Attributes"
    // 010 HIS     2022-08-31  DAKO    HIS          New Function "UpdateNo2" Called OnValidate "Item Categroy Code"
    // 011 HIS     2023-01-31  DAKO    200089560    New Function "CalcDuplicates"
    // 012 HIS     2023-04-28  DAKO                 New Fields "Latest Direct Unit Cost", "Latest Unit Price"
    //
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-11-04  stw     51           New Field 50610 Effort Type, Code 20
    //                         1058         New field 50000 "Bin" (Code20)
    fields
    {
        //Unsupported feature: Code Modification on ""Item Category Code"(Field 5702).OnValidate".

        //trigger OnValidate()
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        if not IsTemporary then
          ItemAttributeManagement.InheritAttributesFromItemCategory(Rec,"Item Category Code",xRec."Item Category Code");
        UpdateItemCategoryId;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..3
        // HIS.DAKO++
        UpdateNo2(false);
        // HIS.DAKO--
        */
        //end;
        field(50000; HISBin; Code[20])
        {
            CalcFormula = lookup("Bin Content"."Bin Code" where("Item No." = field("No."),
                                                                 "Bin Code" = filter(<> '*WAGEN')));
            Caption = 'Bin';
            Description = 'KVS001.stw';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50004; "HISNo. of Attributes"; Integer)
        {
            CalcFormula = count("HISAssigned Attribute" where("Table No." = const(27),
                                                            Reference = field("No.")));
            Caption = 'No. of Attributes';
            Editable = false;
            FieldClass = FlowField;

            trigger OnLookup()
            var
                rAssAttribute: Record "HISAssigned Attribute";
                pAssAttributes: Page "HISAssigned Attributes";
            begin
                //HIS027.dako++
                rAssAttribute.FilterGroup(2);
                rAssAttribute.SetRange("Table No.", Database::Item);
                rAssAttribute.FilterGroup(0);
                rAssAttribute.SetRange(Reference, "No.");
                pAssAttributes.SetReference(Database::Item, "No.", 0);
                pAssAttributes.SetTableView(rAssAttribute);
                pAssAttributes.RunModal();
                //HIS027.dako--
            end;
        }
        field(50005; "HISQty. to Complete PSA Budget"; Decimal)
        {
            CalcFormula = sum("KVSPSA Job Budget Line"."Qty. to Complete" where(Type = const(Item),
                                                                              "No." = field("No."),
                                                                              Status = filter("In Progress" .. Waiting),
                                                                              "Shortcut Dimension 1 Code" = field("Global Dimension 1 Filter"),
                                                                              "Shortcut Dimension 2 Code" = field("Global Dimension 2 Filter"),
                                                                              "Variant Code" = field("Variant Filter"),
                                                                              "Location Code" = field("Location Filter"),
                                                                              "Starting Date" = field("Date Filter")));
            Caption = 'Qty. to Complete PSA Budget';
            Description = 'HIS204.DAKO';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50010; "HISEPlan No."; Code[100])
        {
            Caption = 'EPlan No.';
            DataClassification = CustomerContent;
            Description = 'HIS105.DAKO';
        }
        field(50011; "HISEPlan Manufacturer Item No."; Code[30])
        {
            Caption = 'EPlan Manufacturer Item No.';
            DataClassification = CustomerContent;
            Description = 'HIS105.DAKO';
        }
        field(50020; "HISSales Price Export"; Decimal)
        {
            Caption = 'Sales Price Export';
            DataClassification = CustomerContent;
            Description = 'HIS251.DAKO';
        }
        field(50025; "HISDisableJobBudPrice Finding"; Boolean)
        {
            Caption = 'Disable Job Bud. Price Finding';
            DataClassification = CustomerContent;
            Description = 'HIS276.DAKO';
        }
        field(50030; "HISVendor Name"; Text[100])
        {
            CalcFormula = lookup(Vendor.Name where("No." = field("Vendor No.")));
            Caption = 'Vendor Name';
            Description = 'HIS255.DAKO';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50040; "HISLatest Direct Unit Cost"; Decimal)
        {
            Caption = 'Latest Direct Unit Cost';
            DataClassification = CustomerContent;
            Description = 'HIS.DAKO';
        }
        field(50041; "HISLatest Unit Price"; Decimal)
        {
            Caption = 'Latest Unit Price';
            DataClassification = CustomerContent;
            Description = 'HIS.DAKO';
        }
        field(50610; "HISEffort Type Code"; Code[20])
        {
            Caption = 'Effort Type Code';
            DataClassification = CustomerContent;
            Description = 'KVS001.stw';
            TableRelation = "HISEffort Type";
        }
    }

    procedure UpdateNo2(pAll: Boolean)
    var
        InvtSetup: Record "Inventory Setup";
        irItem: Record Item;
        rItemCat: Record "Item Category";
        NewNo2: Code[20];
        i: Integer;
    begin
        // HIS.DAKO++
        InvtSetup.Get();
        if not InvtSetup."HISCalculate No.2" then
            exit;
        if not pAll then
            irItem.SetRange("No.", "No.");
        irItem.SetRange(Blocked, false);
        if irItem.FindSet(true) then begin
            repeat
                if "Item Category Code" <> '' then
                    if rItemCat.Get("Item Category Code") then
                        if rItemCat."Parent Category" <> '' then begin
                            NewNo2 := CopyStr(rItemCat.Code, 2, 1) + CopyStr(rItemCat.Code, 1, 1) + irItem."No.";
                            if irItem."No. 2" <> NewNo2 then begin
                                irItem."No. 2" := NewNo2;
                                irItem.Modify();
                                i += 1;
                            end;
                        end;
            until irItem.Next() = 0;
            Message(HIS_Text002, i);
        end else
            Message(HIS_Text001);
        // HIS.DAKO--
    end;

    procedure CalcDuplicates(): Integer
    var
        rItem: Record Item;
        i: Integer;
    begin
        i := 0;
        rItem.SetFilter("No.", '<>%1', Rec."No.");
        if Rec.Description <> '' then begin
            rItem.SetRange(Description, Rec.Description);
            if rItem.FindSet() then
                i += rItem.Count;
            rItem.SetRange(Description);
        end;
        if Rec."Vendor Item No." <> '' then begin

            rItem.SetRange("Vendor Item No.", Rec."Vendor Item No.");
            if rItem.FindSet() then
                i += rItem.Count;
            rItem.SetRange("Vendor Item No.");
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


    var
        HIS_Text001: Label 'No Items updated.';
        HIS_Text002: Label '%1 Items updated.';
}
