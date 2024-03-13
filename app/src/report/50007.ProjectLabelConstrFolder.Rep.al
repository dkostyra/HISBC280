report 50007 "Project Label Constr. Folder"
{
    ApplicationArea = All;
    Caption = 'Project label construction folder';
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-11-19  stw     173          Created
    DefaultLayout = RDLC;
    PreviewMode = PrintLayout;
    RDLCLayout = './src/layout/ProjectLabelConstrFolder.rdlc';

    dataset
    {
        dataitem(Job; Job)
        {
            column(Description2_Job; "Description 2")
            {
            }
            column(Description_Job; Description)
            {
            }
            column(No_Job; "No.")
            {
            }
            column(ShipToContact_Job; "Ship-to Contact")
            {
            }
        }
    }

    labels
    {
    }
}
