#pragma implicitwith disable
pageextension 50168 "HISFinished Production Orders" extends "Finished Production Orders"
{
    // ---------------------------------------------------------------
    // HÖRMANN INFORMATIONSSYSTEME GmbH
    // ---------------------------------------------------------------
    // No. Update  Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 HIS204  2021-02-09  DAKO    200043574    New Field "Description 2"
    layout
    {
        addafter(Description)
        {
            field("HISDescription 2"; Rec."Description 2")
            {
                ApplicationArea = All;
                Description = 'HIS New';
                Visible = false;
            }
        }
    }
}

#pragma implicitwith restore
