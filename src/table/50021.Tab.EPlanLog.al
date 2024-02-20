table 50021 "HISEPlan Log"
{
    Caption = 'HISEPlan Log';
    DataClassification = CustomerContent;
    DrillDownPageId = "HISEPlan Log Entries";
    LookupPageId = "HISEPlan Log Entries";
    fields
    {
        field(1; "Entry No."; Integer)
        {
            AutoIncrement = true;
            Caption = 'Entry No.';
        }
        field(2; "Log Date"; Date)
        {
            Caption = 'Date';
        }
        field(3; "Log Time"; Time)
        {
            Caption = 'Time';
        }
        field(4; Type; Option)
        {
            Caption = 'Type';
            OptionMembers = " ","Item Import","Item Export","BOM Import","BOM Export","Item Created","BOM Created","Item modified","BOM modified",Error;
        }
        field(5; "User ID"; Text[30])
        {
            Caption = 'User ID';
        }
        field(6; "BOM Factor"; Decimal)
        {
            Caption = 'Factor';
        }
        field(10; Filename; Text[250])
        {
            Caption = 'Filename';
        }
        field(20; "Item No."; Code[20])
        {
            Caption = 'Item No.';
            TableRelation = Item."No.";
            //This property is currently not supported
            //TestTableRelation = false;
            ValidateTableRelation = false;
        }
        field(21; "BOM No."; Text[250])
        {
            Caption = 'BOM No.';
        }
        field(22; Description; Text[250])
        {
            Caption = 'Description';
        }
        field(23; "EPlan No."; Code[100])
        {
            Caption = 'EPlan No.';
        }
        field(24; "Import Entry No."; Integer)
        {
            Caption = 'Import Entry No.';
        }
    }

    keys
    {
        key(Key1; "Entry No.")
        {
            Clustered = true;
        }
    }

    trigger OnInsert()
    begin
        "Log Date" := Today;
        "Log Time" := Time;
        "User ID" := UserId;
    end;
}
