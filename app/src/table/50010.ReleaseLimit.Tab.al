table 50010 "HISRelease Limit"
{
    Caption = 'Release Limit';
    DataClassification = CustomerContent;
    DrillDownPageId = "HISRelease Limits";
    LookupPageId = "HISRelease Limits";

    fields
    {
        field(1; "Code"; Code[10])
        {
            Caption = 'Code';
            NotBlank = true;
        }
        field(2; Limit; Decimal)
        {
            Caption = 'Limit';

            trigger OnValidate()
            var
                CostCenterResponsibility: Record "HISCost Center Responsibility";
                Resource: Record Resource;
            begin
                Resource.SetRange("HISRelease Limit Code", Code);
                Resource.LockTable();
                if Resource.FindSet(true) then
                    Resource.ModifyAll("HISRelease Limit Amount", Limit);
                CostCenterResponsibility.SetRange("HISRelease Limit Code", Code);
                CostCenterResponsibility.LockTable();
                if CostCenterResponsibility.FindSet() then
                    CostCenterResponsibility.ModifyAll("HISRelease Limit Amount", Limit);
            end;
        }
        field(10; "No. of Resources"; Integer)
        {
            CalcFormula = count(Resource where("HISRelease Limit Code" = field(Code)));
            Caption = 'No. of Resources';
            Editable = false;
            FieldClass = FlowField;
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
