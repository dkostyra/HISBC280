pageextension 50015 "HISItem List" extends "Item List"
{
    // #1..57
    //
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-12-08  stw     51           New Field Effort Type
    //                         1032         Insert field "Description 2"
    //                         1043         Insert field Vendor Name
    //
    // ---------------------------------------------------------------
    // KUMAVISION
    // ECMModule
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-12-13  stw     1594         Implemented ECM Back Again
    //
    // ---------------------------------------------------------------
    // HÖRMANN INFORMATIONSSYSTEME GmbH
    // ---------------------------------------------------------------
    // No. Update  Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 HIS107  2020-08-11  DAKO    100057069    New FactBox Part Item Image
    // 002 HIS204  2021-02-09  DAKO    200043574    New Fields "Qty. on Job Budget", "Qty. to Complete PSA Budget"
    // 003 HIS     2023-01-31  DAKO    200089560    New Field "No. of Duplicates"
    // 004 HIS     2023-04-28  DAKO                 New Fields "Latest Direct Unit Cost", "Latest Unit Price"
    layout
    {
        addafter("No.")
        {
            field("HISNo. 2"; Rec."No. 2")
            {
                ApplicationArea = All;

            }
        }
        addafter(Description)
        {
            field("HISDescription 2"; Rec."Description 2")
            {
                ApplicationArea = All;

            }
        }
        addafter("Vendor Item No.")
        {
            field("HISVendor Name"; Rec."HISVendor Name")
            {
                ApplicationArea = All;

            }
            // ToDo : Calculate Qty. in Active Budget Lines
            // field(HISCalcJobBudgetOutstQty; CalcJobBudgetOutstQty)
            // {
            //     Caption = 'Qty. in Job Budget';
            //     DecimalPlaces = 0 : 5;

            //     Editable = false;

            //     trigger OnDrillDown()
            //     var
            //         PSAJobBudgetLineLoc: Record "KVSPSA Job Budget Line";
            //     begin
            //         // START KVS001.stw
            //         SetJobBudgetFilter(PSAJobBudgetLineLoc);
            //         PAGE.RunModal(0, PSAJobBudgetLineLoc);
            //         // STOP KVS001.stw
            //     end;
            // }
            field("HISQty. to Complete PSA Budget"; Rec."HISQty. to Complete PSA Budget")
            {
                ApplicationArea = All;

            }
        }
        addafter("Item Tracking Code")
        {
            field(HISNoOfDuplicates; NoOfDuplicates)
            {
                ApplicationArea = All;
                Caption = 'No. of Duplicates';

                trigger OnLookup(var Text: Text): Boolean
                var
                    rItem: Record Item;
                    ItemList: Page "Item List";
                begin
                    rItem.SetFilter("No.", '<>%1', Rec."No.");
                    if Rec.Description <> '' then begin
                        rItem.SetRange(Description, Rec.Description);
                        if rItem.FindSet() then
                            repeat
                                rItem.Mark(true);
                            until rItem.Next() = 0;
                        rItem.SetRange(Description);
                    end;
                    if Rec."Vendor Item No." <> '' then begin
                        rItem.SetRange("Vendor Item No.", Rec."Vendor Item No.");
                        if rItem.FindSet() then
                            repeat
                                rItem.Mark(true);
                            until rItem.Next() = 0;
                        rItem.SetRange("Vendor Item No.");
                    end;
                    rItem.MarkedOnly(true);
                    if rItem.FindSet() then begin
                        ItemList.SetRecord(rItem);
                        ItemList.SetTableView(rItem);
                        ItemList.RunModal();
                    end;
                end;
            }
        }
        addafter("Default Deferral Template Code")
        {
            field("HISEffort Type Code"; Rec."HISEffort Type Code")
            {
                ApplicationArea = All;

                Visible = false;
            }
            field("HISLatest Direct Unit Cost"; Rec."HISLatest Direct Unit Cost")
            {
                ApplicationArea = All;
            }
            field("HISLatest Unit Price"; Rec."HISLatest Unit Price")
            {
                ApplicationArea = All;
            }
        }
        // addfirst(FactBoxes)
        // {
        //     part("Item Picture FactBox"; "HISItem Picture FactBox")
        //     {
        //         Caption = 'Item Picture FactBox';

        //         SubPageLink = "No." = FIELD("No.");
        //     }
        // }
    }
    actions
    {
        addafter(ApplyTemplate)
        {
            action("HISEPlan Import Worksheet")
            {
                ApplicationArea = All;
                Caption = 'EPlan Import Worksheet';

                Image = Import;
                RunObject = page "HISEPlan Item Im-/Export";
            }
        }
        addafter("Stockkeepin&g Units")
        {
            action("HISBarcode Print")
            {
                ApplicationArea = All;
                Caption = 'Barcode Print...';

                trigger OnAction()
                var
                    rItem: Record Item;
                    pPrint: Page "HISItem Barcode Print";
                begin
                    CurrPage.SetSelectionFilter(rItem);
                    pPrint.SetItems(rItem);
                    pPrint.RunModal();
                end;
            }
        }
    }

    trigger OnAfterGetRecord()
    begin
        NoOfDuplicates := Rec.CalcDuplicates();
    end;

    var
        NoOfDuplicates: Integer;
}

