report 50007 "Project Label Constr. Folder"
{
    ApplicationArea = All;
    Caption = 'Project label construction folder';
    UsageCategory = None;
    DefaultLayout = RDLC;
    PreviewMode = PrintLayout;
    RDLCLayout = './src/layout/ProjectLabelConstrFolder.rdlc';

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
