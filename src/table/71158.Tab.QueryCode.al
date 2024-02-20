table 71158 "HISQuery Code"
{
    // ---------------------------------------------
    // KUMAvision AG: G/L PRO-Module (GL)
    // ---------------------------------------------
    // Nr. Update Date     SS     Description
    // ---------------------------------------------
    // 00         10.02.12 sk     created

    Caption = 'Query Code';
    DataCaptionFields = "Code";
    DataClassification = CustomerContent;
    DrillDownPageId = "HISQuery Codes";
    LookupPageId = "HISQuery Codes";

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
        field(3; "Allowance %"; Decimal)
        {
            Caption = 'Allowance %';
            MaxValue = 100;
            MinValue = 0;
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
