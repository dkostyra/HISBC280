pageextension 50237 HISpageextension50237 extends "HR Cockpit Setup"
{
    // #1..14
    // 
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-11-25  stw     59           Effort Type Inserted
    //                         208          Add "Use No. from Employee" for Res/For Vendor
    layout
    {
        addafter("No. Series Vendor")
        {
            field("HISUse No. from Employee/Vendor"; "Use No. from Employee/Vendor")
            {
                Description = 'KVS New';
            }
            field("HISUse No. from Employee/Res."; "Use No. from Employee/Res.")
            {
                Description = 'KVS New';
            }
        }
        addafter("Res. Prices Mandatory")
        {
            field("HISDefault Effort Type Code"; "Default Effort Type Code")
            {
                Description = 'KVS New';
            }
        }
    }
}

