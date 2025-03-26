pageextension 50244 HISSalesList extends "Sales List"
{
    layout
    {
        addafter("KVSPSAJob Description")
        {
            field("HISResponsibility Center"; Rec."Responsibility Center")
            {
                ApplicationArea = All;
                Editable = false;
            }
        }
    }
}
