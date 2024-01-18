page 50206 "HISSAP Inc. G/L Data Error Log"
{
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 000 2021-11-29  stw     134          Created

    AutoSplitKey = true;
    Caption = 'SAP Inc. G/L Data Error Log';
    DeleteAllowed = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = List;
    SourceTable = "SAP Inc. G/L Data Error Log";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("G/L Data Transaction No."; "G/L Data Transaction No.")
                {
                }
                field("G/L Data Line No."; "G/L Data Line No.")
                {
                }
                field("Line No."; "Line No.")
                {
                }
                field(Description; Description)
                {
                }
            }
        }
    }

    actions
    {
    }
}

