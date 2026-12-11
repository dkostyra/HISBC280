report 50126 "HISDelete ZDE-Header"
{
    ApplicationArea = All;
    Caption = 'Delete ZDE-Header';
    UsageCategory = ReportsAndAnalysis;
    UseRequestPage = true;
    ProcessingOnly = true;
    dataset
    {
        dataitem(KVSPSAZDEHeader; "KVSPSAZDE-Header")
        {
            DataItemTableView = sorting("No.", Date) order(ascending);
            RequestFilterFields = Date, "Employee No.", "Job No.", Status;
            trigger OnPreDataItem()
            var
                ConfDeletionLabel: Label 'Do you want to delete %1 records in table %2 with filter %3?';
            begin
                if not confirm(ConfDeletionLabel, FALSE, KVSPSAZDEHeader.COUNT, KVSPSAZDEHeader.TABLECAPTION, KVSPSAZDEHeader.GETFILTERS) then
                    CurrReport.Quit();
            end;

            trigger OnAfterGetRecord()
            begin
                if KVSPSAZDEHeader.Status = KVSPSAZDEHeader.Status::released then begin
                    KVSPSAZDEHeader.Status := KVSPSAZDEHeader.Status::open;
                    KVSPSAZDEHeader.Modify();
                end;
                KVSPSAZDEHeader.Delete();
            end;

        }
    }

}
