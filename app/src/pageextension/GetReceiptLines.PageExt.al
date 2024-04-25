pageextension 50128 "HISGet Receipt Lines" extends "Get Receipt Lines"
{
    layout
    {
        addafter("Document No.")
        {
            field("HISOrder No."; Rec."Order No.")
            {
                ApplicationArea = All;
                HideValue = OrderNoHideValue;
            }
        }
    }

    var
        OrderNoHideValue: Boolean;

    trigger OnAfterGetRecord()
    begin
        OrderNoHideValue := false;
        if not IsFirstDocLine() then
            OrderNoHideValue := true;
    end;
}
