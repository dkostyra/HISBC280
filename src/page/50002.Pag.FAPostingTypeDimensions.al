#pragma implicitwith disable
page 50002 "HISFA Posting Type Dimensions"
{
    ApplicationArea = All;
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 000 2021-11-30  stw     272          Created

    Caption = 'FA Posting Type Dimensions';
    PageType = List;
    SourceTable = "HISFA Posting Type Dimensions";

    layout
    {
        area(Content)
        {
            repeater(Control1119300000)
            {
                ShowCaption = false;
                field("Dimension Code"; Rec."Dimension Code") { }
                field("Dimension Value Code"; Rec."Dimension Value Code") { }
                field(Name; Rec.Name) { }
                field("FA Posting Type"; Rec."FA Posting Type") { }
                field("FA Reclassification Entry"; Rec."FA Reclassification Entry") { }
                field("FA Disposal"; Rec."FA Disposal") { }
            }
        }
    }
}

#pragma implicitwith restore
