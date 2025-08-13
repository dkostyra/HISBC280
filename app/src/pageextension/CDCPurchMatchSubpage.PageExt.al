pageextension 50650 HISCDCPurchMatchSubpage extends "CDC Purch. Match Subpage"
{
    layout
    {
        addafter("Document No.")
        {
            field("HISLine No."; Rec."Line No.")
            {
                ApplicationArea = All;
                Editable = false;
                Visible = false;
            }
        }
        addafter("Outstanding Quantity")
        {
            field(HISQuantity; Rec.Quantity)
            {
                ApplicationArea = All;
                BlankZero = true;
                Editable = false;
                Style = Strong;
                StyleExpr = IsStrong;
            }
            field("HISVendor Item No."; Rec."Vendor Item No.") { ApplicationArea = All; }
        }
        addafter("Job No.")
        {
            field("HISWork Package Code"; Rec."KVSPSAWork Package Code") { ApplicationArea = All; }
        }
    }
}
