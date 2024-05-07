pageextension 50043 "HISPurchase Quote Subform" extends "Purchase Quote Subform"
{
    layout
    {
        modify("Unit Price (LCY)")
        {
            Editable = false;
        }
        modify("Indirect Cost %")
        {
            Editable = false;
        }
        modify(KVSKBALeadTimeCalculation)
        {
            Visible = false;
        }
        addafter("Item Reference No.")
        {
            field("HISVendor Item No."; Rec."Vendor Item No.")
            {
                ApplicationArea = All;
                Visible = false;
            }
        }
        addafter(Description)
        {
            field("HISDescription 2"; Rec."Description 2")
            {
                ApplicationArea = All;
            }
        }
        addafter("Location Code")
        {
            field("HISRequested Receipt Date"; Rec."Requested Receipt Date")
            {
                ApplicationArea = All;
                Visible = false;
            }
            field("HISPlanned Receipt Date"; Rec."Planned Receipt Date")
            {
                ApplicationArea = All;
                Visible = false;
            }
            field("HISPromised Receipt Date"; Rec."Promised Receipt Date")
            {
                ApplicationArea = All;
                Visible = false;
            }
        }
        addafter(ShortcutDimCode8)
        {
            field("HISGen. Prod. Posting Group"; Rec."Gen. Prod. Posting Group")
            {
                ApplicationArea = All;
            }
            field("HISPurch. Account"; Rec."HISPurch. Account")
            {
                ApplicationArea = All;
            }
        }
    }
}
