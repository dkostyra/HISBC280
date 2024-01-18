report 50094 HISAddPSPtoJob
{
    DefaultLayout = RDLC;
    RDLCLayout = './src/layout/AddPSPtoJob.rdlc';

    dataset
    {
        dataitem(Job; Job)
        {
            RequestFilterFields = "No.", "Order Date";

            trigger OnAfterGetRecord()
            begin
                CopyPSPTemplateMgt.SetHideMessage(true);
                CopyPSPTemplateMgt.InsertFirstPSPFromTemplate(Job);
            end;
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

    var
        CopyPSPTemplateMgt: Codeunit "Copy PSP Template Management";
}

