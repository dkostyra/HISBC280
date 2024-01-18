report 50007 "Project Label Constr. Folder"
{
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-11-19  stw     173          Created
    DefaultLayout = RDLC;
    RDLCLayout = './src/layout/ProjectLabelConstrFolder.rdlc';

    Caption = 'Project label construction folder';
    PreviewMode = PrintLayout;

    dataset
    {
        dataitem(Job; Job)
        {
            column(No_Job; "No.")
            {
            }
            column(Description_Job; Description)
            {
            }
            column(Description2_Job; "Description 2")
            {
            }
            column(ShipToContact_Job; "Ship-to Contact")
            {
            }
        }
    }

    requestpage
    {

        layout
        {
        }

        actions
        {
        }
    }

    labels
    {
    }
}

