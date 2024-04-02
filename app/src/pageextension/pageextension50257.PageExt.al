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
        addafter(Print)
        {
            group("Hörmann")
            {
                Caption = 'Hörmann', Locked = true;
                action(HISJobReporting)
                {
                    ApplicationArea = All;
                    Caption = 'Job Reporting';

                    Image = "Report";
                    Promoted = true;
                    PromotedCategory = "Report";
                    PromotedIsBig = true;

                    trigger OnAction()
                    var
                        Job: REcord Job;
                        JobReportingSubscribers: codeunit "HISJob Reporting Subscribers";
                    begin
                        Rec.TestField("Job No.");
                        Job.Get(Rec."Job No.");
                        JobReportingSubscribers.PrintJobReporting(Job);
                    end;
                }
            }
        }
    }
}
