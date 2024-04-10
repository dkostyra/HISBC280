pageextension 50177 "HISPurch. Return Order Subform" extends "Purchase Return Order Subform"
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

