#pragma implicitwith disable
pageextension 50309 "HISCRKEntryPartAccLinesSubf" extends "CRK Entry Part-Acc Lines Subf"
{
    // #1..16
    //
    // ---------------------------------------------------------------
    // HÖRMANN INFORMATIONSSYSTEME GmbH
    // ---------------------------------------------------------------
    // No. Update  Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 HIS116  2020-08-31  DAKO    HIS116       New Field "VAT product Posting Group"
    layout
    {
        addafter("Voucher Amount")
        {
            field("HISBusiness Posting Group"; Rec."Business Posting Group")
            {
                ApplicationArea = All;
                Visible = false;
            }
            field("HISVAT Business Posting Group"; Rec."VAT Business Posting Group")
            {
                ApplicationArea = All;
                Visible = false;
            }
            field("HISProduct Posting Group"; Rec."Product Posting Group")
            {
                ApplicationArea = All;
                Visible = false;
            }
            field("HISVAT Product Posting Group"; Rec."VAT Product Posting Group")
            {
                ApplicationArea = All;
                Visible = false;
            }
        }
        addafter("Job Task Code")
        {
            field("HISResource No."; Rec."Resource No.")
            {
                ApplicationArea = All;
                // Editable = ResourceEditable;
                // Visible = ResourceVisible;
            }
        }
    }
}

#pragma implicitwith restore
