#pragma implicitwith disable
pageextension 50221 "HISKVSPSA Job Account Entries" extends "KVSPSA Job Account Entries"
{
    // #1..18
    //
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-11-26  stw     54           Add New Fields for Addition
    layout
    {
        addafter("Total Price")
        {
            field("HISOverhead Level 1 (LCY)"; Rec."HISOverhead Level 1 (LCY)")
            {
                ApplicationArea = All;
                Description = 'KVS New';
            }
            field("HISOverhead Level 2 (LCY)"; Rec."HISOverhead Level 2 (LCY)")
            {
                ApplicationArea = All;
                Description = 'KVS New';
            }
            field("HISAdministrationOverhead(LCY)"; Rec."HISAdministrationOverhead(LCY)")
            {
                ApplicationArea = All;
                Description = 'KVS New';
            }
            field("HISSales Overhead (LCY)"; Rec."HISSales Overhead (LCY)")
            {
                ApplicationArea = All;
                Description = 'KVS New';
            }
            field("HISRisk Overhead (LCY)"; Rec."HISRisk Overhead (LCY)")
            {
                ApplicationArea = All;
                Description = 'KVS New';
            }
            field("HISInterest Overhead (LCY)"; Rec."HISInterest Overhead (LCY)")
            {
                ApplicationArea = All;
                Description = 'KVS New';
            }
            field("HISTotalCostwithOverhead (LCY)"; Rec."HISTotalCostwithOverhead (LCY)")
            {
                ApplicationArea = All;
                Description = 'KVS New';
            }
        }
    }
}

#pragma implicitwith restore
