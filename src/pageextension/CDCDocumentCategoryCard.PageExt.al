#pragma implicitwith disable
pageextension 50637 "HISCDC Document Category Card" extends "CDC Document Category Card"
{
    // ---------------------------------------------------------------
    // KUMAVISION AG
    // ---------------------------------------------------------------
    // No. Date        Dev  ToDo         Description
    // ---------------------------------------------------------------
    // 001 2022-02-14  psc  HOER46-5     Field added: 50000 - 50001
    layout
    {
        addafter(Description)
        {
            field("HISDocument Type"; Rec."HISDocument Type")
            {
                ApplicationArea = All;
                Description = 'KVS';
            }
            field("HISFieldmapping for ECM"; Rec."HISFieldmapping for ECM")
            {
                ApplicationArea = All;
                Description = 'KVS';
            }
        }
    }
}

#pragma implicitwith restore
