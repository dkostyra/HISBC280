tableextension 50137 "HISKVSPSAJob Team Setup" extends "KVSPSAJob Team Setup"
{
    fields
    {

        field(50000; "HISResource Group Code"; Code[20])
        {
            Caption = 'Resource Group Code';
            DataClassification = CustomerContent;
            TableRelation = "Resource Group"."No.";
        }
        field(50001; "HISResource Group Name"; Text[50])
        {
            CalcFormula = lookup("Resource Group".Name where("No." = field("HISResource Group Code")));
            Caption = 'Resource Group Name';
            Editable = false;
            FieldClass = FlowField;
        }

    }
}
