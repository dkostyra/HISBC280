#pragma implicitwith disable
page 50206 "HISSAP Inc. G/L Data Error Log"
{
    ApplicationArea = All;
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
    SourceTable = "HISSAP Inc. G/L Data Error Log";

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field("G/L Data Transaction No."; Rec."G/L Data Transaction No.") { }
                field("G/L Data Line No."; Rec."G/L Data Line No.") { }
                field("Line No."; Rec."Line No.") { }
                field(Description; Rec.Description) { }
            }
        }
    }
}

#pragma implicitwith restore
