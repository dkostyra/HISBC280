tableextension 50025 "HISSales Invoice Header" extends "Sales Invoice Header"
{
    fields
    {
        field(50010; "HISCompany Contact No."; Code[20])
        {
            Caption = 'Company Contact No.';
            DataClassification = CustomerContent;
            Description = 'HIS468';
        }
        field(50011; "HISCompany Location Code"; Code[20])
        {
            Caption = 'Company Location Code';
            DataClassification = CustomerContent;
            Description = 'HIS.DAKO';
            TableRelation = "HISCompany Location".Code;
        }

        field(95001; "HISDocument Archived"; Boolean)
        {
            Caption = 'Document Archived';
            DataClassification = CustomerContent;
            Description = 'ECM';
        }
    }
    keys
    {
        key(HISKey1; "HISDocument Archived") { }
        //key(HISKey2; "KVSPSAJob No."){} TODO - Check with Later Versions 24.0
    }
}
