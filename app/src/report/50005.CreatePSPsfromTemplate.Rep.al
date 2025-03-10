report 50005 "HISCreate PSPs from Template"
{
    ApplicationArea = All;
    UsageCategory = None;
    Caption = 'Create PSPs from Template';
    ProcessingOnly = true;

    dataset
    {
        dataitem(Job; Job)
        {
            DataItemTableView = sorting("No.") order(ascending) where("KVSPSACopy PSP from Template" = filter(<> ''));
            RequestFilterFields = "No.", Status, "Bill-to Customer No.";

            trigger OnPreDataItem()
            begin
                Window.Open('@@1@@@@@@@@');
                NoOfRecs := Count;
            end;

            trigger OnAfterGetRecord()
            var
                CopyPSPTemplateManagementLoc: Codeunit KVSPSACopyPSPTemplateMgmt;
            begin
                Counter += 1;
                Window.Update(1, (Counter * 10000 / NoOfRecs) div 1);

                CopyPSPTemplateManagementLoc.SetHideMessage(true);
                CopyPSPTemplateManagementLoc.InsertFirstPSPFromTemplate(Job);
            end;

            trigger OnPostDataItem()
            begin
                Window.Close();
            end;
        }
    }

    labels { }

    var
        Window: Dialog;
        Counter: Integer;
        NoOfRecs: Integer;
}
