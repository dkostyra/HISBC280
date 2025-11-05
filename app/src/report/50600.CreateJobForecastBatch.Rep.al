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

            trigger OnPreDataItem()
            begin
                GlobalFirstNo := '';
                GlobalLastNo := '';
            end;

            trigger OnAfterGetRecord()
            var
                KVSPSAJobPSPHeader, NewKVSPSAJobPSPHeader, OldKVSPSAJobPSPHeader : Record KVSPSAJobPSPHeader;
                KVSPSACopyPSP: Report "KVSPSACopy PSP";
                IsBlocked: Boolean;
            begin
                if GlobalJobstatisticMgt.CalcOrderValueLCY(Job, Enum::HISOrderValueAmountType::Both, '') < GlobalOrderValueLowerLimit then
                    CurrReport.Skip();

                KVSPSAJobPSPHeader.Reset();
                KVSPSAJobPSPHeader.SetRange("Job No.", "No.");
                KVSPSAJobPSPHeader.SetRange(Active, true);
                if not KVSPSAJobPSPHeader.FindFirst() then
                    exit;

                if KVSPSAJobPSPHeader.Blocked then begin
                    KVSPSAJobPSPHeader.Blocked := false;
                    KVSPSAJobPSPHeader.Modify(false);
                    IsBlocked := true;
                end;

                KVSPSACopyPSP.CreateNewPSPVersionWithoutRequestPage(Job."No.");
                KVSPSACopyPSP.RunModal();

                if KVSPSACopyPSP.IsNewVersionCreated(OldKVSPSAJobPSPHeader, NewKVSPSAJobPSPHeader) then begin
                    if GlobalFirstNo = '' then
                        GlobalFirstNo := Job."No.";
                    GlobalLastNo := Job."No.";

                    NewKVSPSAJobPSPHeader.Description := GlobalIndividualDescription;
                    NewKVSPSAJobPSPHeader.Blocked := IsBlocked;
                    NewKVSPSAJobPSPHeader.Modify(false);

                    if Job.HISForecastFinished then begin
                        Job.HISForecastFinished := false;
                        Job.Modify(false);
                    end;
                end;
            end;

            trigger OnPostDataItem()
            var
                SucessMsg: Label 'Forecasts for projects %1 to %2 have been created.', Comment = '%1 First Project number, %2 Last Project Number';
                SucessSingleMsg: Label 'Forecast for project %1 has been created.', Comment = '%1 = Project Number';
            begin
                if GlobalFirstNo <> '' then
                    if GlobalLastNo <> GlobalFirstNo then
                        Message(SucessMsg, GlobalFirstNo, GlobalLastNo)
                    else
                        Message(SucessSingleMsg, GlobalFirstNo);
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

    labels { }

    trigger OnInitReport()
    begin
        GlobalJobsSetup.Get();
        GlobalOrderValueLowerLimit := GlobalJobsSetup."HISDefJobValue Forecast Filter";
    end;

    var
        GlobalJobsSetup: Record "Jobs Setup";
        GlobalJobstatisticMgt: Codeunit "HISJob Statistic Mgt. FC";
        GlobalFirstNo, GlobalLastNo : Code[20];
        GlobalOrderValueLowerLimit: Decimal;
        GlobalIndividualDescription: Text[100];
}