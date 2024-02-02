tableextension 50032 HIStableextension50032 extends "Purch. Inv. Line"
{
    // #1..148
    // 
    // 
    // ---------------------------------------------------------------
    // KUMAVISION AG
    // ---------------------------------------------------------------
    // No. Update  Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-11-05  stw     195          New Field 90000 "Job No. Filter" Code20
    // 
    // ---------------------------------------------------------------
    // HÖRMANN INFORMATIONSSYSTEME GmbH
    // ---------------------------------------------------------------
    // No. Update  Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 HIS216  2021-02-26  DAKO    200046442    Fieldlength of "Vendor Item No."
    // 002 HIS317  2021-09-02  DAKO    00053195     New Fields "Guarantee Statement No.", "Guarantee Statement Status"
    fields
    {
        modify("Vendor Item No.")
        {

            //Unsupported feature: Property Modification (Data type) on ""Vendor Item No."(Field 70)".

            Description = 'HIS: Length increased';
        }

        //Unsupported feature: Property Modification (Data type) on ""Efficiency Resource Name"(Field 5026213)".

        field(50020; "HISGuarantee Statement No."; Code[20])
        {
            Caption = 'Guarantee Statement No.';
            DataClassification = CustomerContent;
            Description = 'HIS317.DAKO';
            TableRelation = "HISGuarantee Statement"."No.";
        }
        field(50021; "HISGuarantee Statement Status"; Option)
        {
            CalcFormula = Lookup("HISGuarantee Statement".Status WHERE("No." = FIELD("HISGuarantee Statement No.")));
            Caption = 'Guarantee Statement Status';
            Description = 'HIS317.DAKO';
            Editable = false;
            FieldClass = FlowField;
            OptionCaption = ' ,not yet applied,requested,in the house (charged),Sent via courier,at the customer (charged),reclaimed,returned (discharged)';
            OptionMembers = " ","not yet applied",requested,"in the house (charged)","Sent via courier","at the customer (charged)",reclaimed,"returned (discharged)";
        }
        field(90000; "HISJob No. Filter"; Code[10])
        {
            CalcFormula = Lookup("Purch. Inv. Line"."Job No." WHERE("Job No." = FIELD("Job No.")));
            Caption = 'Job No. Filter';
            Description = 'KVS001.stw';
            Editable = false;
            FieldClass = FlowField;
        }
    }
}

