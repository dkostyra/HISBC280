tableextension 50032 "HISPurch.Inv.Line" extends "Purch. Inv. Line"
{
    fields
    {
        field(50020; "HISGuarantee Statement No."; Code[20])
        {
            Caption = 'Guarantee Statement No.';
            DataClassification = CustomerContent;
            Description = 'HIS317.DAKO';
            TableRelation = "HISGuarantee Statement"."No.";
        }
        field(50021; "HISGuarantee Statement Status"; enum HISGuaranteeStatementStatus)
        {
            FieldClass = FlowField;
            CalcFormula = lookup("HISGuarantee Statement".Status where("No." = field("HISGuarantee Statement No.")));
            Caption = 'Guarantee Statement Status';
            Editable = false;
        }

    }
}
