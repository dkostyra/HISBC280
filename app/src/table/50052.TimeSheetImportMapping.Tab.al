table 50052 "HISTimeSheet Import Mapping"
{
    Caption = 'TimeSheet Import Mapping';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Entry No."; Integer)
        {
            Caption = 'Entry No.';
            AutoIncrement = true;
        }
        field(2; Type; Enum HISTimeSheetImportType)
        {
            Caption = 'Type';
        }
        field(3; "Incoming Value"; Text[250])
        {
            Caption = 'Incoming Value';
        }
        field(4; "Internal Value"; Code[20])
        {
            Caption = 'Internal Value';
            TableRelation = if (Type = const(Employee)) Resource."No." else if (Type = const(Job)) Job."No." where(Status = filter(Quote | Open), Blocked = filter(' ')) else if (Type = const("Work Package")) "KVSPSAWork Package".Code;
        }
    }
    keys
    {
        key(PK; "Entry No.")
        {
            Clustered = true;
        }
    }
}
