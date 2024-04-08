pageextension 50276 HISKVSKBAValidCommisionRates extends KVSKBAValidCommisionRates
{
    layout
    {
        addafter("Salesperson Code")
        {
            field("HISJob Commission"; Rec."HISJob Commission")
            {
                ApplicationArea = All;
            }
        }
    }
}
