#pragma implicitwith disable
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
            repeater(Group)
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
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;

                trigger OnAction()
                begin
                    // START PSA006.stw
                    Rec.EditText();
                    CurrPage.Update();
                    // STOP PSA006.stw
                end;
            }
        }
    }
}

#pragma implicitwith restore
