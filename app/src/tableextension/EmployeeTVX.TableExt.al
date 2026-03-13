// ---------------------------------------------------------------
// HÖRMANN INFORMATIONSSYSTEME GmbH
// ---------------------------------------------------------------
// Date        Dev     Ticket      Description
// ---------------------------------------------------------------
// 2026-03-12  AnMa    200160346   new field "Job Title"

tableextension 50121 HISEmployeeTVX extends EmployeeTVX
{
    fields
    {
        field(50000; "HISJob Title"; Text[30])
        {
            Caption = 'Job Title';
            FieldClass = FlowField;
            CalcFormula = lookup(Employee."Job Title" where("No." = field("No.")));
            Editable = false;
        }
    }
}
