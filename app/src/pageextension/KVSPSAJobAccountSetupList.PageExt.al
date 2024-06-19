pageextension 50176 HISKVSPSAJobAccountSetupList extends KVSPSAJobAccountSetupList
{
    layout
    {
        addafter(WorkPackageDescription)
        {
            field(HISDimCodeResponsibilityCent; Rec.HISDimCodeResponsibilityCent)
            {
                ApplicationArea = All;
            }
        }
    }
}
