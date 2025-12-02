tableextension 50004 HISGLAccount extends "G/L Account"
{
    fields
    {
        field(50010; HISConsolidationDebitAccount; Code[20])
        {
            Caption = 'Consolidation debit account';
            DataClassification = CustomerContent;
        }
        field(50011; HISConsolidationCreditAccount; Code[20])
        {
            Caption = 'Consolidation credit account';
            DataClassification = CustomerContent;
        }
        field(50012; HISGroupAccount; Code[20])
        {
            Caption = 'Group account';
            DataClassification = CustomerContent;
        }
        field(50610; HISEffortTypeCode; Code[20])
        {
            Caption = 'Effort Type Code';
            DataClassification = CustomerContent;
            TableRelation = HISEffortType;
        }
    }
}