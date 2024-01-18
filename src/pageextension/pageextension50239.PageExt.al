pageextension 50239 HISpageextension50239 extends "HR Cockpit"
{
    // #1..13
    // 
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-11-25  stw     59           Effort Type Inserted
    layout
    {
        addafter("Employee Creation UserID")
        {
            field("HISEffort Type Code"; "Effort Type Code")
            {
                Description = 'KVS New';
                Visible = false;
            }
        }
    }
}

