page 50078 "HISInsurance Text"
{
    ApplicationArea = All;
    AutoSplitKey = true;
    Caption = 'Insurance Text';
    PageType = ListPart;
    SourceTable = "HISInsurance Text Line";
    SourceTableView = sorting("Table No.", Code, "Line No.")
                      order(ascending);

    layout
    {
        area(Content)
        {
            repeater(RepeaterCtrl)
            {
                field("Text"; Rec.Text) { }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action("&Edit")
            {
                Caption = '&Edit';
                Image = Edit;

                trigger OnAction()
                begin
                    Rec.EditText();
                    CurrPage.Update();
                end;
            }
        }
    }
}