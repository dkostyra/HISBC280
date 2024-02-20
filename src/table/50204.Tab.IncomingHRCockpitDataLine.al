table 50204 "Incoming HR Cockpit Data Line"
{
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 000 2021-11-11  stw     0131         Created

    Caption = 'Incoming HR Cockpit Data Line';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Inc. G/L Data Header Entry No."; Integer)
        {
            Caption = 'Incoming HR Data Header Entry No.';
            Editable = false;
            TableRelation = "Incoming HR Cockpit Data Hdr.";
        }
        field(2; "Incoming Accounting Unit"; Code[10])
        {
            Caption = 'Incoming Accounting Unit';
            Editable = false;
            TableRelation = "HISSAP Interface Setup"."Accounting Unit";
            ValidateTableRelation = false;
        }
        field(3; "Line No."; Integer)
        {
            Caption = 'Line No.';
            Editable = false;
        }
        field(10; "Employee No."; Code[20])
        {
            Caption = 'Employee No.';
            Editable = false;
            TableRelation = Employee;
            //This property is currently not supported
            //TestTableRelation = false;
            ValidateTableRelation = false;
        }
        field(12; Abbreviation; Code[10])
        {
            Caption = 'Abbreviation';
            Editable = false;
        }
        field(13; County; Text[30])
        {
            Caption = 'County';
            Editable = false;
            // ToDo : SAP Region Code
            //TableRelation = "KVSPSACalendar Code Setup"."SAP Region Code";
            //ValidateTableRelation = false;
        }
        field(14; Sex; Option)
        {
            Caption = 'Sex';
            Editable = false;
            OptionCaption = ' ,Female,Male';
            OptionMembers = " ",Female,Male;
        }
        field(15; "First Name"; Text[50])
        {
            Caption = 'First Name';
            Editable = false;
        }
        field(16; "Last Name"; Text[50])
        {
            Caption = 'Last Name';
            Editable = false;
        }
        field(17; Address; Text[50])
        {
            Caption = 'Address';
            Editable = false;
        }
        field(18; "Post Code"; Code[20])
        {
            Caption = 'Post Code';
            Editable = false;
            TableRelation = "Post Code";
            //This property is currently not supported
            //TestTableRelation = false;
            ValidateTableRelation = false;
        }
        field(19; City; Text[30])
        {
            Caption = 'City';
            Editable = false;
        }
        field(21; "Country/Region Code"; Code[10])
        {
            Caption = 'Country/Region Code';
            Editable = false;
            TableRelation = "Country/Region";
            //This property is currently not supported
            //TestTableRelation = false;
            ValidateTableRelation = false;
        }
        field(24; "Birth Date"; Date)
        {
            Caption = 'Birth Date';
            Editable = false;
        }
        field(25; "Employment Date"; Date)
        {
            Caption = 'Employment Date';
            Editable = false;
        }
        field(26; "Bank Name"; Text[50])
        {
            Caption = 'Bank Name';
            Editable = false;
        }
        field(27; IBAN; Code[50])
        {
            Caption = 'IBAN';
            Editable = false;
        }
        field(28; "Inactive Date"; Date)
        {
            Caption = 'Inactive Date';
            Editable = false;
        }
        field(29; "Cost Center Code"; Code[20])
        {
            Caption = 'Cost Center Code';
            Editable = false;

            trigger OnLookup()
            var
                DimMgt: Codeunit DimensionManagement;
            begin
                if HRCockpit.Get("Employee No.") then begin
                    DimMgt.LookupDimValueCode(1, ShortcutDimCode[1]);
                    DimMgt.ValidateDimValueCode(1, ShortcutDimCode[1]);
                    ;
                    //HRCockpit.LookupShortcutDimCode(1, ShortcutDimCode[1]);
                end;
            end;

            trigger OnValidate()
            var
                DimMgt: Codeunit DimensionManagement;
            begin
                if HRCockpit.Get("Employee No.") then begin
                    DimMgt.ValidateDimValueCode(1, ShortcutDimCode[1]);
                    DimMgt.SaveDefaultDim(Database::"KVSPSAHR Cockpit", "Employee No.", 1, ShortcutDimCode[1]);
                    Modify(true);
                    //HRCockpit.ValidateShortcutDimCode(1, ShortcutDimCode[1]);
                end;
            end;
        }
        field(30; "Record ID"; RecordId)
        {
            Caption = 'Record ID';
            Editable = false;
        }
        field(31; "New Employee"; Boolean)
        {
            Caption = 'New Employee';
            Editable = false;
        }
        field(32; "Address 2"; Text[50])
        {
            Caption = 'Address 2';
            Editable = false;
        }
    }

    keys
    {
        key(Key1; "Inc. G/L Data Header Entry No.", "Incoming Accounting Unit", "Line No.")
        {
            Clustered = true;
        }
    }

    var
        HRCockpit: Record "KVSPSAHR Cockpit";
        ShortcutDimCode: array[1] of Code[10];
}
