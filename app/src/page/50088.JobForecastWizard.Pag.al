page 50088 HISJobForecastWizard
{
    ApplicationArea = All;
    Caption = 'Project Forecast Wizard';
    PageType = NavigatePage;
    Permissions = tabledata Job = m;
    SourceTable = Job;

    actions
    {
        area(Processing)
        {
            action(OpenForecast)
            {
                Caption = 'Open Forecast';
                Image = Forecast;
                InFooterBar = true;

                trigger OnAction()
                begin
                    Rec.KVSPSAShowPSPLinesForecastCombined(false);
                end;
            }
            action(Finish)
            {
                Caption = 'Finish';
                Image = Approve;
                InFooterBar = true;
                ToolTip = 'If you click this action, the job will be marked with forecast finished.';

                trigger OnAction()
                begin
                    Rec.HISForecastFinished := true;
                    Rec.Modify(false);
                    CurrPage.Close();
                end;
            }
        }
    }

    trigger OnOpenPage()
    begin
        Rec.TestField(HISForecastFinished, false);
    end;
}