tableextension 50130 "HISKVSPSAJobAccount" extends "KVSPSAJob Account"
{
    fields
    {
        field(50000; "HISAmt. Rcd. Not Inv. (LCY)"; Decimal)
        {
            CalcFormula = sum("Purchase Line"."A. Rcd. Not Inv. Ex. VAT (LCY)" where(
                "Document Type" = const(Order),
                "KVSPSAJob Account No." = field("No."),
                "KVSPSAJob Account No." = field(filter(Totaling)),
                "Job No." = field("Job Filter"),
                "Shortcut Dimension 1 Code" = field("Global Dimension 1 Filter"),
                "Shortcut Dimension 2 Code" = field("Global Dimension 2 Filter"),
                "Planned Receipt Date" = field("Date Filter")));
            Caption = 'Amount Received Not Invoiced (LCY)';
            Editable = false;
            FieldClass = FlowField;
        }
    }
}
