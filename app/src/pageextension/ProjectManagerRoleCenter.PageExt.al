pageextension 50206 HISProjectManagerRoleCenter extends "Project Manager Role Center"
{
    actions
    {
        addafter(Jobs)
        {
            action(HISLost)
            {
                ApplicationArea = All;
                Caption = 'Lost';

                RunObject = page "Job List";
                RunPageView = WHERE(HISLost = const(true));
            }
        }
    }
}
