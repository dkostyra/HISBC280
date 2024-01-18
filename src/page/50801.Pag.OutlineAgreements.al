page 50801 "HISOutline Agreements"
{
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 000 2021-11-29  stw     39           created

    Caption = 'Outline Agreements';
    CardPageID = "Outline Agreement Card";
    Editable = false;
    PageType = List;
    SourceTable = "Outline Agreement";

    layout
    {
        area(content)
        {
            repeater(Control50001)
            {
                ShowCaption = false;
                field("No."; "No.")
                {
                }
                field("AZ No."; "AZ No.")
                {
                }
                field("BM No."; "BM No.")
                {
                }
                field("Agreement Partner Type"; "Agreement Partner Type")
                {
                }
                field("Customer No."; "Customer No.")
                {
                }
                field("Customer Name"; "Customer Name")
                {
                    Visible = false;
                }
                field("Budget Volume"; "Budget Volume")
                {
                }
                field("Max. Bonus %"; "Max. Bonus %")
                {
                }
                field("Total Stock (LCY)"; "Total Stock (LCY)")
                {
                }
                field("Accruals (LCY)"; "Accruals (LCY)")
                {
                }
                field("Invoiced (LCY)"; "Invoiced (LCY)")
                {
                }
                field("Ending Date"; "Ending Date")
                {
                }
            }
        }
        area(factboxes)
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

    actions
    {
    }

    trigger OnOpenPage()
    begin
        SetWorkPackageFilter;
    end;
}

