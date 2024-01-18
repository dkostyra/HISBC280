page 50002 "HISFA Posting Type Dimensions"
{
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 000 2021-11-30  stw     272          Created

    Caption = 'FA Posting Type Dimensions';
    PageType = List;
    SourceTable = "FA Posting Type Dimensions";

    layout
    {
        area(content)
        {
            repeater(Control1119300000)
            {
                ShowCaption = false;
                field("Dimension Code"; "Dimension Code")
                {
                }
                field("Dimension Value Code"; "Dimension Value Code")
                {
                }
                field(Name; Name)
                {
                }
                field("FA Posting Type"; "FA Posting Type")
                {
                }
                field("FA Reclassification Entry"; "FA Reclassification Entry")
                {
                }
                field("FA Disposal"; "FA Disposal")
                {
                }
            }
        }
    }

    actions
    {
    }
}

