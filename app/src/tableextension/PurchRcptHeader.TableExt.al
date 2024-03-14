tableextension 50029 "HISPurch.Rcpt.Header" extends "Purch. Rcpt. Header"
{
    fields
    {
        field(50077; "HISAudit mandatory"; Boolean)
        {
            Caption = 'Audit mandatory';
            DataClassification = CustomerContent;
            Description = 'HIS166';
        }
        field(95001; "HISDocument Archived"; Boolean)
        {
            Caption = 'Document Archived';
            DataClassification = CustomerContent;
            Description = 'ECM';
        }
    }
    keys
    {
        key(HISKey1; "HISDocument Archived")
        {
        }
        // TODO : Check with newer Version 24.0
    }
}
