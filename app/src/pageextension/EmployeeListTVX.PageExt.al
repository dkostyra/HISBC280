// ---------------------------------------------------------------
// HÖRMANN INFORMATIONSSYSTEME GmbH
// ---------------------------------------------------------------
// Date        Dev     Ticket      Description
// ---------------------------------------------------------------
// 2026-03-12  AnMa    200160346   new field "Job Title"
pageextension 50321 HISEmployeeListTVX extends EmployeeListTVX
{
    layout
    {
        addafter(GID4)
        {
            field(HISEmployeeJobTitle; Rec."HISJob Title")
            {
                ApplicationArea = All;
            }
        }
    }
}
