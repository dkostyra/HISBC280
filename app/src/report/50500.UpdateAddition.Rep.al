report 50500 HISUpdateAddition
{
    ApplicationArea = All;
    Caption = 'Update Addition';
    Permissions = tabledata "Job Ledger Entry" = rm,
                  tabledata HISJobForecastDetailLine = rm,
#pragma warning disable AL0432 // RollingPlanning
                  tabledata "KVSPSAJob Forecast Line" = rm,
#pragma warning restore AL0432
                  tabledata "KVSPSA Job Budget Entry" = rm,
                  tabledata KVSPSAJobPSPLine = rm,
                  tabledata "KVSPSA Job Account Entry" = rm;
    ProcessingOnly = true;
    UsageCategory = Tasks;

    dataset
    {
        dataitem(Job; Job)
        {
            RequestFilterFields = "No.", "Sell-to Customer No.", "Bill-to Customer No.", "Starting Date";
            dataitem(DIPurchaseLine; "Purchase Line")
            {
                DataItemLink = "Job No." = field("No.");
                DataItemTableView = sorting("Document Type", "Document No.", "Line No.");

                trigger OnPreDataItem()
                begin
                    LockTable();
                    AdditionSetup.Get();
                end;

                trigger OnAfterGetRecord()
                begin
                    if Job.Status = Job.Status::Completed then
                        CurrReport.Skip();

                    DIPurchaseLine.HISInitOutStandingAmountWithOverhead();
                    DIPurchaseLine.Modify(false);

                end;

            }
            dataitem("Job Document Line"; "KVSPSAJob Document Line")
            {
                DataItemLink = "Job No." = field("No.");
                DataItemTableView = sorting("Document Type", "Document No.", "Line No.") where("No." = filter(<> ''));

                trigger OnPreDataItem()
                begin
                    LockTable();
                end;

                trigger OnAfterGetRecord()
                begin
                    Validate("Direct Unit Cost (LCY)");
                    Modify(false);
                end;
            }
            dataitem("Job Ledger Entry"; "Job Ledger Entry")
            {
                DataItemLink = "Job No." = field("No.");
                DataItemTableView = sorting("Job No.");

                trigger OnPreDataItem()
                begin
                    LockTable();
                end;

                trigger OnAfterGetRecord()
                begin
                    Modify(false);
                end;
            }
            dataitem("PSA Job PSP-Header"; KVSPSAJobPSPHeader)
            {
                DataItemLink = "Job No." = field("No.");
                DataItemTableView = sorting("Job No.", "Job Budget Name", "Version No.");
                dataitem("PSA Job PSP Line"; KVSPSAJobPSPLine)
                {
                    DataItemLink = "Job No." = field("Job No."), "Version No." = field("Version No."), "Job Budget Name" = field("Job Budget Name");
                    DataItemTableView = sorting("Job No.");

                    trigger OnPreDataItem()
                    begin
                        LockTable();
                    end;

                    trigger OnAfterGetRecord()
                    begin
                        if Type = Type::"Work Package" then
                            Validate("Direct Unit Cost (LCY)");
                        Modify(false);
                    end;
                }
                dataitem("PSA Job Budget Line"; "KVSPSA Job Budget Line")
                {
                    DataItemLink = "Job No." = field("Job No."), "Version No." = field("Version No."), "Job Budget Name" = field("Job Budget Name");
                    DataItemTableView = sorting("Job No.", "Job Budget Name", "Version No.", "PSP Line No.", "Line No.") where("No." = filter(<> ''));

                    trigger OnPreDataItem()
                    begin
                        LockTable();
                    end;

                    trigger OnAfterGetRecord()
                    begin
                        UpdateUnitCost();
                        Modify(false);
                    end;
                }
                dataitem(PSPLineInteger; Integer)
                {
                    MaxIteration = 1;
                    DataItemTableView = sorting(Number);

                    trigger OnAfterGetRecord()
                    begin
                        "PSA Job PSP-Header".UpdateBudgetQuantityForWBSLines();
                    end;
                }

                trigger OnAfterGetRecord()
                begin
                    if Blocked then
                        CurrReport.Skip();
                    if (Job.Status = Job.Status::Completed) then
                        CurrReport.Skip();
                end;
            }
            dataitem("PSA Job Budget Entry"; "KVSPSA Job Budget Entry")
            {
                DataItemLink = "Job No." = field("No.");
                DataItemTableView = sorting("Job No.");

                trigger OnPreDataItem()
                begin
                    LockTable();
                end;

                trigger OnAfterGetRecord()
                begin
                    Modify(false);
                end;
            }

#pragma warning disable AL0432 // RollingPlanning
            dataitem("Job Forecast Line"; "KVSPSAJob Forecast Line")
#pragma warning restore AL0432
            {
                DataItemLink = "Job No." = field("No.");
                DataItemTableView = sorting("Job No.");

                trigger OnPreDataItem()
                begin
                    LockTable();
                end;

                trigger OnAfterGetRecord()
                begin
                    Modify(false);
                end;
            }
            dataitem("Job Forecast Detail Line"; HISJobForecastDetailLine)
            {
                DataItemLink = "Job No." = field("No.");
                DataItemTableView = sorting("Job No.");

                trigger OnPreDataItem()
                begin
                    LockTable();
                end;

                trigger OnAfterGetRecord()
                begin
                    Modify(false);
                end;
            }
            dataitem("PSA Job Account Entry"; "KVSPSA Job Account Entry")
            {
                DataItemLink = "Job No." = field("No.");
                DataItemTableView = sorting("Job No.");

                trigger OnPreDataItem()
                begin
                    LockTable();
                end;

                trigger OnAfterGetRecord()
                begin
                    Modify(false);
                end;

                trigger OnPostDataItem()
                begin
                    if DoCommit then begin
                        AdditionSetup."Last committed Job No" := Job."No.";
                        AdditionSetup.Modify();
                        Commit();
                    end;
                end;
            }
        }
    }
    requestpage
    {
        layout
        {
            area(Content)
            {
                field(CommitJob; DoCommit)
                {
                    Caption = 'Commit each Job';
                    ApplicationArea = all;
                }
            }
        }
    }

    labels { }

    trigger OnPreReport()
    begin
        if not GlobalHideMessage then
            if not Confirm(StartUpdateQst, false) then
                Error('');
        UserSetup.Get(UserId);
        UserSetup.TestField("HISEdit Job Closing", true);
        UserSetup.TestField("HISAllow Job Status Change", true);
        BindSubscription(UpdateAdditionManualSubscribers);
    end;

    trigger OnPostReport()
    begin
        if not GlobalHideMessage then
            Message(SuccessMsg);
    end;

    var
        UserSetup: Record "User Setup";
        AdditionSetup: Record HISAdditionSetup;
        UpdateAdditionManualSubscribers: Codeunit HISAdditionManualSubscribers;
        GlobalHideMessage, DoCommit : Boolean;
        StartUpdateQst: Label 'This batch updates all records, for which additions are calculated, based on the actual additions. This may take a while, based on the no. of records. Do you want to start the batch?';
        SuccessMsg: Label 'The batch has been successful.';


    internal procedure SetHideMEssage()
    begin
        GlobalHideMessage := true;
    end;
}
