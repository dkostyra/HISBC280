tableextension 50071 "HISKVSDocumentStorageSetup" extends "KVSDMSDocumentStorageSetup"
{
    fields
    {
        field(50000; "HISSearch Def. Adv. Contr."; Code[20])
        {
            Caption = 'Search Definition Advance Contract';
            DataClassification = CustomerContent;
            TableRelation = KVSDMSDocSearchDefinition.Code;
        }
        field(50001; "HISStorage Def. Adv. Contr."; Code[20])
        {
            Caption = 'Storage Definition Advance Contract';
            DataClassification = CustomerContent;
            TableRelation = KVSDMSStorageDefinition.Code;
        }
    }
}
