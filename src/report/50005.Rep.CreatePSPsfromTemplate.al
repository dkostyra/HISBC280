report 50005 "HISCreate PSPs from Template"
{
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 000 2021-11-19  stw     128          Object created

    Caption = 'Create PSPs from Template';
    ProcessingOnly = true;

    dataset
    {
        dataitem(Job; Job)
        {
            DataItemTableView = SORTING("No.") ORDER(Ascending) WHERE("KVSPSACopy PSP from Template" = FILTER(<> ''));
            RequestFilterFields = "No.", Status, "Bill-to Customer No.";

            trigger OnAfterGetRecord()
            var
                CopyPSPTemplateManagementLoc: Codeunit KVSPSACopyPSPTemplateMgmt;
            begin
                Counter += 1;
                Window.Update(1, (Counter * 10000 / NoOfRecs) div 1);

                CopyPSPTemplateManagementLoc.SetHideMessage(true);
                // ToDo : Missing Function in CopyPSPManagement
                //CopyPSPTemplateManagementLoc.SetForceStartingDateFromJob(true);
                CopyPSPTemplateManagementLoc.InsertFirstPSPFromTemplate(Job);
            end;

            trigger OnPostDataItem()
            begin
                Window.Close;
            end;

            trigger OnPreDataItem()
            begin
                Window.Open('@@1@@@@@@@@');
                NoOfRecs := Count;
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
        Window: Dialog;
        NoOfRecs: Integer;
        Counter: Integer;
}

