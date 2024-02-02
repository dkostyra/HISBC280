tableextension 50392 HIStableextension50392 extends "OPP Payment Proposal Line"
{
    // #1..13
    // 
    // ---------------------------------------------------------------
    // HÖRMANN INFORMATIONSSYSTEME GmbH
    // ---------------------------------------------------------------
    // No. Update  Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 HIS333  2021-09-21  DAKO    HIS333       New Fields "Guarantee Statement No.", "Guarantee Statement Status"
    fields
    {
        field(50000; "HISGuarantee Statement No."; Code[20])
        {
            CalcFormula = Max("Purch. Inv. Line"."HISGuarantee Statement No." WHERE("Document No." = FIELD("Applies-to Doc. No.")));
            Caption = 'Guarantee Statement No.';
            Description = 'HIS.DAKO';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50001; "HISGuarantee Statement Status"; Option)
        {
            CalcFormula = Lookup("HISGuarantee Statement".Status WHERE("No." = FIELD("HISGuarantee Statement No.")));
            Caption = 'Guarantee Statement Status';
            Description = 'HIS.DAKO';
            Editable = false;
            FieldClass = FlowField;
            OptionCaption = ' ,not yet applied,requested,in the house (charged),Sent via courier,at the customer (charged),reclaimed,returned (discharged)';
            OptionMembers = " ","not yet applied",requested,"in the house (charged)","Sent via courier","at the customer (charged)",reclaimed,"returned (discharged)";
        }
    }
}

