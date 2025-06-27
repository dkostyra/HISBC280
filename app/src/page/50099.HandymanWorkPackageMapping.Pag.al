page 50099 HISHandymanWorkPackageMapping
{
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Administration;
    SourceTable = HISHandymanWorkPackageMapping;
    Caption = 'Handyman Work Package Mapping';

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field(WorkPackageType; Rec."Work Package Type")
                {
                }
                field("Work Package"; Rec."Work Package")
                {
                }
            }
        }
    }
}