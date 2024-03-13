tableextension 50401 "HISCDC Temp. Document Page" extends "CDC Temp. Document Page"
{
    // HIS.DAKO 2022-11-18  New Fields "E-Mail Date", "E-Mail Subject"
    fields
    {
        field(50000; "HISE-Mail Date"; DateTime)
        {
            CalcFormula = lookup("CDC Document"."E-Mail Date" where("No." = field("Document No.")));
            Caption = 'Email Date';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50001; "HISE-Mail Subject"; Text[200])
        {
            CalcFormula = lookup("CDC Document"."E-Mail Subject" where("No." = field("Document No.")));
            Caption = 'Email Subject';
            Editable = false;
            FieldClass = FlowField;
        }
    }
}
