page 67430 "Adv. Closing Credit M. Entries"
{
    // --------------------------------------------------------
    // KUMAvision AG: Modul Advance (Anzahlungen)
    // --------------------------------------------------------
    // Nr.   Update   Date      Sign      Description
    // --------------------------------------------------------
    // 00                                 created
    // 01             08.08.07  az.mz     new fields insert "Adv. Cl. Exch.Rate. Diff.", "Adv. Closing Net Amount (LCY)"

    Caption = 'Adv. Closing Credit M. Entries';
    Editable = false;
    PageType = List;
    SourceTable = "Advance Closing Cred.M. Entry";

    layout
    {
        area(content)
        {
            repeater(Control67421)
            {
                ShowCaption = false;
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
                field("Document Line No."; "Document Line No.")
                {
                    ApplicationArea = KVSAZBase;
                }
                field("C/V Ledg. Entry No. Adv. Pay."; "C/V Ledg. Entry No. Adv. Pay.")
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
                field("Adv. Cl. Exch. Rate. Diff."; "Adv. Cl. Exch. Rate. Diff.")
                {
                    ApplicationArea = KVSAZBase;
                }
                field("C/V Ledg. Entry No. Adv. Inv."; "C/V Ledg. Entry No. Adv. Inv.")
                {
                    ApplicationArea = KVSAZBase;
                }
            }
        }
    }

    actions
    {
    }
}

