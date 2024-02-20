report 50094 HISAddPSPtoJob
{
    ApplicationArea = All;
    Caption = 'HISAddPSPtoJob';
    DefaultLayout = RDLC;
    RDLCLayout = './src/layout/AddPSPtoJob.rdlc';
    dataset
    {
        dataitem(Job; Job)
        {
            RequestFilterFields = "No.", "HISOrder Date";

            trigger OnAfterGetRecord()
            begin
                CopyPSPTemplateMgt.SetHideMessage(true);
                CopyPSPTemplateMgt.InsertFirstPSPFromTemplate(Job);
            end;
        }
    }

    labels
    {
    }

    var
        CopyPSPTemplateMgt: Codeunit KVSPSACopyPSPTemplateMgmt;
}
