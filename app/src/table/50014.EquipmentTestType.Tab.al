table 50014 "HISEquipment Test Type"
{
    Caption = 'Test Type';
    DataClassification = CustomerContent;
    DrillDownPageId = "HISEquipment Test Types";
    LookupPageId = "HISEquipment Test Types";

    fields
    {
        field(1; "Code"; Code[10])
        {
            Caption = 'Code';
            NotBlank = true;
        }
        field(2; Description; Text[50])
        {
            Caption = 'Description';
        }
        field(3; "Test Interval"; DateFormula)
        {
            Caption = 'Test Interval';
        }
        field(5; "Test Mandatory"; Boolean)
        {
            Caption = 'Test Mandatory';
        }
        field(10; Comment; Text[250])
        {
            Caption = 'Comment';
        }
        field(20; "Expire Date"; Date)
        {
            Caption = 'Expire Date';
        }
        field(21; "Substitute Test Type"; Code[10])
        {
            Caption = 'Substitute Test Type Code';
            TableRelation = "HISEquipment Test Type".Code where(Blocked = const(false));
        }
        field(22; Blocked; Boolean)
        {
            Caption = 'Blocked';
        }
        field(50; "Document Test"; Boolean)
        {
            Caption = 'Document Test';

            trigger OnValidate()
            var
                EquipmentTestType: Record "HISEquipment Test Type";
            begin
                if "Document Test" then begin
                    EquipmentTestType.SetRange("Document Test", true);
                    EquipmentTestType.SetFilter(Code, '<>%1', Code);
                    if EquipmentTestType.FindFirst() then begin
                        EquipmentTestType."Document Test" := false;
                        EquipmentTestType.Modify();
                    end;
                end;
            end;
        }
        field(60; "Internal Test"; Boolean)
        {
            Caption = 'Internal Test';
        }
        field(61; "Test Responsibility"; Code[20])
        {
            Caption = 'Test Responsibility';
            TableRelation = if ("Internal Test" = const(false)) Vendor."No."
            else
            if ("Internal Test" = const(true)) Resource."No.";
        }
        field(70; Type; Enum HISEquipmentType)
        {
            Caption = 'Type';
        }
    }

    keys
    {
        key(Key1; "Code")
        {
            Clustered = true;
        }
    }
}
