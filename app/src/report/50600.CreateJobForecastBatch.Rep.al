report 50600 HISCreateJobForecastBatch
{
    ApplicationArea = All;
    Caption = 'Create Job Forecast Batch';
    ProcessingOnly = true;
    UsageCategory = None;

    dataset
    {
        dataitem(Job; Job)
        {
            DataItemTableView = where(
                Status = const("Job Status"::Open));
            RequestFilterFields = "No.", "KVSPSAResponsibility Center", "Person Responsible", HISForecastFinished;
            trigger OnAfterGetRecord()
            begin
                if GlobalJobstatisticMgt.CalcOrderValueLCY(Job, Enum::HISOrderValueAmountType::Both, '') < GlobalOrderValueLowerLimit then
                    CurrReport.Skip();

                GlobalSingleInstanceManagement.SetGlobalIndividualDescription(GlobalIndividualDescription);
                if not Codeunit.Run(Codeunit::HISCreateNewVersion, Job) then begin
                    ErrorOccured := true;
                    InsertErrorLog(Job);
                end;

                GlobalSingleInstanceManagement.SetGlobalIndividualDescription('');
                Commit();
            end;

            trigger OnPostDataItem()
            begin
                if ErrorOccured then
                    if Confirm('One or more Errors occurred during forecast batch creation. Please check the Error Log Forecast Batch table for details.Do you want to open it now?', false) then
                        Page.Run(Page::HISErrorLogForecastBatch);
            end;
        }
    }

    requestpage
    {
        SaveValues = true;

        layout
        {
            area(Content)
            {
                group(Optionen)
                {
                    Caption = 'Options';
                    field(OrderValueLowerLimit; GlobalOrderValueLowerLimit)
                    {
                        ApplicationArea = All;
                        Caption = 'Minimum Order Value';
                        MinValue = 0;
                    }
                    field(IndividualFCDescriptionFld; GlobalIndividualDescription)
                    {
                        ApplicationArea = All;
                        Caption = 'Default wbs description';
                    }
                }
            }
        }

        trigger OnOpenPage()
        begin
            GlobalOrderValueLowerLimit := GlobalJobsSetup."HISDefJobValue Forecast Filter";
        end;
    }


    trigger OnInitReport()
    begin
        GlobalJobsSetup.Get();
        GlobalOrderValueLowerLimit := GlobalJobsSetup."HISDefJobValue Forecast Filter";
    end;

    local procedure InsertErrorLog(Job: Record Job)
    var
        ErrorLogForecastBatch: Record HISErrorLogForecastBatch;
    begin
        ErrorLogForecastBatch.Init();
        ErrorLogForecastBatch."Entry No." := 0;
        ErrorLogForecastBatch."Last Error Code" := Copystr(GetLastErrorCode(), 1, MaxStrLen(ErrorLogForecastBatch."Last Error Code"));
        ErrorLogForecastBatch."Last Error Text" := Copystr(GetLastErrorText(), 1, MaxStrLen(ErrorLogForecastBatch."Last Error Text"));
        ErrorLogForecastBatch."Last Error Stack" := Copystr(GetLastErrorCallStack(), 1, MaxStrLen(ErrorLogForecastBatch."Last Error Stack"));
        ErrorLogForecastBatch."Job No." := Job."No.";
        ErrorLogForecastBatch.Insert();
    end;

    var
        GlobalJobsSetup: Record "Jobs Setup";
        GlobalSingleInstanceManagement: Codeunit HISSingleInstanceManagement;
        GlobalJobstatisticMgt: Codeunit "HISJob Statistic Mgt. FC";
        GlobalOrderValueLowerLimit: Decimal;
        GlobalIndividualDescription: Text[100];
        ErrorOccured: Boolean;
}