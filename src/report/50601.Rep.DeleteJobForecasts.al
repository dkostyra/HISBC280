report 50601 "HISDelete Job Forecasts"
{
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
            DataItemTableView = WHERE("Forecast Status" = CONST(Open));
            RequestFilterFields = "No.", "Job No.", "HISJob Person Responsible", "HISJob Responsibility Center", "Created By", "Creating Date";
            column(Companyname; CompanyName)
            {
            }
            column(No_FCH; "No.")
            {
                IncludeCaption = true;
            }
            column(JobNo_FCH; "Job No.")
            {
                IncludeCaption = true;
            }

            trigger OnAfterGetRecord()
            begin
                if not JustShow then begin
                    Delete(true);
                end;
            end;
        }
    }

    requestpage
    {

        layout
        {
            area(content)
            {
                group(Optionen)
                {
                    Caption = 'Options';
                    field(JustShow; JustShow)
                    {
                        Caption = 'Just Show';
                    }
                }
            }
        }

        actions
        {
        }
    }

    labels
    {
        ReportCaption = 'Open Forecasts';
    }

    var
        JustShow: Boolean;
}

