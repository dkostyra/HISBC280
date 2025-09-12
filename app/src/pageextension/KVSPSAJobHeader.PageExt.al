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
                action(HISCreatePSPLinesFromSteps)
                {
                    ApplicationArea = all;
                    Caption = 'Insert PSP Template for Steps', Comment = 'PSP Vorlage für Teilaktivitäten einfügen';
                    Image = Import;
                    trigger OnAction()
                    var
                        Job: Record Job;
                    begin
                        if Job.Get(Rec."Job No.") then begin
                            Job.SetRecFilter();
                            Report.RunModal(Report::HISCopyPSPTemplatePerStep, true, false, Job);
                        end;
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
