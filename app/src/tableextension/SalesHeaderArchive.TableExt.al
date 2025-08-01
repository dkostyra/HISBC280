tableextension 50083 "HISSales Header Archive" extends "Sales Header Archive"
{
    fields
    {
        field(50000; "HISFinish Entry"; Boolean)
        {
            Caption = 'Finish Entry';
            DataClassification = CustomerContent;
        }
        field(50010; "HISCompany Contact No."; Code[20])
        {
            Caption = 'Company Contact No.';
            DataClassification = CustomerContent;
        }
        field(50011; "HISCompany Location Code"; Code[20])
        {
            Caption = 'Company Location Code';
            DataClassification = CustomerContent;
            TableRelation = "HISCompany Location".Code;
        }
        field(50023; "HISShipping Contact"; text[100])
        {
            Caption = 'Shipping Contact ';
            DataClassification = CustomerContent;
        }
        field(95000; "HISUnpDocument to archive ECM"; Boolean)
        {
            Caption = 'Unp. Document to archive in ECM';
            DataClassification = CustomerContent;
        }
    }
}
