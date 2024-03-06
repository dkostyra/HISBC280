/*
// ToDo : Missing Page PSA Work-Hour Template"
pageextension 50222 "HISPSA Work-Hour Templates" extends "PSA Work-Hour Templates"
{
    // #1..13
    //
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-11-26  stw     85           Show new Fields "Default Start/End Time ZDE"
    layout
    {
        addafter("Default Break Time")
        {
            field("HISDefault Start Time ZDE"; "Default Start Time ZDE")
            {
                Description = 'KVS new';
            }
            field("HISDefault End Time ZDE"; "Default End Time ZDE")
            {
                Description = 'KVS New';
            }
        }
    }
}

*/