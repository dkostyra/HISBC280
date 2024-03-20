pageextension 50172 HISProjectAccountSetup extends "Project Account Setup COA"
{
    layout
    {
        addlast(content)
        {
            group(HIS)
            {
                Caption = 'Hörmann', Locked = true;

                field(HISDimCodeResponsibilityCent; Rec.HISDimCodeResponsibilityCent)
                {
                    ApplicationArea = All;
                }
            }
        }
    }
}