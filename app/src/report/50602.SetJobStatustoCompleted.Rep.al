report 50602 "HISSet Job Status to Completed"
{
    ApplicationArea = All;
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 000 2021-11-18  stw     922         created
    //
    // ---------------------------------------------------------------
    // HÖRMANN INFORMATIONSSYSTEME GmbH
    // ---------------------------------------------------------------
    // No. Update  Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 HIS071  2020-04-08  DAKO    100053525    Check for open Customer Ledger Entries

    Caption = 'Set Job Status to Completed';
    Permissions = tabledata Job = rm,
                  tabledata "KVSPSAJob Evaluation Entry" = r;
    ProcessingOnly = true;
    UsageCategory = None;

    dataset
    {
        dataitem(Job; Job)
        {
            DataItemTableView = sorting(Status) where(Status = filter(Open), "KVSPSAClosing Invoice created" = const(true));
            RequestFilterFields = "No.";

            trigger OnPreDataItem()
            begin
                SetFilter("HISPostings Allowed Until", '<=%1', EndDate);

                if Count > 0 then
                    Factor := Round(9999 / Count, 1);
            end;

            trigger OnAfterGetRecord()
            begin
                Counter += 1;
                Window.Update(2, "No.");
                Window.Update(3, (Counter * Factor) div 1);
                if CheckForOpenCustLedgEntries("Bill-to Customer No.", "No.") then
                    CurrReport.Skip();

                EvalAmt := 0;
                PostEvalAmt := 0;

                JobEvalEntry.Reset();
                JobEvalEntry.SetCurrentKey("Evaluation Type", "Job No.", "Evaluation Book Code", "Integration GL", "Date Progress Line");
                JobEvalEntry.SetRange("Job No.", "No.");
                JobEvalEntry.SetRange("Evaluation Type", JobEvalEntry."Evaluation Type"::Activation);
                JobEvalEntry.CalcSums("Evaluation Amount", "Post. Evaluation Amount");
                EvalAmt := JobEvalEntry."Evaluation Amount";
                PostEvalAmt := JobEvalEntry."Post. Evaluation Amount";

                JobEvalEntry.SetRange("Evaluation Type", JobEvalEntry."Evaluation Type"::Deactivation);
                JobEvalEntry.CalcSums("Evaluation Amount", "Post. Evaluation Amount");
                EvalAmt := EvalAmt - JobEvalEntry."Evaluation Amount";
                PostEvalAmt := PostEvalAmt - JobEvalEntry."Post. Evaluation Amount";

                if EvalAmt + PostEvalAmt = 0 then begin
                    Validate(Status, Status::Completed);
                    Modify();
                end;
            end;

            trigger OnPostDataItem()
            begin
                Window.Close();
            end;
        }
    }

    requestpage
    {
        layout
        {
            area(Content)
            {
                group(Optionen)
                {
                    Caption = 'Options';
                    field(EndDateCtrl; EndDate)
                    {
                        ApplicationArea = All;
                        Caption = 'Set Job Status to Completed until';
                    }
                }
            }
        }
    }

    labels { }

    trigger OnInitReport()
    begin
        UserSetup.Get(UserId);
        if not UserSetup."HISSet Job Status to Completed" then
            Error(C_ErrorUserSetupErr);
    end;

    trigger OnPreReport()
    begin
        if EndDate = 0D then
            Error(C_ErrorEndDateErr);

        Window.Open(C_ProgessBarDialogDlg);
        Window.Update(1, C_ProgessBarUpdateTxt);
    end;

    var
        JobEvalEntry: Record "KVSPSAJob Evaluation Entry";
        UserSetup: Record "User Setup";
        EndDate: Date;
        EvalAmt: Decimal;
        PostEvalAmt: Decimal;
        Window: Dialog;
        Counter: Integer;
        Factor: Integer;
        C_ErrorEndDateErr: Label 'You have to define a date.';
        C_ErrorUserSetupErr: Label 'You don''t have permission to set Job Status = Completed.';
        C_ProgessBarDialogDlg: Label '#1#################################\\Job  #2###### @3@@@@@@@@';
        C_ProgessBarUpdateTxt: Label 'Jobs will be checked. Please wait!';

    local procedure CheckForOpenCustLedgEntries(pCustNo: Code[20]; pJobNo: Code[20]): Boolean
    var
        irCustLEntry: Record "Cust. Ledger Entry";
    begin
        irCustLEntry.SetRange("Customer No.", pCustNo);
        irCustLEntry.SetRange("KVSPSAJob No.", pJobNo);
        irCustLEntry.SetRange(Open, true);
        exit(not irCustLEntry.IsEmpty);
    end;
}
