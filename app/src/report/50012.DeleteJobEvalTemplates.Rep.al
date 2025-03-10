report 50012 "HISDelete Job Eval. Templates"
{
    ApplicationArea = All;
    UsageCategory = None;

    Caption = 'Delete Job Eval. Templates';
    ProcessingOnly = true;

    dataset
    {
        dataitem("Job Evaluation Template Header"; KVSPSAJobEvaluationTemplateHdr)
        {
            DataItemTableView = sorting("Job No.", "Evaluation Book Code", "Posting Period");
            RequestFilterFields = "Job No.", "Evaluation Book Code", "Posting Period";

            trigger OnPreDataItem()
            begin
                if Confirm(DeleteTemplatesQst, false) then
                    if not IsEmpty then
                        DeleteAll(true);
            end;

            trigger OnAfterGetRecord()
            begin
                CurrReport.Break();
            end;
        }
    }

    labels { }

    var
        DeleteTemplatesQst: Label 'Do you want to delete the Job Evaluation Templates?';
}
