#pragma warning disable AL0432 // TODO: - // ToDo : Forecast
report 50600 "HISCreate Job Forecast Batch"
{
    ApplicationArea = All;
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 000 2021-11-18  stw     154          Created

    Caption = 'Create Job Forecast Batch';
    ProcessingOnly = true;

    dataset
    {
        dataitem(Job; Job)
        {
            DataItemTableView = where(Status = const(Open));
            RequestFilterFields = "No.", "KVSPSAResponsibility Center", "Person Responsible";

            trigger OnAfterGetRecord()
            var
                JobForecastHeaderLoc: Record "KVSPSAJob Forecast Header";
                PSAJobPSPHeaderLoc: Record KVSPSAJobPSPHeader;
            begin
                if CheckForOpenForecast then begin
                    JobForecastHeaderLoc.Reset();
                    JobForecastHeaderLoc.SetRange("Job No.", "No.");
                    if JobForecastHeaderLoc.FindLast() then
                        if JobForecastHeaderLoc."Forecast Status" = JobForecastHeaderLoc."Forecast Status"::Open then
                            CurrReport.Skip();
                end;
                if JobStatisticMgt.CalcOrderValueLCY(Job, 2/*Both*/, '') < OrderValueLowerLimit then
                    CurrReport.Skip();

                PSAJobPSPHeaderLoc.Reset();
                PSAJobPSPHeaderLoc.SetRange("Job No.", "No.");
                PSAJobPSPHeaderLoc.SetRange(Active, true);
                if PSAJobPSPHeaderLoc.IsEmpty then
                    exit;

                JobForecastHeader.Init();
                JobForecastHeader."No." := '';
                JobForecastHeader.Validate("Job No.", "No.");
                JobForecastHeader."FC Description" := IndividualFCDescription;
                JobForecastHeader.Insert(true);

                if FirstNo = '' then
                    FirstNo := JobForecastHeader."No.";

                Clear(JobForecastFunctions);
                // ToDo : Missing Function CreateForecast
                //JobForecastFunctions.CreateForecast(JobForecastHeader);
            end;

            trigger OnPostDataItem()
            begin
                if FirstNo <> '' then
                    if JobForecastHeader."No." <> FirstNo then
                        Message(SucessMsg, FirstNo, JobForecastHeader."No.")
                    else
                        Message(SucessSingleMsg, FirstNo);
            end;

            trigger OnPreDataItem()
            begin
                FirstNo := '';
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
                    field(OrderValueLowerLimit; OrderValueLowerLimit)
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
                    field(CheckForOpenForecast; CheckForOpenForecast)
                    {
                        ApplicationArea = All;
                        Caption = 'Check for Open Forecast';
                    }
                }
            }
        }

        trigger OnOpenPage()
        begin
            OrderValueLowerLimit := JobsSetup."HISDefJobValue Forecast Filter";
            CheckForOpenForecast := true;
        end;
    }

    labels
    {
    }

    trigger OnInitReport()
    begin
        JobsSetup.Get();
        OrderValueLowerLimit := JobsSetup."HISDefJobValue Forecast Filter";
    end;

    var
        JobsSetup: Record "Jobs Setup";
        JobForecastHeader: Record "KVSPSAJob Forecast Header";
        JobStatisticMgt: Codeunit "HISJob Statistic Mgt.";
        JobForecastFunctions: Codeunit "KVSPSAJob Forecast Functions";
        CheckForOpenForecast: Boolean;
        FirstNo: Code[20];
        OrderValueLowerLimit: Decimal;
        SucessMsg: Label 'Forecasts %1 to %2 has been created.';
        SucessSingleMsg: Label 'Forecast %1 has been created.';
        IndividualFCDescription: Text[50];
}
#pragma warning restore AL0432