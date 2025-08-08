pageextension 50014 "HISItem Card" extends "Item Card"
{
    layout
    {
        addafter("No.")
        {
            field("HISNo. 2"; Rec."No. 2")
            {
                ApplicationArea = All;
            }
            field("HISAlternative Item No."; Rec."Alternative Item No.")
            {
                ApplicationArea = All;
                Visible = false;
            }
        }
        modify("Description 2")
        {
            Importance = Standard;
        }
        addafter("Common Item No.")
        {
            field("HISNo. of Attributes"; Rec."HISNo. of Attributes")
            {
                ApplicationArea = All;
            }
        }
        addafter("Shelf No.")
        {
            field(HISBin; Rec.HISBin)
            {
                ApplicationArea = All;
            }
        }
        addafter("Qty. on Asm. Component")
        {
            field(HISCalcJobBudgetOutstQty; Rec.KVSPSACalcJobBudgetOutstandingQuantity())
            {
                ApplicationArea = All;
                Caption = 'Qty. in Job Budget';
                DecimalPlaces = 0 : 5;
                Editable = false;

                trigger OnDrillDown()
                var
                    PSAJobBudgetLine: Record "KVSPSA Job Budget Line";
                begin
                    SetJobBudgetFilter(PSAJobBudgetLine);
                    Page.RunModal(0, PSAJobBudgetLine);
                end;
            }
            field("HISQty. to Complete PSA Budget"; Rec."HISQty. to Complete PSA Budget")
            {
                ApplicationArea = All;
            }
        }
        addafter("Unit Price")
        {
            field("HISSales Price Export"; Rec."HISSales Price Export")
            {
                ApplicationArea = All;
            }
        }
        addlast("Prices & Sales")
        {
            field("HISDisable Job Bud. Price Finding"; Rec."HISDisableJobBudPrice Finding")
            {
                ApplicationArea = All;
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
        addafter("Vendor Item No.")
        {
            field("HISVendor Name"; Rec."HISVendor Name")
            {
                ApplicationArea = All;
                DrillDown = false;
            }
        }
        modify("Manufacturer Code")
        {
            Visible = true;
        }

        addlast(ItemTracking)
        {

            field("HISEPlan No."; Rec."HISEPlan No.")
            {
                ApplicationArea = All;
            }
            field("HISEPlan Manufacturer Item No."; Rec."HISEPlan Manufacturer Item No.")
            {
                ApplicationArea = All;
            }
            field(HISNoOfDuplicates; Rec.CalcDuplicates())
            {
                ApplicationArea = All;
                Caption = 'No. of Duplicates';

                trigger OnLookup(var Text: Text): Boolean
                begin
                    Rec.ShowDuplicates();
                end;
            }
        }
        addafter(KVSPSAQtyJobBudget)
        {
            group("HISJob Reporting")
            {
                Caption = 'Job Reporting';
                field("HISEffort Type Code"; Rec."HISEffort Type Code")
                {
                    ApplicationArea = All;
                }
            }
        }
        addafter("Item Category Code")
        {
            field("HISParent Category"; Rec."HISParent Category")
            {
                ApplicationArea = All;
            }
        }
    }
    actions
    {
        modify(KVSKBAFinishItemMaintenance)
        {
            trigger OnBeforeAction()
            var
                DuplicateQst: Label 'Item with Description %1 or Vendor Item No. %2 already exists. Do you want to continue?';
                ReleaseCancelledErr: Label 'Release has been cancelled.';
            begin
                if Rec.CalcDuplicates() <> 0 then begin
                    CurrPage.SaveRecord();
                    Commit();
                    if not Confirm(DuplicateQst, false, Rec.Description, Rec."Vendor Item No.") then
                        Error(ReleaseCancelledErr);
                end;
            end;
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
        addlast(processing)
        {
            group(HISUpdateNo2)
            {
                Caption = 'Update No. 2';
                action(HISCurrentItem)
                {
                    ApplicationArea = All;
                    Caption = 'Current Item';
                    Image = Item;

                    trigger OnAction()
                    begin
                        Rec.UpdateNo2(false);
                    end;
                }
                action(HISAllItems)
                {
                    ApplicationArea = All;
                    Caption = 'All Items';
                    Image = ItemLines;

                    trigger OnAction()
                    begin
                        Rec.UpdateNo2(true);
                    end;
                }
            }
        }
    }
    procedure SetJobBudgetFilter(var PSAJobBudgetLine: Record "KVSPSA Job Budget Line")
    begin
        // Start psa11.ms
        // universal function to filter the active JobBudgetlines for the item
        PSAJobBudgetLine.Reset();
        PSAJobBudgetLine.SetCurrentKey(Type, "No.", Active, Requisition, "Starting Date");
        PSAJobBudgetLine.SetRange(Type, PSAJobBudgetLine.Type::Item);
        PSAJobBudgetLine.SetRange("No.", Rec."No.");
        PSAJobBudgetLine.SetRange(Active, true);
        PSAJobBudgetLine.SetRange(Requisition, true);
        Rec.CopyFilter("Date Filter", PSAJobBudgetLine."Starting Date");
        Rec.CopyFilter("Location Filter", PSAJobBudgetLine."Location Code");
        Rec.CopyFilter("Variant Filter", PSAJobBudgetLine."Variant Code");
        // Stop psa11.ms
    end;
}
