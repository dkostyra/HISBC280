tableextension 50448 HIStableextension50448 extends "ES NAS Process Entry"
{
    Caption = 'NAS Process Entry';
    fields
    {
        modify("Entry No.")
        {
            Caption = 'Entry No.';
        }
        modify(Type)
        {
            Caption = 'Type';
            OptionCaption = ' ,Get New Data and Publish,Get New Data,Publish,Live Restore Point,Easy Security Restore Point,Update FLADS Lookup Data,Copy FLADS Setup Data,Copy Windows Groups';
        }
        modify(Description)
        {
            Caption = 'Description';
        }
        modify("Creation Date Time")
        {
            Caption = 'Creation Date Time';
        }
        modify("Start Date Time")
        {
            Caption = 'Start Date Time';
        }
        modify("End Date Time")
        {
            Caption = 'End Date Time';
        }
        modify(Status)
        {
            Caption = 'Status';
            OptionCaption = 'Ready,In Process,Error,On Hold,Finished';
        }
        modify("Created By User")
        {
            Caption = 'Created By User';
        }
        modify("Last Modified By User")
        {
            Caption = 'Last Modified By User';
        }
        modify("Error Text")
        {
            Caption = 'Error Text';
        }
    }

    //Unsupported feature: Property Modification (TextConstString) on "Text001(Variable 1001)".

    //var
    //>>>> ORIGINAL VALUE:
    //Text001 : ENU=Add Job Queue Entry?;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //Text001 : DEU=Aufgabenwarteschlangeneintrag hinzufügen?;ENU=Add Job Queue Entry?;
    //Variable type has not been exported.
}

