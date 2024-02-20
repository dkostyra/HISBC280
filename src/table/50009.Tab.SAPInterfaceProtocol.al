table 50009 "HISSAP Interface Protocol"
{
    Caption = 'SAP Schnittstellenprotokoll';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Entry No."; Integer)
        {
            AutoIncrement = true;
            Caption = 'Entry No.';
        }
        field(2; "Date"; Date)
        {
            Caption = 'Date';
        }
        field(3; "Time"; Time)
        {
            Caption = 'Time';
        }
        field(4; "User ID"; Code[50])
        {
            Caption = 'User ID';
            DataClassification = EndUserIdentifiableInformation;
            TableRelation = User."User Name";
            //This property is currently not supported
            //TestTableRelation = false;
            ValidateTableRelation = false;
        }
        field(5; "Interface"; Code[20])
        {
            Caption = 'Interface';
        }
        field(6; Direction; Option)
        {
            Caption = 'Direction';
            OptionCaption = 'Eingehend,Ausgehend';
            OptionMembers = Incoming,Outgoing;
        }
        field(7; Type; Option)
        {
            Caption = 'Type';
            OptionCaption = 'Kommunikation,Verarbeitung';
            OptionMembers = Communication,Processing;
        }
        field(8; Description; Text[250])
        {
            Caption = 'Description';
        }
        field(9; "Transaction No."; Integer)
        {
            Caption = 'Transaction No.';
        }
    }

    keys
    {
        key(Key1; "Entry No.")
        {
            Clustered = true;
        }
    }
}
