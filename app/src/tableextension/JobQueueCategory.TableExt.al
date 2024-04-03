tableextension 50059 "HISJobQueueCategory" extends "Job Queue Category"
{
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
            ExtendedDatatype = EMail;

            trigger OnValidate()
            var
                MailManagement: Codeunit "Mail Management";
            begin
                if Rec."HISSend Alert to E-Mail" <> '' then
                    MailManagement.CheckValidEmailAddresses(Rec."HISSend Alert to E-Mail");
            end;
        }
    }
}
