report 50501 "HISUpdate Job Prices"
{
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 000 2021-11-18  stw     1306         created
    // 
    // ---------------------------------------------------------------
    // HÖRMANN INFORMATIONSTECHNIK GmbH
    // ---------------------------------------------------------------
    // No. Update  Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 HIS219  2021-03-03  DAKO    200046106    Assign new Field "Price Source Document No."
    DefaultLayout = RDLC;
    RDLCLayout = './src/layout/UpdateJobPrices.rdlc';

    Caption = 'Update Job Prices';
    Permissions = TableData "Job Ledger Entry" = rm,
                  TableData "Res. Ledger Entry" = rm;

    dataset
    {
        dataitem(Job; Job)
        {
            PrintOnlyIfDetail = true;
            RequestFilterFields = "No.", Status, "Job Type";
            dataitem("Job Ledger Entry"; "Job Ledger Entry")
            {
                DataItemLink = "Job No." = FIELD("No.");
                DataItemTableView = SORTING("Job No.", "Posting Date") WHERE("Entry Type" = CONST(Usage));
                RequestFilterFields = "Posting Date", "Job No.", Type, "No.";
                column(JobNo_Job; "Job No.")
                {
                    IncludeCaption = true;
                }
                column(EntryNo_JLE; "Entry No.")
                {
                    IncludeCaption = true;
                }
                column(PostingDate_JLE; "Posting Date")
                {
                    IncludeCaption = true;
                }
                column(DocNo_JLE; "Document No.")
                {
                    IncludeCaption = true;
                }
                column(Type_JLE; Type)
                {
                    IncludeCaption = true;
                }
                column(No_JLE; "No.")
                {
                    IncludeCaption = true;
                }
                column(WorkPackage_JLE; "Work Package Code")
                {
                    IncludeCaption = true;
                }
                column(DirectUnitCost_JLE; "Direct Unit Cost (LCY)")
                {
                    IncludeCaption = true;
                }
                column(UnitCost_JLE; "Unit Cost")
                {
                    IncludeCaption = true;
                }
                column(TotalCost_JLE; "Total Cost")
                {
                    IncludeCaption = true;
                }
                column(NewDirectUnitCost_JLE; NewDirectUnitCost)
                {
                }
                column(NewUnitCost_JLE; NewUnitCost)
                {
                }
                column(NewTotalCost_JLE; NewTotalCost)
                {
                }
                column(StatusTxt_JLE; TestTxt)
                {
                }
                column(PriceChanged_JLE; "Total Cost" <> NewTotalCost)
                {
                }

                trigger OnAfterGetRecord()
                var
                    NewUnitCostLCYLoc: Decimal;
                begin
                    ProgressCounter := ProgressCounter + 1;
                    UpdateProgressDlg;
                    if CommitAfterNoOfRecord <> 0 then begin
                        CommitCounter := CommitCounter + 1;
                    end;

                    if ("Entry Type" <> "Entry Type"::Usage) or
                       ("Document No." <> '')
                    then begin
                        CurrReport.Skip;
                    end;

                    OldDirectUnitCost := "Direct Unit Cost (LCY)";
                    OldUnitCost := "Unit Cost";
                    OldTotalCost := "Total Cost";

                    TestTxt := '';

                    FindNewCost("Job Ledger Entry", NewUnitCostLCYLoc);

                    if (NewUnitCost = "Unit Cost") and
                       (NewUnitCostLCYLoc = "Unit Cost (LCY)") and
                       (NewDirectUnitCost = "Direct Unit Cost (LCY)") and
                       (TestTxt = '')
                    then begin
                        CurrReport.Skip;
                    end;

                    // Test old Entry Consistency
                    if Quantity <> 0 then begin
                        if Round(Quantity * "Unit Cost", 0.01) <> "Total Cost" then begin
                            AddTestTxt(StrSubstNo(C_TotalCostDifferTxt, "Total Cost", Round(Quantity * "Unit Cost"), 0.01));
                        end;
                    end;
                    if not AllowedPostingDate("Posting Date") then begin
                        AddTestTxt(StrSubstNo(C_PostingDateTxt, "Posting Date"));
                        if DoUpdate then begin
                            Error(C_PostingDateTxt, "Posting Date");
                        end;
                    end;

                    if Job.Blocked <> Job.Blocked::" " then begin
                        AddTestTxt(StrSubstNo(C_JobBlockedTxt, "Job No."));
                    end;

                    if Job.Status = Job.Status::Completed then begin
                        AddTestTxt(StrSubstNo(C_JobStatusTxt, "Job No.", Job.Status));
                    end;

                    if "Currency Code" <> '' then begin
                        AddTestTxt(C_CurrencyNotSupportedTxt);
                    end;

                    if DoUpdate then begin
                        TestField("Currency Code", '');
                        UpdateLedgerEntryPrices("Job Ledger Entry");
                        if CommitAfterNoOfRecord <> 0 then begin
                            if CommitCounter >= CommitAfterNoOfRecord then begin
                                Commit;
                                CommitCounter := 0;
                            end;
                        end;
                    end;

                    if NoCorrectionDocumentNeeded then begin
                        CurrReport.Skip;
                    end;
                end;

                trigger OnPostDataItem()
                begin
                    SingleInstanceMgt.SetSkipJobChecksForAdditionCalculation(false);
                end;

                trigger OnPreDataItem()
                begin
                    TotalNoOfRecords := Count;
                    ProgressCounter := 0;
                    UpdateProgressDlgJLECount;
                end;
            }

            trigger OnAfterGetRecord()
            begin
                UpdateProgressDlgJob;
            end;
        }
        dataitem(StaticData; "Integer")
        {
            DataItemTableView = SORTING(Number);
            MaxIteration = 1;
            column(CompanyName; CompanyName)
            {
            }
            column(JobLedgerEntryFilter; Job.GetFilters + ', ' + "Job Ledger Entry".GetFilters)
            {
            }
            column(PrintNoDocument; NoCorrectionDocumentNeeded)
            {
            }
        }
    }

    requestpage
    {

        layout
        {
            area(content)
            {
                group(Optionen)
                {
                    Caption = 'Options';
                    field(DoUpdate; DoUpdate)
                    {
                        Caption = 'Save Update';

                        trigger OnValidate()
                        begin
                            if not DoUpdate then begin
                                NoCorrectionDocumentNeeded := false;
                                CommitAfterNoOfRecord := 0;
                            end;
                        end;
                    }
                    field(NoCorrectionDocumentNeeded; NoCorrectionDocumentNeeded)
                    {
                        Caption = 'No Correction Document Needed (No View of Changes)';
                        Editable = DoUpdate;
                    }
                    field(CommitAfterNoOfRecord; CommitAfterNoOfRecord)
                    {
                        Caption = 'Commit after every nth record';
                        Editable = DoUpdate;
                        MinValue = 0;
                    }
                }
            }
        }

        actions
        {
        }

        trigger OnOpenPage()
        begin
            DoUpdate := false;
        end;
    }

    labels
    {
        NewDirectCostLbl = 'New Direct Unit Cost';
        NewCostLbl = 'New Unit Cost';
        NewTotalCostLbl = 'New Total Cost';
        StatusTxtLbl = 'Status';
        ReportCaptionLbl = 'Recalculation Unit Costs';
        PriceChangedCaptionLbl = 'Price Changed';
    }

    trigger OnPostReport()
    begin
        CloseProgressDlg;
    end;

    trigger OnPreReport()
    begin
        OpenProgressDlg;
        UserSetup.Get(UserId);
        if DoUpdate then begin
            UserSetup.TestField("Update Prices In Entries", true);
        end;
        GLSetup.Get;

        AllowPostingFrom := UserSetup."Allow Posting From";
        AllowPostingTo := UserSetup."Allow Posting To";
        if (AllowPostingFrom = 0D) and
           (AllowPostingTo = 0D)
        then begin
            AllowPostingFrom := GLSetup."Allow Posting From";
            AllowPostingTo := GLSetup."Allow Posting To";
        end;
        if AllowPostingTo = 0D then begin
            AllowPostingTo := 99991231D;
        end;
    end;

    var
        UserSetup: Record "User Setup";
        GLSetup: Record "General Ledger Setup";
        SingleInstanceMgt: Codeunit "Single Instance Mgt";
        ProgressWindow: Dialog;
        TestTxt: Text;
        OldDirectUnitCost: Decimal;
        OldUnitCost: Decimal;
        OldTotalCost: Decimal;
        C_TotalCostDifferTxt: Label 'Quantity * price should correspond to %1, but corresponds to %2. Check case.';
        NewDirectUnitCost: Decimal;
        NewUnitCost: Decimal;
        NewTotalCost: Decimal;
        C_PostingDateTxt: Label 'Posting Date %1 is not allowed.';
        AllowPostingFrom: Date;
        AllowPostingTo: Date;
        [InDataSet]
        DoUpdate: Boolean;
        C_JobStatusTxt: Label 'Job %1 has Status %2.';
        C_JobBlockedTxt: Label 'Job %1 is blocked.';
        C_CurrencyNotSupportedTxt: Label 'Entries with Currency are not supported actually.';
        NoCorrectionDocumentNeeded: Boolean;
        CommitAfterNoOfRecord: Integer;
        TotalNoOfRecords: Integer;
        ProgressCounter: Integer;
        CommitCounter: Integer;
        C_ProgressTxt: Label 'Check and update Job Ledger entries:\#################1\@@@@@@@@@@@@@@@@@2 von\#################3';
        LastUpdate: DateTime;

    local procedure AddTestTxt(NewTxtPar: Text)
    begin
        if TestTxt <> '' then begin
            TestTxt := TestTxt + ', ' + NewTxtPar;
        end else begin
            TestTxt := NewTxtPar;
        end;
    end;

    local procedure AllowedPostingDate(PostingDatePar: Date): Boolean
    begin
        exit(
          (PostingDatePar >= AllowPostingFrom) and
          (PostingDatePar <= AllowPostingTo));
    end;

    local procedure FindNewCost(var JobLedgerEntryVar: Record "Job Ledger Entry"; NewUnitCostLCYVar: Decimal)
    var
        JobJournalLineLoc: Record "Job Journal Line";
    begin
        SingleInstanceMgt.SetSkipJobChecksForAdditionCalculation(true);
        JobJournalLineLoc.Init;
        JobJournalLineLoc.Validate("Posting Date", JobLedgerEntryVar."Posting Date");
        JobJournalLineLoc.Validate("Job No.", JobLedgerEntryVar."Job No.");
        JobJournalLineLoc."Work Package Code" := JobLedgerEntryVar."Work Package Code";
        JobJournalLineLoc."Phase Code" := JobLedgerEntryVar."Phase Code";
        JobJournalLineLoc."Task Code" := JobLedgerEntryVar."Task Code";
        JobJournalLineLoc."Step Code" := JobLedgerEntryVar."Step Code";
        JobJournalLineLoc.Validate("Work Package Code");
        JobJournalLineLoc.Validate(Type, JobLedgerEntryVar.Type);
        JobJournalLineLoc.Validate("No.", JobLedgerEntryVar."No.");
        JobJournalLineLoc.Validate("Gen. Prod. Posting Group", JobLedgerEntryVar."Gen. Prod. Posting Group");
        JobJournalLineLoc.Validate(Quantity, JobLedgerEntryVar.Quantity);
        JobJournalLineLoc.Validate("Unit of Measure Code", JobLedgerEntryVar."Unit of Measure Code");
        JobJournalLineLoc.Validate("Direct Unit Cost (LCY)", JobLedgerEntryVar."Direct Unit Cost (LCY)");

        NewDirectUnitCost := JobJournalLineLoc."Direct Unit Cost (LCY)";
        NewUnitCostLCYVar := JobJournalLineLoc."Unit Cost (LCY)";
        NewUnitCost := JobJournalLineLoc."Unit Cost";
        NewTotalCost := JobJournalLineLoc."Total Cost";
    end;

    local procedure UpdateLedgerEntryPrices(var JobLedgerEntryVar: Record "Job Ledger Entry")
    var
        JobLedgerEntryLoc: Record "Job Ledger Entry";
        ResLedgerEntryLoc: Record "Res. Ledger Entry";
    begin
        JobLedgerEntryLoc.Get(JobLedgerEntryVar."Entry No.");
        JobLedgerEntryLoc."Direct Unit Cost (LCY)" := NewDirectUnitCost;
        JobLedgerEntryLoc."Unit Cost" := NewUnitCost;
        JobLedgerEntryLoc."Unit Cost (LCY)" := NewUnitCost;
        JobLedgerEntryLoc."Original Unit Cost" := NewUnitCost;
        JobLedgerEntryLoc."Original Unit Cost (LCY)" := NewUnitCost;
        JobLedgerEntryLoc."Total Cost" := NewTotalCost;
        JobLedgerEntryLoc."Total Cost (LCY)" := NewTotalCost;
        JobLedgerEntryLoc."Total Cost" := NewTotalCost;
        JobLedgerEntryLoc."HGB Total Cost (LCY)" := NewTotalCost;
        JobLedgerEntryLoc."Original Total Cost" := NewTotalCost;
        JobLedgerEntryLoc."Original Total Cost (LCY)" := NewTotalCost;
        JobLedgerEntryLoc."Price Source Document No." := JobLedgerEntryVar."Document No.";
        JobLedgerEntryLoc.Modify(false);

        JobLedgerEntryLoc.TestField(Type, JobLedgerEntryLoc.Type::Resource);
        if JobLedgerEntryLoc.Type = JobLedgerEntryLoc.Type::Resource then begin
            JobLedgerEntryLoc.TestField("Ledger Entry Type", JobLedgerEntryLoc."Ledger Entry Type"::Resource);
            JobLedgerEntryLoc.TestField("Ledger Entry No.");

            ResLedgerEntryLoc.Get(JobLedgerEntryLoc."Ledger Entry No.");

            ResLedgerEntryLoc."Total Cost" := NewTotalCost;
            ResLedgerEntryLoc."Unit Cost" := NewUnitCost;
            ResLedgerEntryLoc.Modify(false);
        end;
    end;

    local procedure OpenProgressDlg()
    begin
        if not GuiAllowed then begin
            exit;
        end;
        ProgressWindow.Open(C_ProgressTxt);
    end;

    local procedure UpdateProgressDlgJob()
    begin
        if not GuiAllowed then begin
            exit;
        end;
        ProgressWindow.Update(1, Job."No.");
    end;

    local procedure UpdateProgressDlgJLECount()
    begin
        if not GuiAllowed then begin
            exit;
        end;
        ProgressWindow.Update(3, TotalNoOfRecords);
    end;

    local procedure UpdateProgressDlg()
    begin
        if not GuiAllowed then begin
            exit;
        end;
        // Update twice a second
        if LastUpdate <> 0DT then begin
            if CurrentDateTime - LastUpdate < 500 then begin
                exit;
            end;
        end;
        ProgressWindow.Update(2, Round((ProgressCounter / TotalNoOfRecords) * 10000, 1));
        LastUpdate := CurrentDateTime;
    end;

    local procedure CloseProgressDlg()
    begin
        if not GuiAllowed then begin
            exit;
        end;
        ProgressWindow.Close;
    end;
}

