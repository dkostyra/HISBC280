report 50501 "HISUpdate Job Prices"
{
    ApplicationArea = All;
    Caption = 'Update Job Prices';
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
    Permissions = tabledata "Job Ledger Entry" = rm,
                  tabledata "Res. Ledger Entry" = rm;
    RDLCLayout = './src/layout/UpdateJobPrices.rdlc';

    dataset
    {
        dataitem(Job; Job)
        {
            PrintOnlyIfDetail = true;
            RequestFilterFields = "No.", Status, "KVSPSAJob Type";
            dataitem("Job Ledger Entry"; "Job Ledger Entry")
            {
                DataItemLink = "Job No." = field("No.");
                DataItemTableView = sorting("Job No.", "Posting Date") where("Entry Type" = const(Usage));
                RequestFilterFields = "Posting Date", "Job No.", Type, "No.";
                column(DirectUnitCost_JLE; "Direct Unit Cost (LCY)")
                {
                    IncludeCaption = true;
                }
                column(DocNo_JLE; "Document No.")
                {
                    IncludeCaption = true;
                }
                column(EntryNo_JLE; "Entry No.")
                {
                    IncludeCaption = true;
                }
                column(JobNo_Job; "Job No.")
                {
                    IncludeCaption = true;
                }
                column(NewDirectUnitCost_JLE; NewDirectUnitCost) { }
                column(NewTotalCost_JLE; NewTotalCost) { }
                column(NewUnitCost_JLE; NewUnitCost) { }
                column(No_JLE; "No.")
                {
                    IncludeCaption = true;
                }
                column(PostingDate_JLE; "Posting Date")
                {
                    IncludeCaption = true;
                }
                column(PriceChanged_JLE; "Total Cost" <> NewTotalCost) { }
                column(StatusTxt_JLE; TestTxt) { }
                column(TotalCost_JLE; "Total Cost")
                {
                    IncludeCaption = true;
                }
                column(Type_JLE; Type)
                {
                    IncludeCaption = true;
                }
                column(UnitCost_JLE; "Unit Cost")
                {
                    IncludeCaption = true;
                }
                column(WorkPackage_JLE; "KVSPSAWork Package Code")
                {
                    IncludeCaption = true;
                }

                trigger OnAfterGetRecord()
                var
                    NewUnitCostLCYLoc: Decimal;
                begin
                    ProgressCounter := ProgressCounter + 1;
                    UpdateProgressDlg();
                    if CommitAfterNoOfRecord <> 0 then
                        CommitCounter := CommitCounter + 1;

                    if ("Entry Type" <> "Entry Type"::Usage) or
                       ("Document No." <> '')
                    then
                        CurrReport.Skip();

                    OldDirectUnitCost := "Direct Unit Cost (LCY)";
                    OldUnitCost := "Unit Cost";
                    OldTotalCost := "Total Cost";

                    TestTxt := '';

                    FindNewCost("Job Ledger Entry", NewUnitCostLCYLoc);

                    if (NewUnitCost = "Unit Cost") and
                       (NewUnitCostLCYLoc = "Unit Cost (LCY)") and
                       (NewDirectUnitCost = "Direct Unit Cost (LCY)") and
                       (TestTxt = '')
                    then
                        CurrReport.Skip();

                    // Test old Entry Consistency
                    if Quantity <> 0 then
                        if Round(Quantity * "Unit Cost", 0.01) <> "Total Cost" then
                            AddTestTxt(StrSubstNo(C_TotalCostDifferTxt, "Total Cost", Round(Quantity * "Unit Cost"), 0.01));
                    if not AllowedPostingDate("Posting Date") then begin
                        AddTestTxt(StrSubstNo(C_PostingDateTxt, "Posting Date"));
                        if DoUpdate then
                            Error(C_PostingDateTxt, "Posting Date");
                    end;

                    if Job.Blocked <> Job.Blocked::" " then
                        AddTestTxt(StrSubstNo(C_JobBlockedTxt, "Job No."));

                    if Job.Status = Job.Status::Completed then
                        AddTestTxt(StrSubstNo(C_JobStatusTxt, "Job No.", Job.Status));

                    if "Currency Code" <> '' then
                        AddTestTxt(C_CurrencyNotSupportedTxt);

                    if DoUpdate then begin
                        TestField("Currency Code", '');
                        UpdateLedgerEntryPrices("Job Ledger Entry");
                        if CommitAfterNoOfRecord <> 0 then
                            if CommitCounter >= CommitAfterNoOfRecord then begin
                                Commit();
                                CommitCounter := 0;
                            end;
                    end;

                    if NoCorrectionDocumentNeeded then
                        CurrReport.Skip();
                end;

                trigger OnPostDataItem()
                begin
                    SingleInstanceMgt.SetSkipJobChecksForAdditionCalculation(false);
                end;

                trigger OnPreDataItem()
                begin
                    TotalNoOfRecords := Count;
                    ProgressCounter := 0;
                    UpdateProgressDlgJLECount();
                end;
            }

            trigger OnAfterGetRecord()
            begin
                UpdateProgressDlgJob();
            end;
        }
        dataitem(StaticData; "Integer")
        {
            DataItemTableView = sorting(Number);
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
            area(Content)
            {
                group(Optionen)
                {
                    Caption = 'Options';
                    field(DoUpdate; DoUpdate)
                    {
                        ApplicationArea = All;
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
                        ApplicationArea = All;
                        Caption = 'No Correction Document Needed (No View of Changes)';
                        Editable = DoUpdate;
                    }
                    field(CommitAfterNoOfRecord; CommitAfterNoOfRecord)
                    {
                        ApplicationArea = All;
                        Caption = 'Commit after every nth record';
                        Editable = DoUpdate;
                        MinValue = 0;
                    }
                }
            }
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
        CloseProgressDlg();
    end;

    trigger OnPreReport()
    begin
        OpenProgressDlg();
        UserSetup.Get(UserId);
        if DoUpdate then
            UserSetup.TestField("HISUpdate Prices In Entries", true);
        GLSetup.Get();

        AllowPostingFrom := UserSetup."Allow Posting From";
        AllowPostingTo := UserSetup."Allow Posting To";
        if (AllowPostingFrom = 0D) and
           (AllowPostingTo = 0D)
        then begin
            AllowPostingFrom := GLSetup."Allow Posting From";
            AllowPostingTo := GLSetup."Allow Posting To";
        end;
        if AllowPostingTo = 0D then
            AllowPostingTo := 99991231D;
    end;

    var
        GLSetup: Record "General Ledger Setup";
        UserSetup: Record "User Setup";
        SingleInstanceMgt: Codeunit HISSingleInstanceManagement;
        DoUpdate: Boolean;
        NoCorrectionDocumentNeeded: Boolean;
        AllowPostingFrom: Date;
        AllowPostingTo: Date;
        LastUpdate: DateTime;
        NewDirectUnitCost: Decimal;
        NewTotalCost: Decimal;
        NewUnitCost: Decimal;
        OldDirectUnitCost: Decimal;
        OldTotalCost: Decimal;
        OldUnitCost: Decimal;
        ProgressWindow: Dialog;
        CommitAfterNoOfRecord: Integer;
        CommitCounter: Integer;
        ProgressCounter: Integer;
        TotalNoOfRecords: Integer;
        C_CurrencyNotSupportedTxt: Label 'Entries with Currency are not supported actually.';
        C_JobBlockedTxt: Label 'Job %1 is blocked.';
        C_JobStatusTxt: Label 'Job %1 has Status %2.';
        C_PostingDateTxt: Label 'Posting Date %1 is not allowed.';
        C_ProgressTxt: Label 'Check and update Job Ledger entries:\#################1\@@@@@@@@@@@@@@@@@2 von\#################3';
        C_TotalCostDifferTxt: Label 'Quantity * price should correspond to %1, but corresponds to %2. Check case.';
        TestTxt: Text;

    local procedure AddTestTxt(NewTxtPar: Text)
    begin
        if TestTxt <> '' then
            TestTxt := TestTxt + ', ' + NewTxtPar
        else
            TestTxt := NewTxtPar;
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
        JobJournalLineLoc.Init();
        JobJournalLineLoc.Validate("Posting Date", JobLedgerEntryVar."Posting Date");
        JobJournalLineLoc.Validate("Job No.", JobLedgerEntryVar."Job No.");
        JobJournalLineLoc."KVSPSAWork Package Code" := JobLedgerEntryVar."KVSPSAWork Package Code";
        JobJournalLineLoc."KVSPSAPhase Code" := JobLedgerEntryVar."KVSPSAPhase Code";
        JobJournalLineLoc."KVSPSATask Code" := JobLedgerEntryVar."KVSPSATask Code";
        JobJournalLineLoc."KVSPSAStep Code" := JobLedgerEntryVar."KVSPSAStep Code";
        JobJournalLineLoc.Validate("KVSPSAWork Package Code");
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
        JobLedgerEntryLoc."KVSPSAHGB Total Cost (LCY)" := NewTotalCost;
        JobLedgerEntryLoc."Original Total Cost" := NewTotalCost;
        JobLedgerEntryLoc."Original Total Cost (LCY)" := NewTotalCost;
        JobLedgerEntryLoc."HISPrice Source Document No." := JobLedgerEntryVar."Document No.";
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
        if not GuiAllowed then
            exit;
        ProgressWindow.Open(C_ProgressTxt);
    end;

    local procedure UpdateProgressDlgJob()
    begin
        if not GuiAllowed then
            exit;
        ProgressWindow.Update(1, Job."No.");
    end;

    local procedure UpdateProgressDlgJLECount()
    begin
        if not GuiAllowed then
            exit;
        ProgressWindow.Update(3, TotalNoOfRecords);
    end;

    local procedure UpdateProgressDlg()
    begin
        if not GuiAllowed then
            exit;
        // Update twice a second
        if LastUpdate <> 0DT then
            if CurrentDateTime - LastUpdate < 500 then
                exit;
        ProgressWindow.Update(2, Round((ProgressCounter / TotalNoOfRecords) * 10000, 1));
        LastUpdate := CurrentDateTime;
    end;

    local procedure CloseProgressDlg()
    begin
        if not GuiAllowed then
            exit;
        ProgressWindow.Close();
    end;
}
