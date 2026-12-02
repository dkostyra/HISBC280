table 56320 "HISIncoming Invoice Buffer"
{
    Caption = 'Incoming Invoice Buffer';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Entry No."; Integer)
        {
            Caption = 'Lfd.-Nr.';
            AutoIncrement = true;
        }
        field(2; "Invoice ID"; Code[50])
        {
            Caption = 'ID der Eingangsrechnung';
        }
        field(3; "Vendor No."; Code[20])
        {
            Caption = 'Kreditorennummer';
            TableRelation = Vendor."No.";
            ValidateTableRelation = false;
        }
        field(4; "Address Code"; Code[20])
        {
            Caption = 'Adresskürzel';
        }
        field(5; "Invoice No."; Code[50])
        {
            Caption = 'Rechnungsnummer';
        }
        field(6; "Invoice Date"; Date)
        {
            Caption = 'Rechnungsdatum';
        }
        field(7; Description; Text[100])
        {
            Caption = 'Bezeichnung';
        }
        field(8; "G/L Account No."; Code[20])
        {
            Caption = 'Sachkonto';
            TableRelation = "G/L Account"."No.";
            ValidateTableRelation = false;
        }
        field(9; "Posting Amount"; Decimal)
        {
            Caption = 'Buchungsbetrag';
        }
        field(10; "Transaction Reference"; Code[50])
        {
            Caption = 'Vorgangsbezug';
        }
        field(11; "Created At"; DateTime)
        {
            Caption = 'Erstellt am';
            Editable = false;
        }
    }

    keys
    {
        key(PK; "Entry No.")
        {
            Clustered = true;
        }
        key(InvoiceID; "Invoice ID") { }
    }

    trigger OnInsert()
    begin
        "Created At" := CurrentDateTime;
    end;
}
