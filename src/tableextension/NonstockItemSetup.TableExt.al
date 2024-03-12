tableextension 50095 "HISNonstock Item Setup" extends "Nonstock Item Setup"
{
    fields
    {
        field(50000; "HISItem Nos."; Code[20])
        {
            Caption = 'Item Nos.';
            DataClassification = CustomerContent;
            Description = 'HIS New';
            TableRelation = "No. Series";
        }
    }
}
