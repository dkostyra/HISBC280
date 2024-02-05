#pragma implicitwith disable
pageextension 50099 HISpageextension50099 extends "Job Queue Category List"
{
    // ---------------------------------------------------------------
    // HÖRMANN INFORMATIONSSYSTEME GmbH
    // ---------------------------------------------------------------
    // No. Update  Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 HIS124  2020-09-11  DAKO    HIS124       New Fields "Monitoring","Send Alert to E-Mail"
    layout
    {
        addafter(Description)
        {
            field(HISMonitoring; Rec.HISMonitoring)
            {
                Description = 'HIS New';
                ApplicationArea = All;
            }
            field("HISSend Alert to E-Mail"; Rec."HISSend Alert to E-Mail")
            {
                Description = 'HIS New';
                ApplicationArea = All;
            }
        }
    }
}

#pragma implicitwith restore

