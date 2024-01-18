table 50023 "HISAudit Code"
{
    Caption = 'Audit Code';
    DrillDownPageID = "HISAudit Codes";
    LookupPageID = "HISAudit Codes";

    fields
    {
        field(1; "Code"; Code[20])
        {
            Caption = 'Code';
            NotBlank = true;
        }
        field(2; "Audit Type"; Code[20])
        {
            Caption = 'Audit Type';
            NotBlank = true;
            TableRelation = "HISAudit Type".Code;
        }
        field(3; Question; Text[250])
        {
            Caption = 'Question';
        }
        field(4; "Min. Value"; Decimal)
        {
            Caption = 'Min. Value';
        }
        field(5; "Max. Value"; Decimal)
        {
            Caption = 'Max. Value';
        }
        field(6; "Weightning Factor"; Integer)
        {
            Caption = 'Weightning Factor';
            InitValue = 100;
        }
        field(7; "Relevant to Assessment"; Boolean)
        {
            Caption = 'Relevant to Assessment';
        }
        field(8; "Average Assesment"; Decimal)
        {
            Caption = 'Initial Value';
        }
        field(9; "Treshold Value"; Decimal)
        {
            Caption = 'Treshold Value Mailing';
        }
        field(10; "School Rating"; Boolean)
        {
            Caption = 'School Rating';

            trigger OnValidate()
            begin
                if "School Rating" then begin
                    "Min. Value" := 1;
                    "Max. Value" := 6;
                end;
            end;
        }
        field(11; "Help Text"; Text[250])
        {
            Caption = 'Help Text';
        }
        field(12; "Default Description"; Text[250])
        {
            Caption = 'Default Description';
        }
        field(13; "YesNo Question"; Boolean)
        {
            Caption = 'Yes No Question';
            DataClassification = ToBeClassified;

            trigger OnValidate()
            begin
                if "YesNo Question" then begin
                    "School Rating" := true;
                    "Min. Value" := 1;
                    "Max. Value" := 2;
                    "Average Assesment" := 2;
                end;
            end;
        }
        field(14; "Relevance definable"; Boolean)
        {
            Caption = 'Relevance definable';
            DataClassification = ToBeClassified;
        }
    }

    keys
    {
        key(Key1; "Code", "Audit Type")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }

    trigger OnDelete()
    var
        AuditSeq: Record "HISAudit Sequence Setup";
    begin
    end;
}

