pageextension 50115 HISpageextension50115 extends "Salesperson/Purchaser Card"
{
    // #1..23
    // 
    // HIS
    // ---
    // 001 2022-05-17  DAKO  Merge New Fields "ReleaseLimit Code", "HISRelease Limit Amount"
    layout
    {
        addafter("Assigned contact no.")
        {
            field("HISRelease Limit Code"; "HISRelease Limit Code")
            {
                Description = 'HIS';
            }
            field("HISRelease Limit Amount"; "HISRelease Limit Amount")
            {
                Description = 'HIS';
            }
        }
    }
}

