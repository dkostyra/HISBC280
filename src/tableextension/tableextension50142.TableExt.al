tableextension 50142 "HISKVSPSAHR Cockpit Setup" extends "KVSPSAHR Cockpit Setup"
{
    // #1..17
    //
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-11-11  stw     59           Effort Type Inserted
    //                         208          Add "Use No. from Employee" - For Res/ for Vendor
    fields
    {
        field(50000; HISUseNofromEmployeeVendor; Boolean)
        {
            Caption = 'Use No. from Employee for Vendor';
            DataClassification = CustomerContent;
            Description = 'KVS001.stw';
        }
        field(50001; "HISUse No. from Employee/Res."; Boolean)
        {
            Caption = 'Use No. from Employee for Resource';
            DataClassification = CustomerContent;
            Description = 'KVS001.stw';
        }
        field(50610; "HISDefault Effort Type Code"; Code[20])
        {
            Caption = 'Default Effort Type Code';
            DataClassification = CustomerContent;
            Description = 'KVS001.stw';
            TableRelation = "HISEffort Type";
        }
    }
}
