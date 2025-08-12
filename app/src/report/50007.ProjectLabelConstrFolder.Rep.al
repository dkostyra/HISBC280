report 50007 HISProjectLabelConstrFolder
{
    ApplicationArea = All;
    Caption = 'Project label construction folder';
    DefaultLayout = RDLC;
    PreviewMode = PrintLayout;
    RDLCLayout = './src/layout/ProjectLabelConstrFolder.rdlc';
    UsageCategory = None;

    dataset
    {
        dataitem(Job; Job)
        {
            column(Description2_Job; "Description 2") { }
            column(Description_Job; Description) { }
            column(No_Job; "No.") { }
            column(ShipToContact_Job; "Ship-to Contact") { }
        }
    }

    labels { }
}
