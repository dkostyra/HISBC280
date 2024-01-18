table 50010 "HISRelease Limit"
{
    // ---------------------------------------------------------------
    // HÖRMANN INFORMATIONSSYSTEME GmbH
    // ---------------------------------------------------------------
    // No. Update  Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 HIS091  2020-06-18  DAKO    100056228    New Object

    Caption = 'Freigabelimit';
    DrillDownPageID = "Release Limits";
    LookupPageID = "Release Limits";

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
                rResource: Record Resource;
                rCCResp: Record "Cost Center Responsibility";
            begin
                rResource.SetRange("HISRelease Limit Code", Code);
                rResource.LockTable;
                if rResource.FindSet(true, false) then
                    rResource.ModifyAll("HISRelease Limit Amount", Limit);
                rCCResp.SetRange("HISRelease Limit Code", Code);
                rCCResp.LockTable;
                if rCCResp.FindSet then
                    rCCResp.ModifyAll("HISRelease Limit Amount", Limit);
            end;
        }
        field(10; "No. of Resources"; Integer)
        {
            CalcFormula = Count(Resource WHERE("HISRelease Limit Code" = FIELD(Code)));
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

    fieldgroups
    {
    }
}

