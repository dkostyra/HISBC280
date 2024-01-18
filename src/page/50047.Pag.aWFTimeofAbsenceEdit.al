page 50047 "HISaWF - Time of Absence Edit"
{
    // ---------------------------------------------------------------
    // HÖRMANN INFORMATIONSSYSTEME GmbH
    // ---------------------------------------------------------------
    // No. Update  Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 000 ?       ?           DAKO    ?            ?

    Caption = 'aWF - Time of Absence Edit';
    DeleteAllowed = false;
    InsertAllowed = false;
    PageType = List;
    SourceTable = "aWF - Time of Absence";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Absent From"; "Absent From")
                {
                    Editable = false;
                }
                field("Absent To"; "Absent To")
                {
                    Editable = false;
                }
                field(Description; Description)
                {
                    Editable = false;
                }
                field("Replacement by"; "Replacement by")
                {
                }
            }
        }
    }

    actions
    {
    }

    trigger OnClosePage()
    begin
        //aWFTimeChange.RUN;
    end;

    trigger OnOpenPage()
    begin
        UserSetup.Get(UserId);
        UserSetup.TestField("Employee No.");
        FilterGroup(2);
        SetRange("Employee Code", UserSetup."Employee No.");
        FilterGroup(0);
    end;

    var
        UserSetup: Record "User Setup";
        aWFTimeChange: Codeunit "aWF - Check Time of Absence";
}

