tableextension 50043 HISProjectAccountSetup extends "Project Account Setup COA"
{
    fields
    {
        field(50100; HISDimCodeResponsibilityCent; Code[20])
        {
            dataclassification = CustomerContent;
            Caption = 'Dimension Code Responsibility Center';
            tablerelation = Dimension;
        }
    }
}