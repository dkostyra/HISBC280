tableextension 50392 "HISOPP Payment Proposal Line" extends "OPP Payment Proposal Line"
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
            CalcFormula = max("Purch. Inv. Line"."HISGuarantee Statement No." where("Document No." = field("Applies-to Doc. No.")));
            Caption = 'Guarantee Statement No.';
            Description = 'HIS.DAKO';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50001; "HISGuarantee Statement Status"; Option)
        {
            CalcFormula = lookup("HISGuarantee Statement".Status where("No." = field("HISGuarantee Statement No.")));
            Caption = 'Guarantee Statement Status';
            Description = 'HIS.DAKO';
            Editable = false;
            FieldClass = FlowField;
            OptionCaption = ' ,not yet applied,requested,in the house (charged),Sent via courier,at the customer (charged),reclaimed,returned (discharged)';
            OptionMembers = " ","not yet applied",requested,"in the house (charged)","Sent via courier","at the customer (charged)",reclaimed,"returned (discharged)";
        }
    }
}
