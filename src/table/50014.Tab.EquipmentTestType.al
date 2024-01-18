table 50014 "HISEquipment Test Type"
{
    Caption = 'Test Type';
    DrillDownPageID = "HISEquipment Test Types";
    LookupPageID = "HISEquipment Test Types";

    fields
    {
        field(1; "Code"; Code[10])
        {
            Caption = 'Code';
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
            TableRelation = "HISEquipment Test Type".Code WHERE(Blocked = CONST(false));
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
                irTestType: Record "HISEquipment Test Type";
            begin
                if "Document Test" then begin
                    irTestType.SetRange("Document Test", true);
                    irTestType.SetFilter(Code, '<>%1', Code);
                    if irTestType.FindFirst then begin
                        irTestType."Document Test" := false;
                        irTestType.Modify;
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
            TableRelation = IF ("Internal Test" = CONST(false)) Vendor."No."
            ELSE
            IF ("Internal Test" = CONST(true)) Resource."No.";
        }
        //field(70; Type; Option)
        field(70; Type; enum HISEquipmentTypes)
        {
            Caption = 'Type';
            DataClassification = CustomerContent;
            // OptionCaption = ' ,Equipment,Resource,Dimension,Document,License,Occupational safety';
            // OptionMembers = " ",Equipment,Resource,Dimension,Document,License,"Occupational safety";
        }
    }

    keys
    {
        key(Key1; "Code")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }
}

