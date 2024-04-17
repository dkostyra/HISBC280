pageextension 50054 "HISPostedPurchaseRcptSubform" extends "Posted Purchase Rcpt. Subform"
{
    layout
    {
        addafter("Lead Time Calculation")
        {
            field("HISVAT Bus. Posting Group"; Rec."VAT Bus. Posting Group")
            {
                ApplicationArea = All;
            }
            field("HISVAT Prod. Posting Group"; Rec."VAT Prod. Posting Group")
            {
                ApplicationArea = All;
            }
        }
    }
}

