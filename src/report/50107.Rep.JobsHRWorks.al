report 50107 "HISJobs HRWorks"
{
    DefaultLayout = RDLC;
    RDLCLayout = './src/layout/JobsHRWorks.rdlc';

    dataset
    {
        dataitem(Job; Job)
        {
            RequestFilterFields = Status;
            column(Job_No; Job."No.")
            {
            }
            column(Job_Descr; Job.Description)
            {
            }
            column(Job_Descr2; Job."Description 2")
            {
            }
            column(Job_CreationDate; Job."Creation Date")
            {
            }
            column(Job_CreationUser; Job."Creation UserID")
            {
            }
            column(Job_LastModDate; Job."Last Date Modified")
            {
            }
            column(Job_LastModUser; Job."Last UserID Modified")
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

