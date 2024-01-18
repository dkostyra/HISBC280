pageextension 50184 HISpageextension50184 extends "Chart of Job Accounts"
{
    // #1..15
    // 
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-11-29  stw     74           new field: 50000 "Amt. Rcd. Not Inv. (LCY)"
    layout
    {
        addafter("Commitment (LCY)")
        {
            field("HISAmt. Rcd. Not Inv. (LCY)"; "Amt. Rcd. Not Inv. (LCY)")
            {
                Description = 'KVS New';
            }
        }
    }
}

