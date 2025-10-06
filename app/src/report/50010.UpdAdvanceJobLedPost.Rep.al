report 50010 "HISUpd. Advance Job Led. Post."
{
    ApplicationArea = All;
    Caption = 'Update Advance Job Ledger Posting Groups';
    Permissions = tabledata KVSADVAdvanceJobLedgerEntry = rm,
                  tabledata Company = r;
    ProcessingOnly = true;
    UsageCategory = Tasks;

    dataset
    {
        dataitem(Company; Company)
        {
            DataItemTableView = sorting(Name) where("Evaluation Company" = const(false));

            trigger OnPreDataItem()
            begin
                CompanyCounter := 0;
                TotalCompanies := Count();

                if TotalCompanies = 0 then
                    Error(NoCompaniesFoundErr);

                Window.Open(CompanyProgressDialogTxt);

                // Initialize global counters
                TotalUpdatedCounter := 0;
                TotalRecordCounter := 0;
                TotalNotFoundCounter := 0;
                TotalNoUpdateNeededCounter := 0;
            end;

            trigger OnAfterGetRecord()
            begin
                CompanyCounter += 1;
                Window.Update(1, Name);
                Window.Update(2, Round(CompanyCounter / TotalCompanies * 10000, 1));

                // Process this company
                ProcessCompany(Name);
            end;

            trigger OnPostDataItem()
            begin
                Window.Close();
                Message(FinalCompletionMessageTxt, CompanyCounter, TotalUpdatedCounter, TotalRecordCounter, TotalNotFoundCounter, TotalNoUpdateNeededCounter);
            end;
        }
        dataitem(AdvanceJobLedgerEntry; KVSADVAdvanceJobLedgerEntry)
        {
            RequestFilterFields = "Posting Date", "Document No.", "Entry No.", "Job No.";

            trigger OnPreDataItem()
            begin
                // This dataitem is only used for the RequestFilterFields
                // Actual processing is done in ProcessCompany procedure
                CurrReport.Break();
            end;
        }
    }

    requestpage
    {
        SaveValues = true;

        layout
        {
            area(content)
            {
                group(Options)
                {
                    Caption = 'Options';

                    field(OverwriteExisting; OverwriteExistingValues)
                    {
                        ApplicationArea = All;
                        Caption = 'Overwrite Existing Values';
                        ToolTip = 'Specifies whether to overwrite existing posting group values or only update empty fields.';
                    }

                    field(ShowDetails; ShowDetailedLog)
                    {
                        ApplicationArea = All;
                        Caption = 'Show Detailed Log';
                        ToolTip = 'Specifies whether to show detailed information about each processed record.';
                    }
                }
            }
        }
    }

    var
        Window: Dialog;
        CompanyCounter: Integer;
        TotalCompanies: Integer;
        TotalUpdatedCounter: Integer;
        TotalRecordCounter: Integer;
        TotalNotFoundCounter: Integer;
        TotalNoUpdateNeededCounter: Integer;
        OverwriteExistingValues: Boolean;
        ShowDetailedLog: Boolean;

        CompanyProgressDialogTxt: Label 'Processing Companies...\Current Company: #1##################\Progress: #2########## %';
        ProgressDialogTxt: Label 'Processing Advance Job Ledger Entries...\Progress: #1########## %\Current Document: #2##################';
        FinalCompletionMessageTxt: Label 'Processing completed for %1 companies.\Total: %2 of %3 records updated successfully.\%4 records had no matching G/L or VAT entries.\%5 records needed no update.', Comment = '%1 = companies, %2 = updated records, %3 = total records, %4 = not found records, %5 = no update needed records';
        NoCompaniesFoundErr: Label 'No companies found to process.';
        CompanySummaryMsg: Label 'Company %1: %2 of %3 records updated | %4 no entries found | %5 no update needed', Comment = '%1 = Company Name, %2 = updated records, %3 = total records, %4 = not found records, %5 = no update needed records';

    local procedure ProcessCompany(CompanyName: Text[30])
    var
        CompanyAdvanceJobLedgerEntry: Record KVSADVAdvanceJobLedgerEntry;
        CompanyRecordCounter: Integer;
        CompanyUpdatedCounter: Integer;
        CompanyNotFoundCounter: Integer;
        CompanyNoUpdateNeededCounter: Integer;
        CompanyTotalRecords: Integer;
        DetailWindow: Dialog;
    begin
        // Change to the specified company
        CompanyAdvanceJobLedgerEntry.ChangeCompany(CompanyName);

        // Apply filters from the request page
        CompanyAdvanceJobLedgerEntry.CopyFilters(AdvanceJobLedgerEntry);

        // Count total records in this company
        CompanyTotalRecords := CompanyAdvanceJobLedgerEntry.Count();

        if CompanyTotalRecords = 0 then
            exit; // Skip this company if no records found

        // Open detail progress dialog
        DetailWindow.Open(ProgressDialogTxt);

        CompanyRecordCounter := 0;
        CompanyUpdatedCounter := 0;
        CompanyNotFoundCounter := 0;
        CompanyNoUpdateNeededCounter := 0;

        // Process all records in this company
        if CompanyAdvanceJobLedgerEntry.FindSet() then
            repeat
                CompanyRecordCounter += 1;
                if CompanyRecordCounter Mod 100 = 0 then begin
                    DetailWindow.Update(1, Round(CompanyRecordCounter / CompanyTotalRecords * 10000, 1));
                    DetailWindow.Update(2, CompanyAdvanceJobLedgerEntry."Document No.");
                end;

                case UpdatePostingGroupsForRecord(CompanyAdvanceJobLedgerEntry, CompanyName) of
                    1:
                        CompanyUpdatedCounter += 1; // Updated
                    0:
                        CompanyNotFoundCounter += 1; // No entries found
                    -1:
                        CompanyNoUpdateNeededCounter += 1; // No update needed
                end;

            until CompanyAdvanceJobLedgerEntry.Next() = 0;

        DetailWindow.Close();

        // Show summary for this company if detailed logging is enabled
        if ShowDetailedLog then
            Message(CompanySummaryMsg, CompanyName, CompanyUpdatedCounter, CompanyRecordCounter, CompanyNotFoundCounter, CompanyNoUpdateNeededCounter);

        // Update total counters
        TotalRecordCounter += CompanyRecordCounter;
        TotalUpdatedCounter += CompanyUpdatedCounter;
        TotalNotFoundCounter += CompanyNotFoundCounter;
        TotalNoUpdateNeededCounter += CompanyNoUpdateNeededCounter;
    end;

    local procedure UpdatePostingGroupsForRecord(var CompanyAdvanceJobLedgerEntry: Record KVSADVAdvanceJobLedgerEntry; CompanyName: Text[30]): Integer
    var
        GLEntry: Record "G/L Entry";
        VATEntry: Record "VAT Entry";
        IsUpdated: Boolean;
        GLEntryFound: Boolean;
        VATEntryFound: Boolean;
    begin
        IsUpdated := false;
        GLEntryFound := false;
        VATEntryFound := false;

        // Change company for G/L and VAT entries
        GLEntry.ChangeCompany(CompanyName);
        VATEntry.ChangeCompany(CompanyName);

        // First try to find matching G/L Entry
        // Only search for G/L entries if general posting groups need updating
        if NeedsGeneralPostingGroups(CompanyAdvanceJobLedgerEntry) then begin
            GLEntry.SetRange("Posting Date", CompanyAdvanceJobLedgerEntry."Posting Date");
            GLEntry.SetRange("Document No.", CompanyAdvanceJobLedgerEntry."Document No.");
            GLEntry.SetRange(Amount, CompanyAdvanceJobLedgerEntry."Total Price (LCY)");
            if CompanyAdvanceJobLedgerEntry."G/L Account No." <> '' then
                GLEntry.SetRange("G/L Account No.", CompanyAdvanceJobLedgerEntry."G/L Account No.");

            if GLEntry.IsEmpty() then begin
                GLEntry.SetRange(Amount);
                GLEntry.SetFilter("Gen. Bus. Posting Group", '<>%1', '');
            end;
            if GLEntry.FindFirst() then begin
                GLEntryFound := true;
                IsUpdated := UpdateFromGLEntry(GLEntry, CompanyAdvanceJobLedgerEntry);
            end;
        end;

        // check VAT Entry
        if NeedsVATPostingGroups(CompanyAdvanceJobLedgerEntry) then begin
            VATEntry.SetRange("Posting Date", CompanyAdvanceJobLedgerEntry."Posting Date");
            VATEntry.SetRange("Document No.", CompanyAdvanceJobLedgerEntry."Document No.");
            VATEntry.SetRange(Base, CompanyAdvanceJobLedgerEntry."Total Price (LCY)");
            if not VATEntry.FindFirst() then
                VATEntry.SetRange(Base, -CompanyAdvanceJobLedgerEntry."Total Price (LCY)");

            if VATEntry.FindFirst() then begin
                VATEntryFound := true;
                if UpdateFromVATEntry(VATEntry, CompanyAdvanceJobLedgerEntry) then
                    IsUpdated := true;
            end;
        end;

        // Return status: 1 = Updated, 0 = No entries found, -1 = No update needed
        if IsUpdated then
            exit(1);

        if (NeedsGeneralPostingGroups(CompanyAdvanceJobLedgerEntry) and not GLEntryFound) or
            (NeedsVATPostingGroups(CompanyAdvanceJobLedgerEntry) and not VATEntryFound)
        then
            exit(0); // Entries were needed but not found

        exit(-1); // No update needed
    end;

    local procedure UpdateFromGLEntry(GLEntry: Record "G/L Entry"; var AdvanceJobLedgerEntryLocal: Record KVSADVAdvanceJobLedgerEntry): Boolean
    var
        IsModified: Boolean;
    begin
        IsModified := false;

        // Update Gen. Bus. Posting Group
        if (OverwriteExistingValues or (AdvanceJobLedgerEntryLocal."Gen. Bus. Posting Group" = '')) and
           (GLEntry."Gen. Bus. Posting Group" <> '') and
           (AdvanceJobLedgerEntryLocal."Gen. Bus. Posting Group" <> GLEntry."Gen. Bus. Posting Group") then begin
            AdvanceJobLedgerEntryLocal."Gen. Bus. Posting Group" := GLEntry."Gen. Bus. Posting Group";
            IsModified := true;
        end;

        // Update Gen. Prod. Posting Group
        if (OverwriteExistingValues or (AdvanceJobLedgerEntryLocal."Gen. Prod. Posting Group" = '')) and
           (GLEntry."Gen. Prod. Posting Group" <> '') and
           (AdvanceJobLedgerEntryLocal."Gen. Prod. Posting Group" <> GLEntry."Gen. Prod. Posting Group") then begin
            AdvanceJobLedgerEntryLocal."Gen. Prod. Posting Group" := GLEntry."Gen. Prod. Posting Group";
            IsModified := true;
        end;

        if IsModified then
            AdvanceJobLedgerEntryLocal.Modify(false);

        exit(IsModified);
    end;

    local procedure UpdateFromVATEntry(VATEntry: Record "VAT Entry"; var AdvanceJobLedgerEntryLocal: Record KVSADVAdvanceJobLedgerEntry): Boolean
    var
        IsModified: Boolean;
    begin
        IsModified := false;

        // Update VAT Bus. Posting Group
        if (OverwriteExistingValues or (AdvanceJobLedgerEntryLocal."VAT Bus. Posting Group" = '')) and
           (VATEntry."VAT Bus. Posting Group" <> '') and
           (AdvanceJobLedgerEntryLocal."VAT Bus. Posting Group" <> VATEntry."VAT Bus. Posting Group") then begin
            AdvanceJobLedgerEntryLocal."VAT Bus. Posting Group" := VATEntry."VAT Bus. Posting Group";
            IsModified := true;
        end;

        // Update VAT Prod. Posting Group
        if (OverwriteExistingValues or (AdvanceJobLedgerEntryLocal."VAT Prod. Posting Group" = '')) and
           (VATEntry."VAT Prod. Posting Group" <> '') and
           (AdvanceJobLedgerEntryLocal."VAT Prod. Posting Group" <> VATEntry."VAT Prod. Posting Group") then begin
            AdvanceJobLedgerEntryLocal."VAT Prod. Posting Group" := VATEntry."VAT Prod. Posting Group";
            IsModified := true;
        end;

        if IsModified then
            AdvanceJobLedgerEntryLocal.Modify(false);

        exit(IsModified);
    end;

    local procedure NeedsVATPostingGroups(AdvanceJobLedgerEntryLocal: Record KVSADVAdvanceJobLedgerEntry): Boolean
    begin
        exit((AdvanceJobLedgerEntryLocal."VAT Bus. Posting Group" = '') or
             (AdvanceJobLedgerEntryLocal."VAT Prod. Posting Group" = '') or
             OverwriteExistingValues);
    end;

    local procedure NeedsGeneralPostingGroups(AdvanceJobLedgerEntryLocal: Record KVSADVAdvanceJobLedgerEntry): Boolean
    begin
        exit((AdvanceJobLedgerEntryLocal."Gen. Bus. Posting Group" = '') or
             (AdvanceJobLedgerEntryLocal."Gen. Prod. Posting Group" = '') or
             OverwriteExistingValues);
    end;
}