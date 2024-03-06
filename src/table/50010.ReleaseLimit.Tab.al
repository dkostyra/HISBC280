table 50010 "HISRelease Limit"
{
    Caption = 'Freigabelimit';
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
                rCCResp: Record "HISCost Center Responsibility";
                rResource: Record Resource;
            begin
                rResource.SetRange("HISRelease Limit Code", Code);
                rResource.LockTable();
                if rResource.FindSet(true) then
                    rResource.ModifyAll("HISRelease Limit Amount", Limit);
                rCCResp.SetRange("HISRelease Limit Code", Code);
                rCCResp.LockTable();
                if rCCResp.FindSet() then
                    rCCResp.ModifyAll("HISRelease Limit Amount", Limit);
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
