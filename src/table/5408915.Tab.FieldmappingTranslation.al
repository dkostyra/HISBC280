table 5408915 "HISFieldmapping Translation"
{
    // ------------------------------------------------------------------------------
    // Henrichsen AG
    // Module : ECMBridge
    // ------------------------------------------------------------------------------
    // Table for ECMBridge
    // ------------------------------------------------------------------------------
    // Dev       Name
    // ------------------------------------------------------------------------------
    // HAG/sr    Stefan Reck
    // ------------------------------------------------------------------------------
    // No.       Date        Dev     ToDo        Description
    // ------------------------------------------------------------------------------
    // 000       2012-12-17  HAG/sr              Create table ...

    Caption = 'Fieldmapping Translation';
    DrillDownPageID = "Fieldmapping Translation";
    LookupPageID = "Fieldmapping Translation";

    fields
    {
        field(10; "Fieldmapping No."; Integer)
        {
            Caption = 'Fieldmapping No.';
        }
        field(20; "Language Code"; Code[10])
        {
            Caption = 'Code';

            trigger OnLookup()
            begin
                LookUpLanguage;
            end;
        }
        field(30; Description; Text[50])
        {
            Caption = 'Description';
        }
    }

    keys
    {
        key(Key1; "Fieldmapping No.", "Language Code")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }

    [Scope('Internal')]
    procedure LookUpLanguage()
    var
        WinLan: Record "Windows Language";
    begin
        if "Language Code" <> '' then begin
            WinLan.SetRange("Abbreviated Name", "Language Code");
            WinLan.FindFirst;
        end;
        WinLan.Reset;
        if PAGE.RunModal(PAGE::"Windows Language", WinLan) = ACTION::LookupOK then
            Validate("Language Code", WinLan."Abbreviated Name");
    end;
}

