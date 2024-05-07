pageextension 50175 HISKVSPSAJobTimePostingRC extends "KVSPSAJob Time Activities"
{
    actions
    {
        addfirst(Processing)
        {
            action(HISChangeRepsonsibility)
            {
                ApplicationArea = All;
                Caption = 'Change Responsibility Center';
                Image = Responsibility;

                trigger OnAction()
                var
                    HISUserSetupResponsibilityMgt: Codeunit HISUserSetupResponsibilityMgt;
                begin
                    HISUserSetupResponsibilityMgt.ChangeResponsibilty();
                end;
            }
        }
    }
}