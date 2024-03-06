#pragma implicitwith disable
/*
pageextension 50622 "HISaWF - Time of Absence" extends "aWF - Time of Absence"
{
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-11-23  stw     1116         Show field "Replacement by"
    layout
    {
        addafter("Changed At")
        {
            // ToDo : awf New Fields

            field("HISReplacement by"; Rec."HISReplacement by")
            {
                ApplicationArea = All;
                Description = 'KVS New';
            }
            field("HISManually Changed"; Rec."HISManually Changed")
            {
                ApplicationArea = All;
                Description = 'KVS New';
            }
        }
    }
}

#pragma implicitwith restore
*/