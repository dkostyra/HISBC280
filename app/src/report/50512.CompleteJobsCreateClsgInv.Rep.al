report 50512 HISCompleteJobsCreateClsgInv
{
    ApplicationArea = All;
    Caption = 'Complete Jobs/Create Closing Invoice';
    ProcessingOnly = true;

    dataset
    {
        dataitem(Job; Job)
        {
            DataItemTableView = sorting("No.") where("KVSPSABlocked (User)" = const(All));
            RequestFilterFields = "No.";

            trigger OnPreDataItem()
            begin
                SetFilter("HISPostings Allowed Until", '<>%1', 0D);
                if Count > 0 then
                    Factor := Round(9999 / Count, 1);
            end;

            trigger OnAfterGetRecord()
            begin
                Counter := Counter + 1;
                Window.Update(2, "No.");
                Window.Update(3, (Counter * Factor) div 1);

                if "HISPostings Allowed Until" < Today then;
                // TODO: KVSPSAOpenEvalEntriesEisting is available in PSA24.1 ff
                // if not Job.KVSPSAOpenEvaluationEntriesExisting()  then begin
                //     "KVSPSAClosing Invoice created" := true;
                //     Modify(false);
                // end;
            end;

            trigger OnPostDataItem()
            begin
                Window.Close();
            end;
        }
    }

    trigger OnPreReport()
    begin
        Window.Open(ProgessBarDlg);
        Window.Update(1, ProgessBarUpdateTxt);
    end;

    var
        Window: Dialog;
        Counter: Integer;
        Factor: Integer;
        ProgessBarDlg: Label '#1#################################\\Job  #2###### @3@@@@@@@@';
        ProgessBarUpdateTxt: Label 'Jobs will be checked. Please wait!';
}
