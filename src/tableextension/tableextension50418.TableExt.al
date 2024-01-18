tableextension 50418 HIStableextension50418 extends "ES Company"
{
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-11-16  stw     709          Change Table Caption (Unique Captions)
    Caption = 'Company (ES)';
    Description = 'KVS TableCaption Unique';
    fields
    {
        modify(Name)
        {
            Caption = 'Name';
        }
        modify("Windows Access Controls")
        {
            Caption = 'User Access Controls';
        }
        modify("Company Groups")
        {
            Caption = 'Company Groups';
        }
    }
}

