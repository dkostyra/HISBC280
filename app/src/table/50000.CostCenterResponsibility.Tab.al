table 50000 "HISCost Center Responsibility"
{
    Caption = 'Cost Center Responsibility';
    DataClassification = CustomerContent;
    DrillDownPageId = HISCostCenterResponsibilities;
    LookupPageId = HISCostCenterResponsibilities;

    fields
    {
        field(1; "Global Dimension 1 Code"; Code[20])
        {
            Caption = 'Dimension Value Code';
            CaptionClass = '1,1,1';
            NotBlank = true;
            TableRelation = "Dimension Value".Code where("Dimension Code" = field("Dimension Code"));
        }
        field(2; "Person Responsible"; Code[20])
        {
            Caption = 'Person Responsible';
            TableRelation = Resource where(Blocked = const(false),
                                            Type = filter(Person | KVSPSAExtern),
                                            "KVSPSABilling Resource" = const(false));

            trigger OnValidate()
            begin
                Rec.CalcFields("Responsible Name");
            end;
        }
        field(3; "Responsible Name"; Text[100])
        {
            CalcFormula = lookup(Resource.Name where("No." = field("Person Responsible")));
            Caption = 'Responsible Name';
            Editable = false;
            FieldClass = FlowField;
        }
        field(4; "Person Responsible Substitute"; Code[20])
        {
            Caption = 'Person Responsible Substitute';
            TableRelation = Resource where(Blocked = const(false),
                                            Type = filter(Person | KVSPSAExtern),
                                            "KVSPSABilling Resource" = const(false));

            trigger OnValidate()
            begin
                Rec.CalcFields("Responsible Substitute Name");
            end;
        }
        field(5; "Responsible Substitute Name"; Text[100])
        {
            CalcFormula = lookup(Resource.Name where("No." = field("Person Responsible Substitute")));
            Caption = 'Responsible Substitute Name';
            Editable = false;
            FieldClass = FlowField;
        }
        field(6; "Purchase Order Type"; Code[10])
        {
            Caption = 'Purchase Order Type';
            TableRelation = KVSKBAPurchaseOrderType;
        }
        field(10; "Dimension Code"; Code[20])
        {
            Caption = 'Dimension Code';
            NotBlank = true;
            TableRelation = Dimension;
        }
        field(50000; "HISRelease Limit Code"; Code[10])
        {
            Caption = 'Release Limit Code';
            TableRelation = "HISRelease Limit";

            trigger OnValidate()
            var
                ReleaseLimit: Record "HISRelease Limit";
                Resource: Record Resource;
            begin
                if ReleaseLimit.Get("HISRelease Limit Code") then begin
                    Rec."HISRelease Limit Amount" := ReleaseLimit.Limit;
                    if Resource.Get("Person Responsible") then begin
                        Resource.Validate("HISRelease Limit Code", Rec."HISRelease Limit Code");
                        Resource.Modify();
                    end;
                end else
                    "HISRelease Limit Amount" := 0;
            end;
        }
        field(50001; "HISRelease Limit Amount"; Decimal)
        {
            AutoFormatType = 1;
            Caption = 'Release Limit Amount';
        }
        field(50002; "Global Dimension Name"; Text[50])
        {
            CalcFormula = lookup("Dimension Value".Name where(Code = field("Global Dimension 1 Code"),
                                                               "Dimension Code" = field("Dimension Code")));
            Caption = 'Name';
            Editable = false;
            FieldClass = FlowField;
        }
    }

    keys
    {
        key(Key1; "Dimension Code", "Global Dimension 1 Code", "Purchase Order Type", "Person Responsible")
        {
            Clustered = true;
        }
    }
}
