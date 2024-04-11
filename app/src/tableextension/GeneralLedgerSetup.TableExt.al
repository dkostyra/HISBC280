tableextension 50021 "HISGeneral Ledger Setup" extends "General Ledger Setup"
{
    fields
    {
        field(50000; "Don't Update Doc. Date Auto."; Boolean)
        {
            Caption = 'Don''t update Document Date automatically';
            DataClassification = CustomerContent;

        }
        field(50010; "HISGuarantee Statement Nos."; Code[20])
        {
            Caption = 'Guarantee Statement Nos.';
            DataClassification = CustomerContent;
            TableRelation = "No. Series";
        }
        field(50011; "HISGuarantor Nos."; Code[20])
        {
            Caption = 'Guarantor Nos.';
            DataClassification = CustomerContent;
            TableRelation = "No. Series";
        }
        field(50012; "HISEquipment Nos."; Code[10])
        {
            Caption = 'Equipment No. Series';
            DataClassification = CustomerContent;
            TableRelation = "No. Series";
        }
    }
}
