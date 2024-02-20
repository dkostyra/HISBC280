#pragma implicitwith disable
page 50075 "HISAssembly Comment Sub"
{
    ApplicationArea = All;
    AutoSplitKey = true;
    Caption = 'HISAssembly Comment Sub';
    PageType = ListPart;
    SourceTable = "Assembly Comment Line";
    SourceTableView = sorting("Document Type", "Document No.", "Document Line No.", "Line No.")
                      where("Document Line No." = const(0));
    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field("Line No."; Rec."Line No.")
                {
                    Visible = false;
                }
                field("Date"; Rec.Date)
                {
                    Visible = false;
                }
                field("Code"; Rec.Code)
                {
                    Visible = false;
                }
                field(Comment; Rec.Comment) { }
            }
        }
    }

    trigger OnNewRecord(BelowxRec: Boolean)
    begin
        Rec.SetupNewLine();
    end;
}

#pragma implicitwith restore
