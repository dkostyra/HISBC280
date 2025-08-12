pageextension 50257 HISKVSPSAJobHeader extends KVSPSAJobPSPHeader
{
    actions
    {
        addafter(Print)
        {
            group(HISHoermann)
            {
                Caption = 'Hörmann', Locked = true;
                action(HISJobReporting)
                {
                    ApplicationArea = All;
                    Caption = 'Job Reporting';
                    Image = "Report";

                    trigger OnAction()
                    var
                        Job: Record Job;
                        JobReportingMgt: Codeunit HISJobReportingMgt;
                    begin
                        Rec.TestField("Job No.");
                        Job.Get(Rec."Job No.");
                        JobReportingMgt.PrintJobReporting(Job);
                    end;
                }
            }
        }
        addfirst(Category_Report)
        {
            actionref(HISJobReporting_Promoted; HISJobReporting) { }
        }
    }
}
