tableextension 50107 HIStableextension50107 extends "Purchase Cue"
{
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-11-10  stw     92           New field 50000 "Purchase Quotes" (Integer)
    fields
    {
        field(50000; "HISPurchase Quotes"; Integer)
        {
            AccessByPermission = TableData "Purchase Header" = R;
            CalcFormula = Count ("Purchase Header" WHERE ("Document Type" = CONST (Quote),
                                                         "Responsibility Center" = FIELD ("Responsibility Center Filter")));
            Caption = 'Purchase Quotes';
            Description = 'KVS001.stw';
            Editable = false;
            FieldClass = FlowField;
        }
    }
}

