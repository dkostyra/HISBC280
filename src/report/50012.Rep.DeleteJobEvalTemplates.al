report 50012 "HISDelete Job Eval. Templates"
{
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
        dataitem("Job Evaluation Template Header"; "Job Evaluation Template Header")
        {
            DataItemTableView = SORTING ("Job No.", "Evaluation Book Code", "Posting Period");
            RequestFilterFields = "Job No.", "Evaluation Book Code", "Posting Period";

            trigger OnAfterGetRecord()
            begin
                CurrReport.Break;
            end;

            trigger OnPreDataItem()
            begin
                if Confirm(DeleteTemplatesQst, false) then begin
                    if not IsEmpty then begin
                        DeleteAll(true);
                    end;
                end;
            end;
        }
    }

    requestpage
    {

        layout
        {
        }

        actions
        {
        }
    }

    labels
    {
    }

    var
        DeleteTemplatesQst: Label 'Do you want to delete the Job Evaluation Templates?';
}

