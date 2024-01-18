page 67431 "Adv. Document Buffer Subform"
{
    // ----------------------------------------------
    // Kumavision AG : Modul Advance (Anzahlungen)
    // ----------------------------------------------
    // No. Date     Sign   Description
    // ----------------------------------------------
    // 01  13.08.07 az.mz  created
    // 02  30.07.08 az.mr  Redesign for NAV600

    Caption = 'Lines';
    Editable = false;
    PageType = ListPart;
    SourceTable = "Advance Calculation Buffer";

    layout
    {
        area(content)
        {
            repeater(Control67424)
            {
                IndentationColumn = DescriptionIndent;
                IndentationControls = Description;
                ShowCaption = false;
                field("Source Type"; "Source Type")
                {
                    ApplicationArea = KVSAZBase;
                    Visible = false;
                }
                field("Source No."; "Source No.")
                {
                    ApplicationArea = KVSAZBase;
                    Visible = false;
                }
                field("Entry No."; "Entry No.")
                {
                    ApplicationArea = KVSAZBase;
                    Visible = false;
                }
                field("Cust./Vend. Ledg. Entry No."; "Cust./Vend. Ledg. Entry No.")
                {
                    ApplicationArea = KVSAZBase;
                }
                field("Cust./Vend. Posting Date"; "Cust./Vend. Posting Date")
                {
                    ApplicationArea = KVSAZBase;
                }
                field("Document Type"; "Document Type")
                {
                    ApplicationArea = KVSAZBase;
                }
                field("Document No."; "Document No.")
                {
                    ApplicationArea = KVSAZBase;
                }
                field("Advance Document Type"; "Advance Document Type")
                {
                    ApplicationArea = KVSAZBase;
                }
                field(Description; Description)
                {
                    ApplicationArea = KVSAZBase;
                }
                field(Amount; Amount)
                {
                    ApplicationArea = KVSAZBase;
                }
                field("Currency Code"; "Currency Code")
                {
                    ApplicationArea = KVSAZBase;
                }
                field("Amount (LCY)"; "Amount (LCY)")
                {
                    ApplicationArea = KVSAZBase;
                }
                field("Net Amount"; "Net Amount")
                {
                    ApplicationArea = KVSAZBase;
                }
                field("Net Amount (LCY)"; "Net Amount (LCY)")
                {
                    ApplicationArea = KVSAZBase;
                }
                field(Advance; Advance)
                {
                    ApplicationArea = KVSAZBase;
                }
            }
        }
    }

    actions
    {
        area(processing)
        {
            group("Documen&t")
            {
                Caption = 'Documen&t';
                Image = Document;
                action("&Navigate")
                {
                    ApplicationArea = KVSAZBase;
                    Caption = '&Navigate';
                    Image = Navigate;

                    trigger OnAction()
                    begin
                        //This functionality was copied from page #67421. Unsupported part was commented. Please check it.
                        /*CurrPage.SubFormAdvBuffer.PAGE.*/
                        RunNavigate;

                    end;
                }
            }
        }
    }

    trigger OnAfterGetRecord()
    begin
        DescriptionIndent := 0;
        DescriptionOnFormat;
    end;

    var
        CustLedgEntry: Record "Cust. Ledger Entry";
        VendLedgEntry: Record "Vendor Ledger Entry";
        DocType: Option " ",Payment,Invoice,"Credit Memo","Finance Charge Memo",Reminder,Refund;
        DocNo: Code[20];
        [InDataSet]
        DescriptionIndent: Integer;

    [Scope('Internal')]
    procedure RunNavigate()
    var
        Navigate: Page Navigate;
    begin
        Navigate.SetDoc("Cust./Vend. Posting Date", "Document No.");
        Navigate.Run;
    end;

    local procedure DescriptionOnFormat()
    begin
        if StrPos(CurrentKey, FieldCaption("Entry No.")) > 0 then begin
            case "Document Type" of
                "Document Type"::Invoice:
                    DescriptionIndent := 1;
                "Document Type"::Payment, "Document Type"::"Credit Memo":
                    if "Advance Document Type" = "Advance Document Type"::"AdvClos. Credit Memo" then
                        DescriptionIndent := (3 * 220)
                    else
                        DescriptionIndent := 2;
            end;
        end;
    end;
}

