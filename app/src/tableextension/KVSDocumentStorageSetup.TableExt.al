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
        field(50002; "HISKVSTag for Document Type"; Code[20])
        {
            Caption = 'Tag for Document Type';
            TableRelation = KVSDMSArchivingTagCode.Code;
            DataClassification = CustomerContent;
        }
        field(50003; "HIS Doc. Type Selection List"; Code[20])
        {
            Caption = 'Document Type Selection List';
            TableRelation = KVSDMSSelectionList;
            DataClassification = CustomerContent;
            trigger OnValidate()
            begin
                if Rec."HIS Doc. Type Selection List" <> xRec."HIS Doc. Type Selection List" then
                    Rec."HIS Sel. List Ent. Contr." := 0;
            end;
        }
        field(50004; "HIS Sel. List Ent. Contr."; Integer)
        {
            Caption = 'Selection List Entry Contract';
            TableRelation = KVSDMSSelectionListEntry."Line No."
                where("Selection List Code" = field("HIS Doc. Type Selection List"));
            DataClassification = CustomerContent;
            trigger OnValidate()
            begin
                Rec.TestField("HIS Doc. Type Selection List");
            end;
        }
        field(50005; "HIS Sel. List Ent. Contr. Name"; Text[100])
        {
            Caption = 'Selection List Entry Contract Name';
            FieldClass = FlowField;
            Editable = false;
            CalcFormula = lookup(KVSDMSSelectionListEntry.Name
                where("Selection List Code" = field("HIS Doc. Type Selection List"),
                      "Line No." = field("HIS Sel. List Ent. Contr.")));
        }
        field(50006; "HISKVSTag for Advance No"; Code[20])
        {
            Caption = 'Tag for Advance No.';
            TableRelation = KVSDMSArchivingTagCode."DMS Field Code";
            DataClassification = CustomerContent;
        }
    }
}
