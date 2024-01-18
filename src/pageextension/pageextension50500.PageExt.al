pageextension 50500 HISpageextension50500 extends "DimensionGroupSub/TM"
{
    layout
    {
        modify(DimensionCode)
        {
            ApplicationArea = All;
        }
        modify(DimensionValue)
        {
            ApplicationArea = All;
        }
        modify(DimensionValueDescription)
        {
            ApplicationArea = All;
        }
    }
}

