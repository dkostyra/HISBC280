#pragma implicitwith disable
pageextension 50102 HISpageextension50102 extends "Assembly Orders"
{
    // ---------------------------------------------------------------
    // HÖRMANN INFORMATIONSSYSTEME GmbH
    // ---------------------------------------------------------------
    // No. Update  Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 HIS144  2020-10-27  DAKO    100061266    New Field "Description 2"
    layout
    {
        addafter(Description)
        {
            field("HISDescription 2"; Rec."Description 2")
            {
                Description = 'HIS New';
                Visible = false;
                ApplicationArea = All;
            }
        }
    }
}

#pragma implicitwith restore

