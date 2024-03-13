pageextension 50276 HISpageextension50276 extends KVSKBAValidCommisionRates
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
