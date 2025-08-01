tableextension 50023 "HISSales Shipment Header" extends "Sales Shipment Header"
{
    fields
    {
        field(50011; "HISCompany Location Code"; Code[20])
        {
            Caption = 'Company Location Code';
            DataClassification = CustomerContent;
            Description = 'HIS.DAKO';
            TableRelation = "HISCompany Location".Code;
        }
        field(50023; "HISShipping Contact"; text[30])
        {
            Caption = 'Shipping Contact ';
            DataClassification = CustomerContent;
        }
        field(95001; "HISDocument Archived"; Boolean)
        {
            Caption = 'Document Archived';
            DataClassification = CustomerContent;
            Description = 'ECM';
            Editable = false;
        }
    }
    keys
    {
        key(HISKey1; "HISDocument Archived") { }
    }
}