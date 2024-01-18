page 50075 "HISAssembly Comment Sub"
{
    AutoSplitKey = true;
    PageType = ListPart;
    SourceTable = "Assembly Comment Line";
    SourceTableView = SORTING ("Document Type", "Document No.", "Document Line No.", "Line No.")
                      WHERE ("Document Line No." = CONST (0));

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Line No."; "Line No.")
                {
                    Visible = false;
                }
                field("Date"; Date)
                {
                    Visible = false;
                }
                field("Code"; Code)
                {
                    Visible = false;
                }
                field(Comment; Comment)
                {
                }
            }
        }
    }

    actions
    {
    }

    trigger OnNewRecord(BelowxRec: Boolean)
    begin
        SetupNewLine;
    end;
}

