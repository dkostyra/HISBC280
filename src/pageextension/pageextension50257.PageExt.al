pageextension 50257 HISpageextension50257 extends "PSA Job PSP-Header"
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
        addafter("Job Account Entries")
        {
            action(HISKVS_ForecastEntries)
            {
                Caption = 'Job Forecast Entries';
                Description = 'KVS New';
                Image = Entries;
                RunObject = Page "Job Forecast Entries";
                RunPageLink = "Job No." = FIELD ("Job No.");
                RunPageView = SORTING ("Job No.");
            }
        }
        addafter("&Print")
        {
            group("Hörmann")
            {
                Caption = 'Hörmann';
                action(HISJobReporting)
                {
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

