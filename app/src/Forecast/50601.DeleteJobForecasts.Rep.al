#pragma warning disable AL0432 // TODO: - // ToDo : Forecast
report 50601 "HISDelete Job Forecasts"
{
    ApplicationArea = All;
    Caption = 'Delete Job Forecasts';
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-11-18  stw     154          created
    DefaultLayout = RDLC;
    RDLCLayout = './src/layout/DeleteJobForecasts.rdlc';
    dataset
    {
        dataitem("Job Forecast Header"; "KVSPSAJob Forecast Header")
        {
            DataItemTableView = where("Forecast Status" = const(Open));
            RequestFilterFields = "No.", "Job No.", "HISJob Person Responsible", "HISJob Responsibility Center", "Created By", "Creating Date";
            column(Companyname; CompanyName)
            {
            }
            column(JobNo_FCH; "Job No.")
            {
                IncludeCaption = true;
            }
            column(No_FCH; "No.")
            {
                IncludeCaption = true;
            }

            trigger OnAfterGetRecord()
            begin
                if not JustShow then
                    Delete(true);
            end;
        }
    }

    requestpage
    {
        layout
        {
            area(Content)
            {
                group(Optionen)
                {
                    Caption = 'Options';
                    field(JustShow; JustShow)
                    {
                        ApplicationArea = All;
                        Caption = 'Just Show';
                    }
                }
            }
        }
    }

    labels
    {
        ReportCaption = 'Open Forecasts';
    }

    var
        JustShow: Boolean;
}
#pragma warning restore AL0432