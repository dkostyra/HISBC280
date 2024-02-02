page 50132 "HISTable List"
{
    ApplicationArea = All;
    Caption = 'Table List';
    PageType = List;
    SourceTable = "Table Information";

    layout
    {
        area(content)
        {
            repeater(General)
            {
                field("Table No."; Rec."Table No.")
                {
                }
                field("Table Name"; Rec."Table Name")
                {
                }
            }
        }
    }
}
