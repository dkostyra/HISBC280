pageextension 50070 HISpageextension50070 extends "Recurring General Journal"
{
    // #1..9
    // 
    // 
    // HIS.DAKO  New Field Ext. Document No."
    layout
    {
        addafter("Document No.")
        {
            field("HISExternal Document No."; "External Document No.")
            {
            }
        }
    }
}

