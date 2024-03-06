#pragma implicitwith disable
page 50211 "HISRelease Reasons"
{
    ApplicationArea = All;
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 000 2021-11-29  stw     209          Created

    Caption = 'Release Reasons';
    PageType = List;
    SourceTable = "HISRelease Reason";

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field("Code"; Rec.Code) { }
                field(Description; Rec.Description) { }
            }
        }
    }
}

#pragma implicitwith restore
