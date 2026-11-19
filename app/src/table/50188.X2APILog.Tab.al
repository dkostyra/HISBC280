table 50188 "HISX2API Log"
{
    Caption = 'X2API Log';
    DataClassification = CustomerContent;
    DrillDownPageId = "HISX2API Log List";
    LookupPageId = "HISX2API Log List";

    fields
    {
        field(1; "Entry No."; Integer)
        {
            AutoIncrement = true;
            Caption = 'Entry No.';
        }
        field(2; "Connection Code"; Code[20])
        {
            Caption = 'Connection Code';
            TableRelation = "HISX2API Connection".Code;
        }
        field(3; HISTimestamp; DateTime)
        {
            Caption = 'Timestamp';
        }
        field(4; Direction; Option)
        {
            Caption = 'Direction';
            OptionCaption = 'Export,Import,Both';
            OptionMembers = Export,Import,Both;
        }
        field(5; "Records Processed"; Integer)
        {
            Caption = 'Records Processed';
            BlankZero = true;
        }
        field(6; "Fields Changed"; Integer)
        {
            Caption = 'Fields Changed';
            BlankZero = true;
        }
        field(7; Status; Option)
        {
            Caption = 'Status';
            OptionCaption = 'Success,Error';
            OptionMembers = Success,Error;
        }
        field(8; "Error Message"; Text[2048])
        {
            Caption = 'Error Message';
        }
        field(9; "Source Mapping No."; Integer)
        {
            Caption = 'Source Mapping No.';
        }
        field(10; "Target Mapping No."; Integer)
        {
            Caption = 'Target Mapping No.';
        }
        field(11; "Triggered By"; Code[50])
        {
            Caption = 'Triggered By';
            DataClassification = EndUserIdentifiableInformation;
        }
        field(20; Payload; Blob)
        {
            Caption = 'JSON Payload';
            ToolTip = 'The JSON payload sent or received during this run. Only stored when payload logging is enabled on the connection.';
        }
    }

    keys
    {
        key(Key1; "Entry No.")
        {
            Clustered = true;
        }
        key(Key2; "Connection Code", "HISTimestamp") { }
    }

    procedure SetPayload(pJson: Text)
    var
        OutStream: OutStream;
    begin
        "Payload".CreateOutStream(OutStream, TextEncoding::UTF8);
        OutStream.WriteText(pJson);
    end;

    procedure GetPayload(): Text
    var
        InStream: InStream;
        PayloadText: Text;
    begin
        CalcFields("Payload");
        "Payload".CreateInStream(InStream, TextEncoding::UTF8);
        InStream.ReadText(PayloadText);
        exit(PayloadText);
    end;
}
