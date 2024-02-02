#pragma implicitwith disable
page 50802 "HISOutline Agreement Card"
{
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 000 2021-11-29  stw     39           created

    Caption = 'Outline Agreement Card';
    SourceTable = "HISOutline Agreement";

    layout
    {
        area(content)
        {
            group(General)
            {
                Caption = 'General';
                field("No."; Rec."No.")
                {

                    trigger OnAssistEdit()
                    begin
                        if Rec.AssistEdit(xRec) then begin
                            CurrPage.Update;
                        end;
                    end;
                }
                field("Agreement Partner Type"; Rec."Agreement Partner Type") { }
                field("Customer No."; Rec."Customer No.") { }
                field("Customer Name"; Rec."Customer Name")
                {
                    Caption = 'Partner Name';
                    Importance = Additional;
                }
            }
            group("External Document Nos.")
            {
                Caption = 'External Document Nos.';
                field("AZ No."; Rec."AZ No.") { }
                field("BM No."; Rec."BM No.") { }
            }
            group("Contract Details")
            {
                Caption = 'Contract Details';
                field("Budget Volume"; Rec."Budget Volume") { }
                field("Currency Code"; Rec."Currency Code")
                {
                    Importance = Additional;
                }
                field("Max. Bonus %"; Rec."Max. Bonus %") { }
                field("Ending Date"; Rec."Ending Date") { }
            }
            group(Usage)
            {
                Caption = 'Usage';
                field("Total Stock (LCY)"; Rec."Total Stock (LCY)")
                {
                    ToolTip = 'Actually in Jobs (Level PSPLine) planned outline agreement performance';
                }
                field("""Total Stock (LCY)"" - ""Invoiced (LCY)"""; Rec."Total Stock (LCY)" - Rec."Invoiced (LCY)")
                {
                    Caption = 'Open Stock (LCY)';
                    ToolTip = 'Total Stock Minus Invoiced Value';
                }
                field("Accruals (LCY)"; Rec."Accruals (LCY)")
                {
                    ToolTip = 'Bereits auf Projekte getätigte Rückstellungsbuchungen für Bonuszahlungen, die bzgl. dieses Rahmenvertrags zu erwarten sind';
                }
                field("Invoiced (LCY)"; Rec."Invoiced (LCY)")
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
        Rec.SetWorkPackageFilter;
    end;
}

#pragma implicitwith restore

