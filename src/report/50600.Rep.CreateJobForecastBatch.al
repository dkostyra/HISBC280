report 50600 "HISCreate Job Forecast Batch"
{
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
            DataItemTableView = WHERE(Status = CONST(Open));
            RequestFilterFields = "No.", "KVSPSAResponsibility Center", "Person Responsible";

            trigger OnAfterGetRecord()
            var
                JobForecastHeaderLoc: Record "KVSPSAJob Forecast Header";
                PSAJobPSPHeaderLoc: Record KVSPSAJobPSPHeader;
            begin
                if CheckForOpenForecast then begin
                    JobForecastHeaderLoc.Reset;
                    JobForecastHeaderLoc.SetRange("Job No.", "No.");
                    if JobForecastHeaderLoc.FindLast then begin
                        if JobForecastHeaderLoc."Forecast Status" = JobForecastHeaderLoc."Forecast Status"::Open then begin
                            CurrReport.Skip;
                        end;
                    end;
                end;
                if JobStatisticMgt.CalcOrderValueLCY(Job, 2/*Both*/, '') < OrderValueLowerLimit then begin
                    CurrReport.Skip;
                end;

                PSAJobPSPHeaderLoc.Reset;
                PSAJobPSPHeaderLoc.SetRange("Job No.", "No.");
                PSAJobPSPHeaderLoc.SetRange(Active, true);
                if PSAJobPSPHeaderLoc.IsEmpty then begin
                    exit;
                end;

                JobForecastHeader.Init;
                JobForecastHeader."No." := '';
                JobForecastHeader.Validate("Job No.", "No.");
                JobForecastHeader."FC Description" := IndividualFCDescription;
                JobForecastHeader.Insert(true);

                if FirstNo = '' then begin
                    FirstNo := JobForecastHeader."No.";
                end;

                Clear(JobForecastFunctions);
                // ToDo : Missing Function CreateForecast
                //JobForecastFunctions.CreateForecast(JobForecastHeader);

            end;

            trigger OnPostDataItem()
            begin
                if FirstNo <> '' then begin
                    if JobForecastHeader."No." <> FirstNo then begin
                        Message(SucessMsg, FirstNo, JobForecastHeader."No.");
                    end else begin
                        Message(SucessSingleMsg, FirstNo);
                    end;
                end;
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
            area(content)
            {
                group(Optionen)
                {
                    Caption = 'Options';
                    field(OrderValueLowerLimit; OrderValueLowerLimit)
                    {
                        Caption = 'Minimum Order Value';
                        MinValue = 0;
                    }
                    field(IndividualFCDescription; IndividualFCDescription)
                    {
                        Caption = 'Default forecast description';
                    }
                    field(CheckForOpenForecast; CheckForOpenForecast)
                    {
                        Caption = 'Check for Open Forecast';
                    }
                }
            }
        }

        actions
        {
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
        JobsSetup.Get;
        OrderValueLowerLimit := JobsSetup."HISDefJobValue Forecast Filter";
    end;

    var
        JobsSetup: Record "Jobs Setup";
        JobForecastHeader: Record "KVSPSAJob Forecast Header";
        JobStatisticMgt: Codeunit "HISJob Statistic Mgt.";
        JobForecastFunctions: Codeunit "KVSPSAJob Forecast Functions";
        OrderValueLowerLimit: Decimal;
        FirstNo: Code[20];
        SucessMsg: Label 'Forecasts %1 to %2 has been created.';
        IndividualFCDescription: Text[50];
        SucessSingleMsg: Label 'Forecast %1 has been created.';
        CheckForOpenForecast: Boolean;
}

