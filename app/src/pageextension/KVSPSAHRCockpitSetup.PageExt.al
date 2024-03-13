pageextension 50237 "HISKVSPSAHR Cockpit Setup" extends "KVSPSAHR Cockpit Setup"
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
        addafter("No. Series Resource")
        {
            field(HISUseNofromEmployeeVendor; Rec.HISUseNofromEmployeeVendor)
            {
                ApplicationArea = All;
                Description = 'KVS New';
            }
            field("HISUse No. from Employee/Res."; Rec."HISUse No. from Employee/Res.")
            {
                ApplicationArea = All;
                Description = 'KVS New';
            }
        }
        addafter(ResPricesMandatory)
        {
            field("HISDefault Effort Type Code"; Rec."HISDefault Effort Type Code")
            {
                ApplicationArea = All;
                Description = 'KVS New';
            }
        }
    }
}
