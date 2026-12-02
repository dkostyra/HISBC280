pageextension 50020 HISGSGHandymanAddinSettings extends "GSG Handyman Add-in Settings"
{
    layout
    {
        addafter(Group_Settings)
        {
            group(Hörmann)
            {
                Caption = 'Hörmann', Locked = true;
                field(HISWorkTypeBrake; Rec.HISWorkTypeBrake)
                {
                    ApplicationArea = All;
                }
                field(HISWorkTypeWorkingTime; Rec.HISWorkTypeWorkingTime)
                {
                    ApplicationArea = All;
                }
                field(HISWorkTypeTravelTime; Rec.HISWorkTypeTravelTime)
                {
                    ApplicationArea = All;
                }
                field(HISWorkTypeTravelKilometer; Rec.HISWorkTypeTravelKilometer)
                {
                    ApplicationArea = All;
                }
                field(HISJobTimeJnlTemplateName; Rec.HISJobTimeJnlTemplateName)
                {
                    ApplicationArea = All;
                }
                field(HISJobTypeRepair; Rec.HISJobTypeRepair)
                {
                    ApplicationArea = All;
                }
                field(HISWorkPackageUnprodHours; Rec.HISWorkPackageUnprodHours)
                {
                    ApplicationArea = All;
                }
                field(HISCheckExistingOrders; Rec.HISCheckExistingOrders)
                {
                    ApplicationArea = All;
                }
            }
        }
    }
}