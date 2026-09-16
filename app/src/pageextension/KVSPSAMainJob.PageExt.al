pageextension 50325 "HISKVSPSAMain Job" extends "KVSPSAMain Job"
{
    layout
    {
        addafter(PersonResponsible)
        {
            field("HISExpected total order value"; Rec."Expected total order value")
            {
                ApplicationArea = All;
                ToolTip = 'Displays the expected total order value.';
            }
        }
    }
}
