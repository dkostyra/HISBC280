table 50039 "HISInsurance Text Line"
{
    Caption = 'HISInsurance Text Line';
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
        }
        field(3; "Line No."; Integer)
        {
            Caption = 'Line No.';
        }
        field(5; "Text"; Text[130])
        {
            Caption = 'Text';
        }
        field(11; Separator; Option)
        {
            Caption = 'Seperator';
            OptionCaption = ',Space,Carriage Return';
            OptionMembers = " ",Space,"Carriage Return";
        }
    }

    keys
    {
        key(Key1; "Table No.", "Code", "Line No.")
        {
            Clustered = true;
        }
    }

    internal procedure EditText()
    var
        OneEditorMgtLoc: Codeunit KVSKBAEditorMgt;
    begin
        OneEditorMgtLoc.RunEditor(Rec.Text) //   TextEditInsurance(Rec);
    end;
}
