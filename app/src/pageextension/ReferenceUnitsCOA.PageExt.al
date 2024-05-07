pageextension 50158 HISReferenceUnitsCOA extends "Reference Units COA"
{
    actions
    {
        addlast("&Reference Unit")
        {
            action(HISPostingSetup)
            {
                ApplicationArea = All;
                Caption = 'Posting Setup';
                Image = Setup;
                RunObject = page "HISRef. Unit Posting Setup";
                RunPageLink = "Reference Unit Code" = field(Code);
            }
        }
        addfirst(Promoted)
        {
            actionref(HISPostingSetupPromoted; HISPostingSetup) { }
        }
    }
}