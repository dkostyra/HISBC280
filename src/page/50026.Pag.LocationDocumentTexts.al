#pragma implicitwith disable
page 50026 "HISLocation Document Texts"
{
    ApplicationArea = All;
    // ---------------------------------------------------------------
    // HÖRMANN INFORMATIONSSYSTEME GmbH
    // ---------------------------------------------------------------
    // No. Update  Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 000 HIS109  2020-08-12  DAKO    100057653    New Object.

    Caption = 'Location Document Texts';
    PageType = List;
    SourceTable = "HISLocation Document Text";

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field("Company Location Code"; Rec."Company Location Code") { }
                field("Language Code"; Rec."Language Code") { }
                field(Standard; Rec.Standard) { }
                field("Footer Text Left 1"; Rec."Footer Text Left 1") { }
                field("Footer Text Left 2"; Rec."Footer Text Left 2") { }
                field("Footer Text Left 3"; Rec."Footer Text Left 3") { }
                field("Footer Text Left 4"; Rec."Footer Text Left 4") { }
                field("Footer Text Left 5"; Rec."Footer Text Left 5") { }
                field("Footer Text Left 6"; Rec."Footer Text Left 6") { }
                field("Footer Text Left 7"; Rec."Footer Text Left 7") { }
                field("Footer Text Left 8"; Rec."Footer Text Left 8") { }
                field("Footer Text Left 9"; Rec."Footer Text Left 9") { }
                field("Footer Text Center-Left 1"; Rec."Footer Text Center-Left 1")
                {
                    Visible = false;
                }
                field("Footer Text Center-Left 2"; Rec."Footer Text Center-Left 2")
                {
                    Visible = false;
                }
                field("Footer Text Center-Left 3"; Rec."Footer Text Center-Left 3")
                {
                    Visible = false;
                }
                field("Footer Text Center-Left 4"; Rec."Footer Text Center-Left 4")
                {
                    Visible = false;
                }
                field("Footer Text Center-Left 5"; Rec."Footer Text Center-Left 5")
                {
                    Visible = false;
                }
                field("Footer Text Center-Left 6"; Rec."Footer Text Center-Left 6")
                {
                    Visible = false;
                }
                field("Footer Text Center-Left 7"; Rec."Footer Text Center-Left 7")
                {
                    Visible = false;
                }
                field("Footer Text Center-Right 1"; Rec."Footer Text Center-Right 1")
                {
                    Visible = false;
                }
                field("Footer Text Center-Right 2"; Rec."Footer Text Center-Right 2")
                {
                    Visible = false;
                }
                field("Footer Text Center-Right 3"; Rec."Footer Text Center-Right 3")
                {
                    Visible = false;
                }
                field("Footer Text Center-Right 4"; Rec."Footer Text Center-Right 4")
                {
                    Visible = false;
                }
                field("Footer Text Center-Right 5"; Rec."Footer Text Center-Right 5")
                {
                    Visible = false;
                }
                field("Footer Text Center-Right 6"; Rec."Footer Text Center-Right 6")
                {
                    Visible = false;
                }
                field("Footer Text Center-Right 7"; Rec."Footer Text Center-Right 7")
                {
                    Visible = false;
                }
                field("Footer Text Right 1"; Rec."Footer Text Right 1") { }
                field("Footer Text Right 2"; Rec."Footer Text Right 2") { }
                field("Footer Text Right 3"; Rec."Footer Text Right 3") { }
                field("Footer Text Right 4"; Rec."Footer Text Right 4") { }
                field("Footer Text Right 5"; Rec."Footer Text Right 5") { }
                field("Footer Text Right 6"; Rec."Footer Text Right 6") { }
                field("Footer Text Right 7"; Rec."Footer Text Right 7") { }
                field("Footer Text Right 8"; Rec."Footer Text Right 8") { }
                field("Footer Text Right 9"; Rec."Footer Text Right 9") { }
            }
        }
    }
}

#pragma implicitwith restore
