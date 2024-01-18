tableextension 50096 HIStableextension50096 extends "Product Group"
{
    // #1..11
    // 
    // HIS.DAKO: 2021-09-02 New Field "Item Category Description"
    fields
    {
        field(50000; "HISItem Category Description"; Text[100])
        {
            CalcFormula = Lookup ("Item Category".Description WHERE (Code = FIELD ("Item Category Code")));
            Caption = 'Item Category Description';
            Description = 'HIS.DAKO';
            Editable = false;
            FieldClass = FlowField;
        }
    }
}

