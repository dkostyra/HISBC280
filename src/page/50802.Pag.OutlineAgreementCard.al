page 50802 "HISOutline Agreement Card"
{
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 000 2021-11-29  stw     39           created

    Caption = 'Outline Agreement Card';
    SourceTable = "Outline Agreement";

    layout
    {
        area(content)
        {
            group(General)
            {
                Caption = 'General';
                field("No."; "No.")
                {

                    trigger OnAssistEdit()
                    begin
                        if AssistEdit(xRec) then begin
                            CurrPage.Update;
                        end;
                    end;
                }
                field("Agreement Partner Type"; "Agreement Partner Type")
                {
                }
                field("Customer No."; "Customer No.")
                {
                }
                field("Customer Name"; "Customer Name")
                {
                    Caption = 'Partner Name';
                    Importance = Additional;
                }
            }
            group("External Document Nos.")
            {
                Caption = 'External Document Nos.';
                field("AZ No."; "AZ No.")
                {
                }
                field("BM No."; "BM No.")
                {
                }
            }
            group("Contract Details")
            {
                Caption = 'Contract Details';
                field("Budget Volume"; "Budget Volume")
                {
                }
                field("Currency Code"; "Currency Code")
                {
                    Importance = Additional;
                }
                field("Max. Bonus %"; "Max. Bonus %")
                {
                }
                field("Ending Date"; "Ending Date")
                {
                }
            }
            group(Usage)
            {
                Caption = 'Usage';
                field("Total Stock (LCY)"; "Total Stock (LCY)")
                {
                    ToolTip = 'Actually in Jobs (Level PSPLine) planned outline agreement performance';
                }
                field("""Total Stock (LCY)"" - ""Invoiced (LCY)"""; "Total Stock (LCY)" - "Invoiced (LCY)")
                {
                    Caption = 'Open Stock (LCY)';
                    ToolTip = 'Total Stock Minus Invoiced Value';
                }
                field("Accruals (LCY)"; "Accruals (LCY)")
                {
                    ToolTip = 'Bereits auf Projekte getätigte Rückstellungsbuchungen für Bonuszahlungen, die bzgl. dieses Rahmenvertrags zu erwarten sind';
                }
                field("Invoiced (LCY)"; "Invoiced (LCY)")
                {
                    ToolTip = 'Bereits fakturierte Rahmenvertragsrelevante Projektleistungen';
                }
            }
        }
        area(factboxes)
        {
            systempart(Control50014; Links)
            {
                Visible = false;
            }
            systempart(Control50013; Notes)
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

