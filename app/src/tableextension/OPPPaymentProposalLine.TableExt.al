tableextension 50392 HISOPPPaymentProposalLine extends "OPP Payment Proposal Line"
{
    fields
    {
        field(50000; "HISGuarantee Statement No."; Code[20])
        {
            CalcFormula = max("Purch. Inv. Line"."HISGuarantee Statement No." where("Document No." = field("Applies-to Doc. No.")));
            Caption = 'Guarantee Statement No.';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50001; "HISGuarantee Statement Status"; Enum HISGuaranteeStatementStatus)
        {
            CalcFormula = lookup("HISGuarantee Statement".Status where("No." = field("HISGuarantee Statement No.")));
            Caption = 'Guarantee Statement Status';
            Editable = false;
            FieldClass = FlowField;
        }
    }
}
