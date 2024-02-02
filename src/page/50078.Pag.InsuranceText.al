#pragma implicitwith disable
page 50078 "HISInsurance Text"
{
    AutoSplitKey = true;
    Caption = 'Insurance Text';
    PageType = ListPart;
    SourceTable = "HISInsurance Text Line";
    SourceTableView = SORTING("Table No.", Code, "Line No.")
                      ORDER(Ascending);

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Text"; Rec.Text) { }
            }
        }
    }

    actions
    {
        area(processing)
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
                    Rec.EditText;
                    CurrPage.Update;
                    // STOP PSA006.stw
                end;
            }
        }
    }
}

#pragma implicitwith restore

