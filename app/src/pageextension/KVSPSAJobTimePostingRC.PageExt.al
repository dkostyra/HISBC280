pageextension 50175 HISKVSPSAJobTimePostingRC extends "KVSPSAJob Time Activities"
{

    actions
    {
        addfirst(Processing)
        {
            action(HISChangeRepsonsibility)
            {
                image = Responsibility;
                Caption = 'Change Responsibility Center';
                ApplicationArea = All;

                trigger OnAction()
                var
                    HISUserSetupResponsibilityMgt: codeunit HISUserSetupResponsibilityMgt;
                begin
                    HISUserSetupResponsibilityMgt.ChangeResponsibilty();
                end;
            }
        }
    }
}