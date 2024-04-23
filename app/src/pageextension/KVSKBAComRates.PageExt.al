pageextension 50178 HISKVSKBAComRates extends KVSKBAComRates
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