pageextension 50177 HISPurchReturnOrderSubform extends "Purchase Return Order Subform"
{
    layout
    {
        modify("Unit Price (LCY)")
        {
            Editable = false;
        }
        modify("Indirect Cost %")
        {
            Editable = false;
        }
    }
}
