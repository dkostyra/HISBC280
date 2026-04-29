pageextension 50180 PSAJobPLRoleCenterExt extends KVSPSAProjectManagerRoleCenter
{
    layout
    {
        addlast(rolecenter)
        {
            part("aWF - To-do Activities"; "aWF - To-do Activities")
            {
                ApplicationArea = All;
                Caption = 'aWF To-do Activities';
            }
            part("HIS Audit Cues"; "HISAudit Cues")
            {
                ApplicationArea = All;
                Caption = 'Audits';
            }
        }
    }
}
