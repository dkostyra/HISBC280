report 50500 HISUpdateAddition
{
    ApplicationArea = All;
    Caption = 'Update Addition';
    Permissions = TableData "Job Ledger Entry" = rm,
                  TableData "HISJob Forecast Detail Line" = rm,
#pragma warning disable AL0432 // TODO: - Replace with Rolling Planning
                  TableData "KVSPSAJob Forecast Line" = rm,
#pragma warning restore AL0432 // TODO: - Replace with Rolling Planning
                  TableData "KVSPSA Job Budget Entry" = rm,
                  TableData KVSPSAJobPSPLine = rm,
                  TableData "KVSPSA Job Account Entry" = rm;
    ProcessingOnly = true;
    UsageCategory = Tasks;

    dataset
    {
        dataitem(Job; Job)
        {
            RequestFilterFields = "No.", "Sell-to Customer No.", "Bill-to Customer No.", "Starting Date";
            dataitem("Purchase Line"; "Purchase Line")
            {
                DataItemLink = "Job No." = FIELD("No.");
                DataItemTableView = SORTING("Document Type", "Document No.", "Line No.");

                trigger OnAfterGetRecord()
                var
                    ExtPurchaseLineLoc: Codeunit "HISExt. Purchase Line";
                begin
                    if Job.Status = Job.Status::Completed then begin
                        CurrReport.Skip;
                    end;

                    // TODO: HIS Indirect Unit Cost not updated does not consider addition anymore. Report still necessary?
                    ExtPurchaseLineLoc.UpdateIndirectUnitCost("Purchase Line", true);
                end;

                trigger OnPreDataItem()
                begin
                    LockTable;
                end;
            }
            dataitem("Job Journal Line"; "Job Journal Line")
            {
                DataItemLink = "Job No." = FIELD("No.");
                DataItemTableView = SORTING("Journal Template Name", "Journal Batch Name", "Line No.");

                trigger OnAfterGetRecord()
                var
                    ExtJobJournalLineLoc: Codeunit "HISExt. Job Journal Line";
                begin
                    ExtJobJournalLineLoc.UpdateUnitCostWithAdditionRates("Job Journal Line", true);
                end;

                trigger OnPreDataItem()
                begin
                    LockTable;
                end;
            }
            dataitem("Job Document Line"; "KVSPSAJob Document Line")
            {
                DataItemLink = "Job No." = FIELD("No.");
                DataItemTableView = SORTING("Document Type", "Document No.", "Line No.") WHERE("No." = FILTER(<> ''));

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
                DataItemLink = "Job No." = FIELD("No.");
                DataItemTableView = SORTING("Job No.");

                trigger OnAfterGetRecord()
                begin
                    Modify(false);
                end;

                trigger OnPreDataItem()
                begin
                    LockTable;
                end;
            }
            dataitem("PSA Job PSP-Header"; KVSPSAJobPSPHeader)
            {
                DataItemLink = "Job No." = FIELD("No.");
                DataItemTableView = SORTING("Job No.", "Job Budget Name", "Version No.");
                dataitem("PSA Job PSP Line"; "KVSPSAJobPSPLine")
                {
                    DataItemLink = "Job No." = FIELD("Job No."), "Version No." = FIELD("Version No."), "Job Budget Name" = FIELD("Job Budget Name");
                    DataItemTableView = SORTING("Job No.");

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
                dataitem("PSA Job Budget Line"; "KVSPSA Job Budget Line")
                {
                    DataItemLink = "Job No." = FIELD("Job No."), "Version No." = FIELD("Version No."), "Job Budget Name" = FIELD("Job Budget Name");
                    DataItemTableView = SORTING("Job No.", "Job Budget Name", "Version No.", "PSP Line No.", "Line No.") WHERE("No." = FILTER(<> ''));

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
            dataitem("PSA Job Budget Entry"; "KVSPSA Job Budget Entry")
            {
                DataItemLink = "Job No." = FIELD("No.");
                DataItemTableView = SORTING("Job No.");

                trigger OnAfterGetRecord()
                begin
                    Modify(false);
                end;

                trigger OnPreDataItem()
                begin
                    LockTable;
                end;
            }

#pragma warning disable AL0432 // TODO: - Forecast Redesign on Rolling Planning
            dataitem("Job Forecast Line"; "KVSPSAJob Forecast Line")
#pragma warning restore AL0432 // TODO: - Forecast Redesign on Rolling Planning
            {
                DataItemLink = "Job No." = FIELD("No.");
#pragma warning disable AL0254 // TODO: - Rolling Planning
                DataItemTableView = SORTING("Job No.");
#pragma warning restore AL0254 // TODO: - Rolling Planning

                trigger OnAfterGetRecord()
                begin
                    Modify(false);
                end;

                trigger OnPreDataItem()
                begin
                    LockTable;
                end;
            }
            dataitem("Job Forecast Detail Line"; "HISJob Forecast Detail Line")
            {
                DataItemLink = "Job No." = FIELD("No.");
                DataItemTableView = SORTING("Job No.");

                trigger OnAfterGetRecord()
                begin
                    Modify(false);
                end;

                trigger OnPreDataItem()
                begin
                    LockTable;
                end;
            }
            dataitem("PSA Job Account Entry"; "KVSPSA Job Account Entry")
            {
                DataItemLink = "Job No." = FIELD("No.");
                DataItemTableView = SORTING("Job No.");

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
        UserSetup.TestField("HISEdit Job Closing", true);
        BindSubscription(UpdateAdditionManualSubscribers);
        SingleInstanceMgt.SetSkipJobChecksForAdditionCalculation := true;
    end;

    var
        StartUpdateQst: Label 'This batch updates all records, for which additions are calculated, based on the actual additions. This may take a while, based on the no. of records. Do you want to start the batch?';
        SuccessMsg: Label 'The batch has been successful.';
        UserSetup: Record "User Setup";
        SingleInstanceMgt: Codeunit "HIsSingle Instance Mgt";
        UpdateAdditionManualSubscribers: codeunit HISAdditionManualSubscribers;
}
