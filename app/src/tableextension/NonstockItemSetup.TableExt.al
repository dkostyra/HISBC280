tableextension 50095 HISNonstockItemSetup extends "Nonstock Item Setup"
{
    fields
    {
        field(50000; "HISItem Nos."; Code[20])
        {
            Caption = 'Item Nos.';
            DataClassification = CustomerContent;
            TableRelation = "No. Series";
        }
    }
}
