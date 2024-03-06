report 50512 "Compl. Jobs/Create Clsg Inv."
{
    ApplicationArea = All;
    Caption = 'Compl. Jobs/Create Clsg Inv.';
    // ToDo : Check if Object still needed
    /*
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-11-18  stw     540          Created
    //                         T100043894   Modified (KT 791)
    //                         0922         do not set Status = completed

    Caption = 'Complete Jobs/Create Closing Invoice';
    ProcessingOnly = true;

    dataset
    {
        dataitem(Job; Job)
        {
            DataItemTableView = SORTING("No.") WHERE("KVSPSABlocked (User)" = CONST(All));
            RequestFilterFields = "No.";

            trigger OnAfterGetRecord()
            begin
                Counter := Counter + 1;
                Window.Update(2, "No.");
                Window.Update(3, (Counter * Factor) div 1);

                if "HISPostings Allowed Until" < Today then begin
                    if not Job.OpenEvalEntriesExisting then begin
                        "KVSPSAClosing Invoice created" := true;
                        Modify(false);
                    end;
                end;
            end;

            trigger OnPostDataItem()
            begin
                Window.Close;
            end;

            trigger OnPreDataItem()
            begin
                SetFilter("HISPostings Allowed Until", '<>%1', 0D);
                if Count > 0 then begin
                    Factor := Round(9999 / Count, 1);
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
        */
}
