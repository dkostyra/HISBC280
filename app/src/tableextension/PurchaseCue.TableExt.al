tableextension 50107 "HISPurchase Cue" extends "Purchase Cue"
{
    fields
    {
        field(50000; "HISPurchase Quotes"; Integer)
        {
            AccessByPermission = tabledata "Purchase Header" = R;
            CalcFormula = count("Purchase Header" where("Document Type" = const(Quote),
                                                         "Responsibility Center" = field("Responsibility Center Filter")));
            Caption = 'Purchase Quotes';

            Editable = false;
            FieldClass = FlowField;
        }
    }
}
