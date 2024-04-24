table 50039 HISInsuranceTextLine
{
    Caption = 'Insurance Text Line';
    DataClassification = CustomerContent;
    fields
    {
        field(1; "Table No."; Integer)
        {
            Caption = 'Table No.';
        }
        field(2; "Code"; Code[20])
        {
            Caption = 'Code';
            TableRelation = if ("Table No." = const(Database::insurance)) Insurance;
        }
        field(3; "Line No."; Integer)
        {
            Caption = 'Line No.';
        }
        field(5; "Text"; Text[130])
        {
            Caption = 'Text';
        }
        field(6; "Formatted Text"; Blob)
        {
            Caption = 'Formatted Text';
            DataClassification = CustomerContent;
        }
        field(11; Separator; Enum KVSKBASeparator)
        {
            Caption = 'Separator';
        }
    }

    keys
    {
        key(Key1; "Table No.", "Code", "Line No.")
        {
            Clustered = true;
        }
    }
    var
        EditorMgt: Codeunit KVSKBAEditorMgt;

    procedure GetBlobText(): Text
    var
        InStreamLoc: InStream;
        ReturnText: Text;
    begin
        CalcFields("Formatted Text");
        if "Formatted Text".HasValue() then begin
            "Formatted Text".CreateInStream(InStreamLoc, TextEncoding::UTF8);
            InStreamLoc.Read(ReturnText);
        end;
        exit(ReturnText);
    end;

    procedure SetBlobText(WriteTextPar: Text)
    var
        OutStreamLoc: OutStream;
    begin
        Clear("Formatted Text");
        "Formatted Text".CreateOutStream(OutStreamLoc, TextEncoding::UTF8);
        OutStreamLoc.Write(WriteTextPar);
    end;

    procedure GetPlainBlobText(): Text
    begin
        exit(EditorMgt.GetPlainBlobText(GetBlobText()));
    end;

}
