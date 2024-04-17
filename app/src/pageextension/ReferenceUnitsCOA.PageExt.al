pageextension 50158 HISReferenceUnitsCOA extends "Reference Units COA"
{
    actions
    {
        addlast("&Reference Unit")
        {
            action(HISPostingSetup)
            {
                Caption = 'Posting Setup';
                RunObject = page "HISRef. Unit Posting Setup";
                RunPageLink = "Reference Unit Code" = field(Code);
                Image = Setup;
                ApplicationArea = All;
            }
        }

        addfirst(Promoted)
        {
            actionref(HISPostingSetupPromoted; HISPostingSetup) { }
        }
    }
}