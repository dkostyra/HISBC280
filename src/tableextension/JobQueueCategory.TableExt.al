tableextension 50059 "HISJob Queue Category" extends "Job Queue Category"
{
    // ---------------------------------------------------------------
    // HÖRMANN INFORMATIONSSYSTEME GmbH
    // ---------------------------------------------------------------
    // No. Update  Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 HIS124  2020-09-11  DAKO    HIS124       New Fields "Monitoring", "Send Alert to E-Mail"
    fields
    {
        field(50000; HISMonitoring; Boolean)
        {
            Caption = 'Monitoring';
            DataClassification = CustomerContent;
        }
        field(50001; "HISSend Alert to E-Mail"; Text[100])
        {
            Caption = 'Send Alert to E-Mail';
            DataClassification = CustomerContent;
        }
    }
}
