#pragma implicitwith disable
pageextension 50230 "HISKVSPSAJob Team Setup" extends "KVSPSAJob Team Setup"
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
            field("HISResource Group Code"; Rec."HISResource Group Code")
            {
                ApplicationArea = All;
                Description = 'HIS';
            }
            field("HISResource Group Name"; Rec."HISResource Group Name")
            {
                ApplicationArea = All;
                Description = 'HIS';
            }
        }
    }
}

#pragma implicitwith restore
