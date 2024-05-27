page 50086 "HISUser Responsibilities"
{
    ApplicationArea = All;
    UsageCategory = None;
    Caption = 'User Responsibilities';
    PageType = List;
    SourceTable = "HISUser Responsibility";

    layout
    {
        area(Content)
        {
            repeater(RepeaterCtrl)
            {
                field("User ID"; Rec."User ID")
                {
                    Visible = false;
                }
                field("Responsibility Center"; Rec."Responsibility Center") { }
                field("Responsibility Center Name"; Rec."Responsibility Center Name") { }
            }
        }
    }

    var
        IsEditable: Boolean;

    internal procedure SetEditable(bEditable: Boolean)
    begin
        IsEditable := bEditable;
        CurrPage.Editable(IsEditable);
    end;
}
