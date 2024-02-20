#pragma implicitwith disable
page 50616 "HISTime Check Stages Subform"
{
    ApplicationArea = All;
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 000 2021-11-29  stw     73           Created

    Caption = 'Lines';
    PageType = ListPart;
    ShowFilter = false;
    SourceTable = "HISTime Check Stage";

    layout
    {
        area(Content)
        {
            repeater(Control50001)
            {
                ShowCaption = false;
                field("From Minimum Working Time (H.)"; Rec."From Minimum Working Time (H.)") { }
                field("Minimum Break (H.)"; Rec."Minimum Break (H.)") { }
                field(Allowed; Rec.Allowed) { }
            }
        }
    }
}

#pragma implicitwith restore
