pageextension 50173 HISpageextension50173 extends "Cost Acc. Dimension Values"
{
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-11-29  stw     1015         show field: "Admin. Project Code"
    layout
    {
        addafter("Reference Unit Code")
        {
            field("HISAdmin. Project Code"; "Admin. Project Code")
            {
                Description = 'KVS New';
            }
        }
    }
}

