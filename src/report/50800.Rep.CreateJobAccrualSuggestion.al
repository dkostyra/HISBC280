report 50800 "Create Job Accrual Suggestion"
{
    ApplicationArea = All;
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
                if OutlineAgreementAccrualMgt.InsertAccrualForJob("No.") then
                    NumberOfProcessedJobs := NumberOfProcessedJobs + 1;
            end;

            trigger OnPostDataItem()
            begin
                if NumberOfProcessedJobs <> 0 then begin
                    Message(C_KVS_SuccessMsg, NumberOfProcessedJobs);
                    Commit();
                    if Confirm(C_KVS_OpenJnlQst) then
                        OutlineAgreementAccrualMgt.OpenJobJnl();
                end else
                    Message(C_KVS_AlreadyFinishedMsg);
            end;

            trigger OnPreDataItem()
            begin
                NumberOfProcessedJobs := 0;
            end;
        }
    }

    labels
    {
    }

    var
        OutlineAgreementAccrualMgt: Codeunit "Outline Agreement Accrual Mgt.";
        NumberOfProcessedJobs: Integer;
        C_KVS_AlreadyFinishedMsg: Label 'No Accruals had been found. All work is already done.';
        C_KVS_OpenJnlQst: Label 'Do you want to open the journal?';
        C_KVS_SuccessMsg: Label '%1 Line(s) had been created.';
}
