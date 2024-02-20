report 50500 "HISUpdate Addition"
{
    ApplicationArea = All;
    Caption = 'HISUpdate Addition';
    // ToDo : Update Addition
    /*
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 000 2021-11-18  stw     86           Just start Modify, Event calculates new values
    //                         112          Added some Lines for job specific additions
    //                         1287         Skip closed jobs

    Caption = 'Update Addition';
    Permissions = TableData "Job Ledger Entry" = rm,
                  TableData "Job Forecast Detail Line" = rm,
                  TableData "Job Forecast Line" = rm,
                  TableData "PSA Job Budget Entry" = rm,
                  TableData "PSA Job PSP Line" = rm,
                  TableData "PSA Job Account Entry" = rm;
    ProcessingOnly = true;

    dataset
    {
        dataitem(Job; Job)
        {
            RequestFilterFields = "No.", "Sell-to Customer No.", "Bill-to Customer No.", "Starting Date";
            dataitem("Purchase Line"; "Purchase Line")
            {
                DataItemLink = "Job No." = FIELD ("No.");
                DataItemTableView = SORTING ("Document Type", "Document No.", "Line No.");

                trigger OnAfterGetRecord()
                var
                    ExtPurchaseLineLoc: Codeunit "Ext. Purchase Line";
                begin
                    if Job.Status = Job.Status::Completed then begin
                        CurrReport.Skip;
                    end;

                    ExtPurchaseLineLoc.UpdateIndirectUnitCost("Purchase Line", true);
                end;

                trigger OnPreDataItem()
                begin
                    LockTable;
                end;
            }
            dataitem("Job Journal Line"; "Job Journal Line")
            {
                DataItemLink = "Job No." = FIELD ("No.");
                DataItemTableView = SORTING ("Journal Template Name", "Journal Batch Name", "Line No.");

                trigger OnAfterGetRecord()
                var
                    ExtJobJournalLineLoc: Codeunit "Ext. Job Journal Line";
                begin
                    ExtJobJournalLineLoc.UpdateUnitCostWithAdditionRates("Job Journal Line", true);
                end;

                trigger OnPreDataItem()
                begin
                    LockTable;
                end;
            }
            dataitem("Job Document Line"; "Job Document Line")
            {
                DataItemLink = "Job No." = FIELD ("No.");
                DataItemTableView = SORTING ("Document Type", "Document No.", "Line No.") WHERE ("No." = FILTER (<> ''));

                trigger OnAfterGetRecord()
                begin
                    Validate("Direct Unit Cost (LCY)");
                    Modify(false);
                end;

                trigger OnPreDataItem()
                begin
                    LockTable;
                end;
            }
            dataitem("Job Ledger Entry"; "Job Ledger Entry")
            {
                DataItemLink = "Job No." = FIELD ("No.");
                DataItemTableView = SORTING ("Job No.");

                trigger OnAfterGetRecord()
                begin
                    Modify(false);
                end;

                trigger OnPreDataItem()
                begin
                    LockTable;
                end;
            }
            dataitem("PSA Job PSP-Header"; "PSA Job PSP-Header")
            {
                DataItemLink = "Job No." = FIELD ("No.");
                DataItemTableView = SORTING ("Job No.", "Job Budget Name", "Version No.");
                dataitem("PSA Job PSP Line"; "PSA Job PSP Line")
                {
                    DataItemLink = "Job No." = FIELD ("Job No."), "Version No." = FIELD ("Version No."), "Job Budget Name" = FIELD ("Job Budget Name");
                    DataItemTableView = SORTING ("Job No.");

                    trigger OnAfterGetRecord()
                    begin
                        if Type = Type::"Work Package" then begin
                            Validate("Direct Unit Cost (LCY)");
                        end;
                        Modify(false);
                    end;

                    trigger OnPreDataItem()
                    begin
                        LockTable;
                    end;
                }
                dataitem("PSA Job Budget Line"; "PSA Job Budget Line")
                {
                    DataItemLink = "Job No." = FIELD ("Job No."), "Version No." = FIELD ("Version No."), "Job Budget Name" = FIELD ("Job Budget Name");
                    DataItemTableView = SORTING ("Job No.", "Job Budget Name", "Version No.", "PSP Line No.", "Line No.") WHERE ("No." = FILTER (<> ''));

                    trigger OnAfterGetRecord()
                    begin
                        Validate("Direct Unit Cost (LCY)");
                        Modify(false);
                    end;

                    trigger OnPreDataItem()
                    begin
                        LockTable;
                    end;
                }

                trigger OnAfterGetRecord()
                begin
                    if Blocked then begin
                        CurrReport.Skip;
                    end;
                    if (Job.Status = Job.Status::Completed) then begin
                        CurrReport.Skip;
                    end;
                end;
            }
            dataitem("PSA Job Budget Entry"; "PSA Job Budget Entry")
            {
                DataItemLink = "Job No." = FIELD ("No.");
                DataItemTableView = SORTING ("Job No.");

                trigger OnAfterGetRecord()
                begin
                    Modify(false);
                end;

                trigger OnPreDataItem()
                begin
                    LockTable;
                end;
            }
            dataitem("Job Forecast Line"; "Job Forecast Line")
            {
                DataItemLink = "Job No." = FIELD ("No.");
                DataItemTableView = SORTING ("Job No.");

                trigger OnAfterGetRecord()
                begin
                    Modify(false);
                end;

                trigger OnPreDataItem()
                begin
                    LockTable;
                end;
            }
            dataitem("Job Forecast Detail Line"; "Job Forecast Detail Line")
            {
                DataItemLink = "Job No." = FIELD ("No.");
                DataItemTableView = SORTING ("Job No.");

                trigger OnAfterGetRecord()
                begin
                    Modify(false);
                end;

                trigger OnPreDataItem()
                begin
                    LockTable;
                end;
            }
            dataitem("PSA Job Account Entry"; "PSA Job Account Entry")
            {
                DataItemLink = "Job No." = FIELD ("No.");
                DataItemTableView = SORTING ("Job No.");

                trigger OnAfterGetRecord()
                begin
                    Modify(false);
                end;

                trigger OnPreDataItem()
                begin
                    LockTable;
                end;
            }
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

    trigger OnPostReport()
    begin
        SingleInstanceMgt.SetSkipJobChecksForAdditionCalculation := false;
        Message(SuccessMsg);
    end;

    trigger OnPreReport()
    begin
        if not Confirm(StartUpdateQst, false) then begin
            Error('');
        end;
        UserSetup.Get(UserId);
        UserSetup.TestField("Edit Job Closing", true);
        SingleInstanceMgt.SetSkipJobChecksForAdditionCalculation := true;
    end;

    var
        StartUpdateQst: Label 'This batch updates all records, for which additions are calculated, based on the actual additions. This may take a while, based on the no. of records. Do you want to start the batch?';
        SuccessMsg: Label 'The batch has been successful.';
        UserSetup: Record "User Setup";
        SingleInstanceMgt: Codeunit "Single Instance Mgt";
        */
}
