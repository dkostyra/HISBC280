tableextension 50071 "KVSDocumentStorageSetup" extends "KVSDMSDocumentStorageSetup"
{
    fields
    {
        field(50000; "HISSearch Def. Adv. Contr."; Code[20])
        {
            Caption = 'Search Definition Advance Contract';
            DataClassification = CustomerContent;
            TableRelation = KVSDMSDocSearchDefinition.Code;
        }
    }
}
