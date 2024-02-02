report 50800 "Create Job Accrual Suggestion"
{
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-11-18  stw     39           created

    Caption = 'Create Job Accrual Suggestion';
    ProcessingOnly = true;

    dataset
    {
        dataitem(Job; Job)
        {
            RequestFilterFields = "No.", Status, "HISOutline Agreement No.", "Sell-to Customer No.", "Bill-to Customer No.";

            trigger OnAfterGetRecord()
            begin
                if OutlineAgreementAccrualMgt.InsertAccrualForJob("No.") then begin
                    NumberOfProcessedJobs := NumberOfProcessedJobs + 1;
                end;
            end;

            trigger OnPostDataItem()
            begin
                if NumberOfProcessedJobs <> 0 then begin
                    Message(C_KVS_SuccessMsg, NumberOfProcessedJobs);
                    Commit;
                    if Confirm(C_KVS_OpenJnlQst) then begin
                        OutlineAgreementAccrualMgt.OpenJobJnl;
                    end;
                end else begin
                    Message(C_KVS_AlreadyFinishedMsg);
                end;
            end;

            trigger OnPreDataItem()
            begin
                NumberOfProcessedJobs := 0;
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
        OutlineAgreementAccrualMgt: Codeunit "Outline Agreement Accrual Mgt.";
        NumberOfProcessedJobs: Integer;
        C_KVS_SuccessMsg: Label '%1 Line(s) had been created.';
        C_KVS_AlreadyFinishedMsg: Label 'No Accruals had been found. All work is already done.';
        C_KVS_OpenJnlQst: Label 'Do you want to open the journal?';
}

