pageextension 50007 HISGeneralLedgerEntries extends "General Ledger Entries"
{
    layout
    {
        modify("VAT Bus. Posting Group")
        {
            Visible = true;
        }
        modify("VAT Prod. Posting Group")
        {
            Visible = true;
        }
        modify("Source Type")
        {
            Visible = true;
        }
        modify("Source No.")
        {
            Visible = true;
        }
        addafter("Posting Date")
        {
            field("HISDocument Date"; Rec."Document Date")
            {
                ApplicationArea = All;
                Editable = false;
            }
        }
        addafter(Amount)
        {
            field("HISOPP Remaining Amount"; Rec."OPP Remaining Amount")
            { ApplicationArea = all; Editable = false; }
        }
        addfirst(Control1)
        {
            field(HISMark1; Rec.HISMark1) { ApplicationArea = All; }
            field(HISMark2; Rec.HISMark2) { ApplicationArea = All; }
        }
    }
}
