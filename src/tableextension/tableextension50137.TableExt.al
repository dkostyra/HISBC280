tableextension 50137 HIStableextension50137 extends "KVSPSAJob Team Setup"
{
    // #1..26
    // 
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-11-11  stw     153          Extend Job Status with Lost
    //                         195          New Field 90000 "Job No. Filter" Code20
    // 
    // HIS
    // ________________________________________________________________
    // 001 HIS398  2022-02-23  DAKO   200066745     New Fields "Resource Group Code", "Resource Group Name"
    fields
    {
        modify("Job Status")
        {

            //Unsupported feature: Property Modification (InitValue) on ""Job Status"(Field 21)".

            OptionCaption = 'Planning,Quote,Open,Completed,,,,,Lost';

            //Unsupported feature: Property Modification (OptionString) on ""Job Status"(Field 21)".

            Description = 'PSA006.stw, KVS Extend with Lost, Set to standardoption, change initvalue';
        }
        field(50000; "HISResource Group Code"; Code[20])
        {
            Caption = 'Resource Group Code';
            DataClassification = ToBeClassified;
            TableRelation = "Resource Group"."No.";
        }
        field(50001; "HISResource Group Name"; Text[50])
        {
            CalcFormula = Lookup("Resource Group".Name WHERE("No." = FIELD("HISResource Group Code")));
            Caption = 'Resource Group Name';
            Editable = false;
            FieldClass = FlowField;
        }
        field(90000; "HISJob No. Filter"; Code[20])
        {
            CalcFormula = Lookup("KVSPSAJob Team Setup"."Job No." WHERE("Job No." = FIELD("Job No.")));
            Caption = 'Job No. Filter';
            Description = 'KVS001.stw';
            Editable = false;
            FieldClass = FlowField;
        }
    }
}

