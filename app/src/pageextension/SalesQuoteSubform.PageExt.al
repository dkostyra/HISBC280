pageextension 50041 "HISSales Quote Subform" extends "Sales Quote Subform"
{
    layout
    {
        addafter(Description)
        {
            field("HISDescription 2"; Rec."Description 2")
            {
                ApplicationArea = All;
            }

            field("HISCustomer Reference"; Rec."HISCustomer Reference")
            {
                ApplicationArea = All;
            }
        }
        addlast(Control1)
        {
            field("HISList of Totals"; Rec."HISList of Totals")
            {
                ApplicationArea = All;
                Editable = ListOfTotalsEditable;
            }
        }
    }

    trigger OnAfterGetRecord()
    begin
        if Rec.Type = Rec.Type::KVSKBAEndSubtotalBundle then
            ListOfTotalsEditable := true
        else
            ListOfTotalsEditable := false;
    end;

    var
        ListOfTotalsEditable: Boolean;
}
