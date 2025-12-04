report 50021 HISDeleteAudits
{
    ApplicationArea = All;
    Caption = 'Delete Audits';
    UsageCategory = Tasks;
    UseRequestPage = true;
    ProcessingOnly = true;

    dataset
    {
        dataitem(HISAuditHeader; "HISAudit Header")
        {
            RequestFilterFields = "Audit Type", "Audit Reference", Date;
            trigger OnPreDataItem()
            begin
                if not Confirm(ConfirmLabel, false, HISAuditHeader.GetFilters) then
                    CurrReport.Break();
                Window.Open(WindowLabel);

            end;

            trigger OnAfterGetRecord()
            begin
                Window.Update(1, HISAuditHeader."No.");
                HISAuditHeader.Delete();
            end;

            trigger OnPostDataItem()
            begin
                Window.Close();
            end;
        }
    }



    var
        WindowLabel: Label 'Deleting Audit No. %1';
        ConfirmLabel: Label 'Delete Records in Filter %1?';
        Window: Dialog;
}
