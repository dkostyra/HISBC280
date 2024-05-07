#pragma warning disable AL0432 // TODO: - // ToDo : Forecast
report 50600 "HISCreate Job Forecast Batch"
{
    ApplicationArea = All;
    Caption = 'Create Job Forecast Batch';
    ProcessingOnly = true;
    UsageCategory = None;

    dataset
    {
        dataitem(Job; Job)
        {
            DataItemTableView = where(Status = const(Open));
            RequestFilterFields = "No.", "KVSPSAResponsibility Center", "Person Responsible";

            trigger OnAfterGetRecord()
            var
                KVSPSAJobForecastHeader: Record "KVSPSAJob Forecast Header";
                KVSPSAJobPSPHeader: Record KVSPSAJobPSPHeader;
            begin
                if GlobalCheckForOpenForecast then begin
                    KVSPSAJobForecastHeader.Reset();
                    KVSPSAJobForecastHeader.SetRange("Job No.", "No.");
                    if KVSPSAJobForecastHeader.FindLast() then
                        if KVSPSAJobForecastHeader."Forecast Status" = KVSPSAJobForecastHeader."Forecast Status"::Open then
                            CurrReport.Skip();
                end;
                if GlobalJobstatisticMgt.CalcOrderValueLCY(Job, Enum::HISOrderValueAmountType::Both, '') < GlobalOrderValueLowerLimit then
                    CurrReport.Skip();

                KVSPSAJobPSPHeader.Reset();
                KVSPSAJobPSPHeader.SetRange("Job No.", "No.");
                KVSPSAJobPSPHeader.SetRange(Active, true);
                if KVSPSAJobPSPHeader.IsEmpty then
                    exit;

                GlobalKVSPSAJobForecastHeader.Init();
                GlobalKVSPSAJobForecastHeader."No." := '';
                GlobalKVSPSAJobForecastHeader.Validate("Job No.", "No.");
                GlobalKVSPSAJobForecastHeader."FC Description" := IndividualFCDescription;
                GlobalKVSPSAJobForecastHeader.Insert(true);

                if GlobalFirstNo = '' then
                    GlobalFirstNo := GlobalKVSPSAJobForecastHeader."No.";

                Clear(KVSPSAJobForecastFunctions);
                // ToDo : New PSA
                // JobForecastFunctions.CreateForecast(JobForecastHeader);
            end;

            trigger OnPostDataItem()
            var
                SucessMsg: Label 'Forecasts %1 to %2 has been created.';
                SucessSingleMsg: Label 'Forecast %1 has been created.';
            begin
                if GlobalFirstNo <> '' then
                    if GlobalKVSPSAJobForecastHeader."No." <> GlobalFirstNo then
                        Message(SucessMsg, GlobalFirstNo, GlobalKVSPSAJobForecastHeader."No.")
                    else
                        Message(SucessSingleMsg, GlobalFirstNo);
            end;

            trigger OnPreDataItem()
            begin
                GlobalFirstNo := '';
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
                    field(IndividualFCDescription; IndividualFCDescription)
                    {
                        ApplicationArea = All;
                        Caption = 'Default forecast description';
                    }
                    field(CheckForOpenForecast; GlobalCheckForOpenForecast)
                    {
                        ApplicationArea = All;
                        Caption = 'Check for Open Forecast';
                    }
                }
            }
        }

        trigger OnOpenPage()
        begin
            GlobalOrderValueLowerLimit := GlobalJobsSetup."HISDefJobValue Forecast Filter";
            GlobalCheckForOpenForecast := true;
        end;
    }

    labels { }

    trigger OnInitReport()
    begin
        GlobalJobsSetup.Get();
        GlobalOrderValueLowerLimit := GlobalJobsSetup."HISDefJobValue Forecast Filter";
    end;

    var
        GlobalJobsSetup: Record "Jobs Setup";
        GlobalKVSPSAJobForecastHeader: Record "KVSPSAJob Forecast Header";
        GlobalJobstatisticMgt: Codeunit "HISJob Statistic Mgt.";
        KVSPSAJobForecastFunctions: Codeunit "KVSPSAJob Forecast Functions";
        GlobalCheckForOpenForecast: Boolean;
        GlobalFirstNo: Code[20];
        GlobalOrderValueLowerLimit: Decimal;
        IndividualFCDescription: Text[50];
}
#pragma warning restore AL0432