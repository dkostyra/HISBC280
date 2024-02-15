#pragma implicitwith disable
page 50075 "HISAssembly Comment Sub"
{
    AutoSplitKey = true;
    PageType = ListPart;
    SourceTable = "Assembly Comment Line";
    SourceTableView = SORTING("Document Type", "Document No.", "Document Line No.", "Line No.")
                      WHERE("Document Line No." = CONST(0));

    layout
    {
        area(content)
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

    actions
    {
    }

    trigger OnNewRecord(BelowxRec: Boolean)
    begin
        Rec.SetupNewLine;
    end;
}

#pragma implicitwith restore

