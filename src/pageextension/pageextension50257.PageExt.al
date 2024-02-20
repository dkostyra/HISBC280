pageextension 50257 HISpageextension50257 extends KVSPSAJobPSPHeader
{
    // #1..28
    //
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-11-25  stw     51           Add Print Job Reporting
    //                         54           Forecast Entries - new Action
    actions
    {
        addafter(JobAccountEntries)
        {
            action(HISKVS_ForecastEntries)
            {
                ApplicationArea = All;
                Caption = 'Job Forecast Entries';
                Description = 'KVS New';
                Image = Entries;
                RunObject = page "HISJob Forecast Entries";
                RunPageLink = "Job No." = field("Job No.");
                RunPageView = sorting("Job No.");
            }
        }
        addafter(Print)
        {
            group("Hörmann")
            {
                Caption = 'Hörmann';
                action(HISJobReporting)
                {
                    ApplicationArea = All;
                    Caption = 'Job Reporting';
                    Description = 'KVS New';
                    Image = "Report";
                    Promoted = true;
                    PromotedCategory = "Report";
                    PromotedIsBig = true;
                }
            }
        }
    }
}
