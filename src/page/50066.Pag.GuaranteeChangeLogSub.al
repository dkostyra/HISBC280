#pragma implicitwith disable
page 50066 "HISGuarantee ChangeLog Sub"
{
    ApplicationArea = All;
    // ---------------------------------------------------------------
    // HÖRMANN INFORMATIONSSYSTEME GmbH
    // ---------------------------------------------------------------
    // No. Update  Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 000 ?       ?           DAKO    ?            ?

    Caption = 'Change Log';
    PageType = ListPart;
    SourceTable = "Change Log Entry";
    SourceTableView = sorting("Table No.", "Date and Time")
                      order(descending)
                      where("Table No." = const(50034));

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field("Date and Time"; Rec."Date and Time") { }
                field("User ID"; Rec."User ID") { }
                field("Field Caption"; Rec."Field Caption") { }
                field("Type of Change"; Rec."Type of Change") { }
                field("Old Value"; Rec."Old Value")
                {
                    Visible = false;
                }
                field("Old Value Local"; Rec.GetLocalOldValue())
                {
                    Caption = 'Old Value (Local)';
                }
                field("New Value"; Rec."New Value")
                {
                    Visible = false;
                }
                field("New Value Local"; Rec.GetLocalNewValue())
                {
                    Caption = 'New Value (Local)';
                }
            }
        }
    }
}

#pragma implicitwith restore
