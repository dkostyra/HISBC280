report 50012 "HISDelete Job Eval. Templates"
{
    ApplicationArea = All;
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-11-19  stw     214          Created

    Caption = 'Delete Job Eval. Templates';
    ProcessingOnly = true;

    dataset
    {
        dataitem("Job Evaluation Template Header"; KVSPSAJobEvaluationTemplateHdr)
        {
            DataItemTableView = sorting("Job No.", "Evaluation Book Code", "Posting Period");
            RequestFilterFields = "Job No.", "Evaluation Book Code", "Posting Period";

            trigger OnAfterGetRecord()
            begin
                CurrReport.Break();
            end;

            trigger OnPreDataItem()
            begin
                if Confirm(DeleteTemplatesQst, false) then
                    if not IsEmpty then
                        DeleteAll(true);
            end;
        }
    }

    labels
    {
    }

    var
        DeleteTemplatesQst: Label 'Do you want to delete the Job Evaluation Templates?';
}
