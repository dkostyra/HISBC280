#pragma implicitwith disable
page 50801 "HISOutline Agreements"
{
    ApplicationArea = All;
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 000 2021-11-29  stw     39           created

    Caption = 'Outline Agreements';
    CardPageId = "HISOutline Agreement Card";
    Editable = false;
    PageType = List;
    SourceTable = "HISOutline Agreement";

    layout
    {
        area(Content)
        {
            repeater(Control50001)
            {
                ShowCaption = false;
                field("No."; Rec."No.") { }
                field("AZ No."; Rec."AZ No.") { }
                field("BM No."; Rec."BM No.") { }
                field("Agreement Partner Type"; Rec."Agreement Partner Type") { }
                field("Customer No."; Rec."Customer No.") { }
                field("Customer Name"; Rec."Customer Name")
                {
                    Visible = false;
                }
                field("Budget Volume"; Rec."Budget Volume") { }
                field("Max. Bonus %"; Rec."Max. Bonus %") { }
                field("Total Stock (LCY)"; Rec."Total Stock (LCY)") { }
                field("Accruals (LCY)"; Rec."Accruals (LCY)") { }
                field("Invoiced (LCY)"; Rec."Invoiced (LCY)") { }
                field("Ending Date"; Rec."Ending Date") { }
            }
        }
        area(FactBoxes)
        {
            systempart(Control50008; Links)
            {
                Visible = false;
            }
            systempart(Control50002; Notes)
            {
            }
        }
    }

    trigger OnOpenPage()
    begin
        Rec.SetWorkPackageFilter();
    end;
}

#pragma implicitwith restore
