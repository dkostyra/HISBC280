pageextension 50252 HISpageextension50252 extends "Job Time Activities"
{
    // #1..26
    // 
    // HIS.DAKO:
    // New CueGroup Action "Change Responsibility"

    //Unsupported feature: Property Insertion (Permissions) on ""Job Time Activities"(Page 5026247)".

    actions
    {
        modify("TimePosting(Control 5025859).JobTimeJournal")
        {
            Description = 'PSA004.stw Changed, HIS Moved position';
        }
        moveafter(; "TimePosting(Control 5025859).""ZDE Card""")
    }

    var
        HISNoUserSetupErr: Label 'User Setup for %1 does not exist.';
        HISNoRespCentersMsg: Label 'No Responsibility Centers assigned to your user.';

        //Unsupported feature: Insertion (ActionCollection) on "TimePosting(Control 5025859)".

}

