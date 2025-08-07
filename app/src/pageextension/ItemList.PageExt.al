pageextension 50015 "HISItem List" extends "Item List"
{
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
            field(HISCalcJobBudgetOutstQty; Rec.KVSPSACalcJobBudgetOutstandingQuantity())
            {
                ApplicationArea = All;
                Caption = 'Qty. in Job Budget';
                DecimalPlaces = 0 : 5;
                Editable = false;

                trigger OnDrillDown()
                var
                    PSAJobBudgetLineLoc: Record "KVSPSA Job Budget Line";
                begin
                    Rec.KVSPSASetJobBudgetFilter(PSAJobBudgetLineLoc);
                    Page.RunModal(0, PSAJobBudgetLineLoc);
                end;
            }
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
        addafter("Item Category Code")
        {
            field("HISParent Category"; Rec."HISParent Category")
            {
                ApplicationArea = All;
            }
        }
        addfirst(factboxes)
        {
            part("Item Picture FactBox"; "Item Picture")
            {
                ApplicationArea = All;
                Caption = 'Item Picture FactBox';
                SubPageLink = "No." = field("No.");
            }
        }
    }
    actions
    {
        addafter(ApplyTemplate)
        {
            action(HISEPlanImportWorksheet)
            {
                ApplicationArea = All;
                Caption = 'EPlan Import Worksheet';
                Image = Import;
                RunObject = page "HISEPlan Item Im-/Export";
            }
        }
        modify(PrintLabel)
        {
            Visible = false;
        }
        addlast(reporting)
        {
            action(HISItemLabel)
            {
                ApplicationArea = All;
                Caption = 'Item Label';
                Image = PrintCheck;

                trigger OnAction()
                var
                    Item: Record Item;
                begin
                    Item := Rec;
                    Item.SetRecFilter();
                    Report.RunModal(Report::"HISItem Label", true, false, Item);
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
