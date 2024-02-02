#pragma implicitwith disable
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
                field("Absent From"; Rec."Absent From")
                {
                    Editable = false;
                }
                field("Absent To"; Rec."Absent To")
                {
                    Editable = false;
                }
                field(Description; Rec.Description)
                {
                    Editable = false;
                }
                field("Replacement by"; Rec."hisReplacement by") { }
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
        UserSetup.TestField("KVSPSAEmployee No.");
        Rec.FilterGroup(2);
        Rec.SetRange("Employee Code", UserSetup."KVSPSAEmployee No.");
        Rec.FilterGroup(0);
    end;

    var
        UserSetup: Record "User Setup";
        aWFTimeChange: Codeunit "aWF - Check Time of Absence";
}

#pragma implicitwith restore

