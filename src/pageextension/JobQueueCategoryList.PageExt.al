#pragma implicitwith disable
pageextension 50099 "HISJob Queue Category List" extends "Job Queue Category List"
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
                ApplicationArea = All;
                Description = 'HIS New';
            }
            field("HISSend Alert to E-Mail"; Rec."HISSend Alert to E-Mail")
            {
                ApplicationArea = All;
                Description = 'HIS New';
            }
        }
    }
}

#pragma implicitwith restore
