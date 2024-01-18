page 67429 "Adv. Post.Closing CM Entries"
{
    // --------------------------------------------------------
    // KUMAvision AG: Modul Advance (Anzahlungen)
    // --------------------------------------------------------
    // Nr.   Update   Date      Sign      Description
    // --------------------------------------------------------
    // 00             10.04.03  az.TR     Created
    // 01             08.08.07  az.mz     new fields insert "Adv. Closing Net Amount (LCY)","Adv. Closing Exch. Curr. Diff."

    Caption = 'Adv. Post.Closing CM Entries';
    Editable = false;
    PageType = List;
    SourceTable = "Post Adv. Closing C.M. Entry";

    layout
    {
        area(content)
        {
            repeater(Control67423)
            {
                ShowCaption = false;
                field("Entry No."; "Entry No.")
                {
                    ApplicationArea = KVSAZBase;
                    Visible = false;
                }
                field("C/V Ledg. Entry No. Adv. Cl."; "C/V Ledg. Entry No. Adv. Cl.")
                {
                    ApplicationArea = KVSAZBase;
                    Visible = false;
                }
                field("Posting Date"; "Posting Date")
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
                field("Entry Type"; "Entry Type")
                {
                    ApplicationArea = KVSAZBase;
                }
                field(Amount; Amount)
                {
                    ApplicationArea = KVSAZBase;
                }
                field("Amount (LCY)"; "Amount (LCY)")
                {
                    ApplicationArea = KVSAZBase;
                    Visible = false;
                }
                field("Cust./Vend. No."; "Cust./Vend. No.")
                {
                    ApplicationArea = KVSAZBase;
                }
                field("Currency Code"; "Currency Code")
                {
                    ApplicationArea = KVSAZBase;
                }
                field("User ID"; "User ID")
                {
                    ApplicationArea = KVSAZBase;
                    Visible = false;
                }
                field("Source Code"; "Source Code")
                {
                    ApplicationArea = KVSAZBase;
                    Visible = false;
                }
                field("Transaction No."; "Transaction No.")
                {
                    ApplicationArea = KVSAZBase;
                    Visible = false;
                }
                field("Journal Batch Name"; "Journal Batch Name")
                {
                    ApplicationArea = KVSAZBase;
                    Visible = false;
                }
                field("Reason Code"; "Reason Code")
                {
                    ApplicationArea = KVSAZBase;
                    Visible = false;
                }
                field(Advance; Advance)
                {
                    ApplicationArea = KVSAZBase;
                }
                field("Advance Document Type"; "Advance Document Type")
                {
                    ApplicationArea = KVSAZBase;
                }
                field("Net Amount"; "Net Amount")
                {
                    ApplicationArea = KVSAZBase;
                    Visible = false;
                }
                field("Net Amount (LCY)"; "Net Amount (LCY)")
                {
                    ApplicationArea = KVSAZBase;
                    Visible = false;
                }
                field(Correction; Correction)
                {
                    ApplicationArea = KVSAZBase;
                    Visible = false;
                }
                field("C/V Ledg. Entry No. Adv. Pay."; "C/V Ledg. Entry No. Adv. Pay.")
                {
                    ApplicationArea = KVSAZBase;
                }
                field("C/V Ledg. Entry No. Adv. Inv."; "C/V Ledg. Entry No. Adv. Inv.")
                {
                    ApplicationArea = KVSAZBase;
                }
                field("Adv. Payment Amount"; "Adv. Payment Amount")
                {
                    ApplicationArea = KVSAZBase;
                }
                field("Adv. Payment Amount (LCY)"; "Adv. Payment Amount (LCY)")
                {
                    ApplicationArea = KVSAZBase;
                }
                field("Adv. Closing Amount (LCY)"; "Adv. Closing Amount (LCY)")
                {
                    ApplicationArea = KVSAZBase;
                }
                field("Adv. Cl. Exch.Rate. Diff."; "Adv. Cl. Exch.Rate. Diff.")
                {
                    ApplicationArea = KVSAZBase;
                }
                field("Entry Sourcetype"; "Entry Sourcetype")
                {
                    ApplicationArea = KVSAZBase;
                    Visible = false;
                }
            }
        }
    }

    actions
    {
        area(processing)
        {
            action("&Navigate")
            {
                ApplicationArea = KVSAZBase;
                Caption = '&Navigate';
                Image = Navigate;
                Promoted = true;
                PromotedCategory = Process;

                trigger OnAction()
                var
                    Navigate: Page Navigate;
                begin
                    Navigate.SetDoc("Posting Date", "Document No.");
                    Navigate.Run;
                end;
            }
        }
    }
}

