tableextension 50043 HISProjectAccountSetup extends "Project Account Setup COA"
{
    fields
    {
        field(50100; HISDimCodeResponsibilityCent; Code[20])
        {
            Caption = 'Dimension Code Responsibility Center';
            DataClassification = CustomerContent;
            TableRelation = Dimension;
        }
    }
}