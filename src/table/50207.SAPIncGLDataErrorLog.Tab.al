table 50207 "HISSAP Inc. G/L Data Error Log"
{
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 000 2021-11-11  stw     0134         Created

    Caption = 'SAP Incoming G/L Data Error Log';
    DataClassification = CustomerContent;
    DrillDownPageId = "HISSAP Inc. G/L Data Error Log";
    LookupPageId = "HISSAP Inc. G/L Data Error Log";

    fields
    {
        field(1; "G/L Data Transaction No."; Code[10])
        {
            Caption = 'G/L Data Transaction No.';
            Editable = false;
            NotBlank = true;
        }
        field(2; "G/L Data Line No."; Integer)
        {
            Caption = 'G/L Data Line No.';
            Editable = false;
            NotBlank = true;
        }
        field(3; "Line No."; Integer)
        {
            Caption = 'Line No.';
            Editable = false;
        }
        field(4; Description; Text[250])
        {
            Caption = 'Description';
            Editable = false;
        }
    }

    keys
    {
        key(Key1; "G/L Data Transaction No.", "G/L Data Line No.", "Line No.")
        {
            Clustered = true;
        }
    }
}
