tableextension 50009 HIStableextension50009 extends Item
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
            CalcFormula = Lookup("Bin Content"."Bin Code" WHERE("Item No." = FIELD("No."),
                                                                 "Bin Code" = FILTER(<> '*WAGEN')));
            Caption = 'Bin';
            Description = 'KVS001.stw';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50004; "HISNo. of Attributes"; Integer)
        {
            CalcFormula = Count("HISAssigned Attribute" WHERE("Table No." = CONST(27),
                                                            Reference = FIELD("No.")));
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
                rAssAttribute.SetRange("Table No.", DATABASE::Item);
                rAssAttribute.FilterGroup(0);
                rAssAttribute.SetRange(Reference, "No.");
                pAssAttributes.SetReference(DATABASE::Item, "No.", 0);
                pAssAttributes.SetTableView(rAssAttribute);
                pAssAttributes.RunModal;
                //HIS027.dako--
            end;
        }
        field(50005; "HISQty. to Complete PSA Budget"; Decimal)
        {
            CalcFormula = Sum("KVSPSA Job Budget Line"."Qty. to Complete" WHERE(Type = CONST(Item),
                                                                              "No." = FIELD("No."),
                                                                              Status = FILTER("In Progress" .. Waiting),
                                                                              "Shortcut Dimension 1 Code" = FIELD("Global Dimension 1 Filter"),
                                                                              "Shortcut Dimension 2 Code" = FIELD("Global Dimension 2 Filter"),
                                                                              "Variant Code" = FIELD("Variant Filter"),
                                                                              "Location Code" = FIELD("Location Filter"),
                                                                              "Starting Date" = FIELD("Date Filter")));
            Caption = 'Qty. to Complete PSA Budget';
            Description = 'HIS204.DAKO';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50010; "HISEPlan No."; Code[100])
        {
            Caption = 'EPlan No.';
            DataClassification = ToBeClassified;
            Description = 'HIS105.DAKO';
        }
        field(50011; "HISEPlan Manufacturer Item No."; Code[30])
        {
            Caption = 'EPlan Manufacturer Item No.';
            DataClassification = ToBeClassified;
            Description = 'HIS105.DAKO';
        }
        field(50020; "HISSales Price Export"; Decimal)
        {
            Caption = 'Sales Price Export';
            DataClassification = ToBeClassified;
            Description = 'HIS251.DAKO';
        }
        field(50025; "HISDisableJobBudPrice Finding"; Boolean)
        {
            Caption = 'Disable Job Bud. Price Finding';
            DataClassification = ToBeClassified;
            Description = 'HIS276.DAKO';
        }
        field(50030; "HISVendor Name"; Text[100])
        {
            CalcFormula = Lookup(Vendor.Name WHERE("No." = FIELD("Vendor No.")));
            Caption = 'Vendor Name';
            Description = 'HIS255.DAKO';
            FieldClass = FlowField;
        }
        field(50040; "HISLatest Direct Unit Cost"; Decimal)
        {
            Caption = 'Latest Direct Unit Cost';
            DataClassification = ToBeClassified;
            Description = 'HIS.DAKO';
        }
        field(50041; "HISLatest Unit Price"; Decimal)
        {
            Caption = 'Latest Unit Price';
            DataClassification = ToBeClassified;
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
        rItemCat: Record "Item Category";
        NewNo2: Code[20];
        irItem: Record Item;
        i: Integer;
        InvtSetup: Record "Inventory Setup";
    begin
        // HIS.DAKO++
        InvtSetup.Get;
        if not InvtSetup."HISCalculate No.2" then
            exit;
        if not pAll then
            irItem.SetRange("No.", "No.");
        irItem.SetRange(Blocked, false);
        if irItem.FindSet(true) then begin
            repeat
                if "Item Category Code" <> '' then begin
                    if rItemCat.Get("Item Category Code") then
                        if rItemCat."Parent Category" <> '' then begin
                            NewNo2 := CopyStr(rItemCat.Code, 2, 1) + CopyStr(rItemCat.Code, 1, 1) + irItem."No.";
                            if irItem."No. 2" <> NewNo2 then begin
                                irItem."No. 2" := NewNo2;
                                irItem.Modify;
                                i += 1;
                            end;
                        end;
                end;
            until irItem.Next = 0;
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
            if rItem.FindSet then
                i += rItem.Count;
            rItem.SetRange(Description);
        end;
        if Rec."Vendor Item No." <> '' then begin

            rItem.SetRange("Vendor Item No.", Rec."Vendor Item No.");
            if rItem.FindSet then
                i += rItem.Count;
            rItem.SetRange("Vendor Item No.");
        end;
        exit(i);
    end;

    procedure CalcJobBudgetOutstQty(): Decimal
    var
        PSAJobBudgetLineLoc: Record "KVSPSA Job Budget Line";
        OutstandingQtyLoc: Decimal;
    begin
        // ToDo : Calculate Qty. in active Budget Lines
        // START PSA024.stw
        // universal function to calculate the Qty. in active JobBudgetlines for the item
        // SetJobBudgetFilter(PSAJobBudgetLineLoc);
        // OutstandingQtyLoc := 0;
        // PSAJobBudgetLineLoc.SETAUTOCALCFIELDS("PSP Line Status");
        // PSAJobBudgetLineLoc.SETRANGE("PSP Line Status",PSAJobBudgetLineLoc."PSP Line Status"::Order);
        // IF PSAJobBudgetLineLoc.FINDSET(FALSE,FALSE) THEN BEGIN
        // REPEAT
        //     OutstandingQtyLoc := OutstandingQtyLoc + PSAJobBudgetLineLoc.CalcOutStandingQtyBase;
        // UNTIL PSAJobBudgetLineLoc.NEXT = 0;
        // END;
        // EXIT(OutstandingQtyLoc);
        // STOP PSA024.stw 
    end;


    var
        HIS_Text001: Label 'No Items updated.';
        HIS_Text002: Label '%1 Items updated.';
}

