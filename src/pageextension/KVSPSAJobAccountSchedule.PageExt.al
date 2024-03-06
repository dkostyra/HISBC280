#pragma implicitwith disable
pageextension 50182 "HISKVSPSAJob Account Schedule" extends "KVSPSAJob Account Schedule"
{
    // #1..16
    //
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-11-29  stw     54           New Field Addition Type
    //
    // ---------------------------------------------------------------
    // HÖRMANN INFORMATIONSSYSTEME GmbH
    // ---------------------------------------------------------------
    // No. Update  Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 HIS033  2020-01-02  DAKO                 New Field "Include in Project Control"
    layout
    {
        addafter("Schedule Type")
        {
            field("HISAddition Type"; Rec."HISAddition Type")
            {
                ApplicationArea = All;
                Description = 'KVS New';
            }

            field("HISInclude in Project Control"; Rec."HISInclude in Project Control")
            {
                ApplicationArea = All;
                Description = 'HIS New';
            }
        }
    }
}

#pragma implicitwith restore
