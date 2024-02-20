#pragma implicitwith disable
page 50204 "HISIncoming HR Data Error List"
{
    ApplicationArea = All;
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 000 2021-11-29  stw     131          Created

    Caption = 'Incoming HR Data Error List';
    DelayedInsert = false;
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = List;
    SourceTable = "HISIncoming HR Data Error Log";

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field(GetErrorMessage; Rec.GetErrorMessage())
                {
                    Caption = 'Error Message';

                    trigger OnAssistEdit()
                    begin
                        Rec.ShowErrorMessage();
                    end;
                }
                field("Inc. HR Data Header Entry No."; Rec."Inc. HR Data Header Entry No.")
                {
                    Visible = false;
                }
                field("Inc. HR Data Accounting Unit"; Rec."Inc. HR Data Accounting Unit") { }
                field("Inc. HR Data Line No."; Rec."Inc. HR Data Line No.") { }
            }
        }
    }
}

#pragma implicitwith restore
