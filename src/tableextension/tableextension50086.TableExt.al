tableextension 50086 HIStableextension50086 extends "Purchase Line Archive"
{
    // #1..122
    //
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-11-09  stw     195          New Field 90000 "Job No. Filter" Code20
    //
    // ---------------------------------------------------------------
    // HÖRMANN INFORMATIONSTECHNIK GmbH
    // ---------------------------------------------------------------
    // No. Update  Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 HIS244  2021-04-29  DAKO   HIS244       Fieldlength Vendor Item No. from 20->30
    // 002 HIS317  2021-09-02  DAKO   200053195    New Fields "Guarantee Statement No.", "Guarantee Statement Status"
    fields
    {
        modify("Vendor Item No.")
        {
            //Unsupported feature: Property Modification (Data type) on ""Vendor Item No."(Field 70)".

            Description = 'HIS Length increased';
        }
        field(50020; "HISGuarantee Statement No."; Code[20])
        {
            Caption = 'Guarantee Statement No.';
            DataClassification = CustomerContent;
            Description = 'HIS317.DAKO';
            TableRelation = "HISGuarantee Statement"."No.";
        }
        field(50021; "HISGuarantee Statement Status"; Option)
        {
            CalcFormula = lookup("HISGuarantee Statement".Status where("No." = field("HISGuarantee Statement No.")));
            Caption = 'Guarantee Statement Status';
            Description = 'HIS317.DAKO';
            Editable = false;
            FieldClass = FlowField;
            OptionCaption = ' ,not yet applied,requested,in the house (charged),Sent via courier,at the customer (charged),reclaimed,returned (discharged)';
            OptionMembers = " ","not yet applied",requested,"in the house (charged)","Sent via courier","at the customer (charged)",reclaimed,"returned (discharged)";
        }
        field(90000; "HISJob No. Filter"; Code[20])
        {
            CalcFormula = lookup("Purchase Line Archive"."Job No." where("Job No." = field("Job No.")));
            Caption = 'Job No. Filter';
            Description = 'KVS001.stw';
            Editable = false;
            FieldClass = FlowField;
        }
    }
}
