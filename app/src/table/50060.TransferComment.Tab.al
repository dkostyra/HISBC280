table 50060 "HISTransfer Comment"
{
    Caption = 'Transfer Comment';
    DataClassification = ToBeClassified;

    fields
    {
        field(1; "Document No."; Code[20])
        {
            Caption = 'Document No.';
            TableRelation = "Transfer Header";
        }
        field(2; "Document Line No."; Integer)
        {
            Caption = 'Document Line No.';
            TableRelation = "Transfer Line"."Line No." WHERE("Document No." = FIELD("Document No."));
        }
        field(3; "Line No."; Integer)
        {
            Caption = 'Line No.';
        }
        field(4; Comment; Text[100])
        {
            Caption = 'Comment';
        }
        field(5; Position; Option)
        {
            Caption = 'Position';
            OptionMembers = Before,After;
            OptionCaption = 'Vortext,Nachtext';
        }
    }

    keys
    {
        key(PK; "Document No.", "Document Line No.", "Line No.") { Clustered = true; }
    }
}
