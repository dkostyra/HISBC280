pageextension 50230 HISpageextension50230 extends "KVSPSAJob Team Setup"
{
    // #1..15
    // 
    // HIS
    // _________________________________________________________________
    // 001  2022-02-23  DAKO  200066745   New Fields "Resource Group Code", "Resource Group Name"
    layout
    {
        addafter(JobTitle)
        {
            field("HISResource Group Code"; "HISResource Group Code")
            {
                Description = 'HIS';
            }
            field("HISResource Group Name"; "HISResource Group Name")
            {
                Description = 'HIS';
            }
        }
    }
}

