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

                    field(UpdateGeneralPostingGroups; UpdateGeneralPostingGroupsVar)
                    {
                        ApplicationArea = All;
                        Caption = 'Update General Posting Groups';
                        ToolTip = 'Specifies whether to update Gen. Bus. Posting Group and Gen. Prod. Posting Group fields.';
                    }

                    field(UpdateVATPostingGroups; UpdateVATPostingGroupsVar)
                    {
                        ApplicationArea = All;
                        Caption = 'Update VAT Posting Groups';
                        ToolTip = 'Specifies whether to update VAT Bus. Posting Group and VAT Prod. Posting Group fields.';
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
        UpdateGeneralPostingGroupsVar: Boolean;
        UpdateVATPostingGroupsVar: Boolean;

        CompanyProgressDialogTxt: Label 'Processing Companies...\Current Company: #1##################\Progress: #2########## %';
        ProgressDialogTxt: Label 'Processing Advance Job Ledger Entries...\Progress: #1########## %\Current Document: #2##################';
        FinalCompletionMessageTxt: Label 'Processing completed for %1 companies.\Total: %2 of %3 records updated successfully.\%4 records had no matching G/L or VAT entries.\%5 records needed no update.', Comment = '%1 = companies, %2 = updated records, %3 = total records, %4 = not found records, %5 = no update needed records';
        NoCompaniesFoundErr: Label 'No companies found to process.';
        CompanySummaryMsg: Label 'Company %1: %2 of %3 records updated | %4 no entries found | %5 no update needed', Comment = '%1 = Company Name, %2 = updated records, %3 = total records, %4 = not found records, %5 = no update needed records';

    trigger OnInitReport()
    begin
        // Initialize default values for posting group updates
        UpdateGeneralPostingGroupsVar := true;
        UpdateVATPostingGroupsVar := true;
    end;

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
        if NeedsGeneralPostingGroups(CompanyAdvanceJobLedgerEntry) then
            IsUpdated := UpdateFromMigEntry(CompanyAdvanceJobLedgerEntry, CompanyName);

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

    local procedure UpdateFromMigEntry(var AdvanceJobLedgerEntryLocal: Record KVSADVAdvanceJobLedgerEntry; CompanyName: Text[30]): Boolean
    var
        TempRecordRef: RecordRef;
        AdvanceFieldRef: FieldRef;
        JobNoFieldRef: FieldRef;
        DescriptionFieldRef: FieldRef;
        ExternalDocNoFieldRef: FieldRef;
        TotalPriceLCYFieldRef: FieldRef;
        GenBusPostingGroupFieldRef: FieldRef;
        GenProdPostingGroupFieldRef: FieldRef;
        TypeFieldRef: FieldRef;
        NoFieldRef: FieldRef;
        LedgerEntryTypeFieldRef: FieldRef;
        LedgerEntryNoFieldRef: FieldRef;
        DocumentNoFieldRef: FieldRef;
        WorkPackageCodeFieldRef: FieldRef;
        TaskCodeFieldRef: FieldRef;
        StepCodeFieldRef: FieldRef;
        PhaseCodeFieldRef: FieldRef;
        ToDoNoFieldRef: FieldRef;
        Description: Text;
        GenBusPostingGroup: Code[20];
        GenProdPostingGroup: Code[20];
        IsModified: Boolean;
    begin
        IsModified := false;

        // Open table 56326 "TEMP 169" via RecordRef in the correct company
        TempRecordRef.Open(56326, false, CompanyName);

        // Get field references for filtering and data extraction
        TypeFieldRef := TempRecordRef.Field(5); // Type field
        NoFieldRef := TempRecordRef.Field(7); // No. field
        AdvanceFieldRef := TempRecordRef.Field(67420); // Advance field
        JobNoFieldRef := TempRecordRef.Field(2); // "Job No." field
        DescriptionFieldRef := TempRecordRef.Field(8); // Description field
        ExternalDocNoFieldRef := TempRecordRef.Field(84); // "External Document No." field
        TotalPriceLCYFieldRef := TempRecordRef.Field(15); // "Total Price (LCY)" field
        LedgerEntryTypeFieldRef := TempRecordRef.Field(1017); // Ledger Entry Type field
        LedgerEntryNoFieldRef := TempRecordRef.Field(1018); // Ledger Entry No. field
        DocumentNoFieldRef := TempRecordRef.Field(4); // Document No. field
        WorkPackageCodeFieldRef := TempRecordRef.Field(5025880); // Work Package Code field
        TaskCodeFieldRef := TempRecordRef.Field(5026045); // Task Code field
        StepCodeFieldRef := TempRecordRef.Field(5026046); // Step Code field
        PhaseCodeFieldRef := TempRecordRef.Field(5026044); // Phase Code field
        ToDoNoFieldRef := TempRecordRef.Field(5026361); // To-Do No. field

        // Set filters to find exactly one matching record
        AdvanceFieldRef.SetRange(true); // Filter on Advance = true

        // Apply additional filters based on current Advance Job Ledger Entry
        // Filter by Type = G/L Account and No. = G/L Account No.
        TypeFieldRef.SetRange(2); // Type = G/L Account (2) - OptionMembers = Resource(0),Item(1),"G/L Account"(2)
        if AdvanceJobLedgerEntryLocal."G/L Account No." <> '' then
            NoFieldRef.SetRange(AdvanceJobLedgerEntryLocal."G/L Account No."); // G/L Account No. in No. field
        if AdvanceJobLedgerEntryLocal."Job No." <> '' then
            JobNoFieldRef.SetRange(AdvanceJobLedgerEntryLocal."Job No.");
        if AdvanceJobLedgerEntryLocal."External Document No." <> '' then
            ExternalDocNoFieldRef.SetRange(AdvanceJobLedgerEntryLocal."External Document No.");
        if AdvanceJobLedgerEntryLocal."Document No." <> '' then
            DocumentNoFieldRef.SetRange(AdvanceJobLedgerEntryLocal."Document No."); // Document No.
        if AdvanceJobLedgerEntryLocal."KVSPSAADVWork Package Code" <> '' then
            WorkPackageCodeFieldRef.SetRange(AdvanceJobLedgerEntryLocal."KVSPSAADVWork Package Code"); // Work Package Code
        if AdvanceJobLedgerEntryLocal."KVSPSAADVTask Code" <> '' then
            TaskCodeFieldRef.SetRange(AdvanceJobLedgerEntryLocal."KVSPSAADVTask Code"); // Task Code
        if AdvanceJobLedgerEntryLocal."KVSPSAADVStep Code" <> '' then
            StepCodeFieldRef.SetRange(AdvanceJobLedgerEntryLocal."KVSPSAADVStep Code"); // Step Code
        if AdvanceJobLedgerEntryLocal."KVSPSAADVPhase Code" <> '' then
            PhaseCodeFieldRef.SetRange(AdvanceJobLedgerEntryLocal."KVSPSAADVPhase Code"); // Phase Code
        if AdvanceJobLedgerEntryLocal."KVSPSAADVBudget Line To-Do No." <> '' then
            ToDoNoFieldRef.SetRange(AdvanceJobLedgerEntryLocal."KVSPSAADVBudget Line To-Do No."); // To-Do No.
        TotalPriceLCYFieldRef.SetRange(AdvanceJobLedgerEntryLocal."Total Price (LCY)");

        // Check if exactly one record is found
        if not TempRecordRef.FindFirst() then begin
            // No record found with specific filters, try broader search without Type and No. filters
            TypeFieldRef.SetRange(); // Remove Type filter
            NoFieldRef.SetRange(); // Remove No. filter

            if not TempRecordRef.FindFirst() then begin
                TempRecordRef.Close();
                exit(false);
            end;
        end;

        // Process found record (either from specific or broader search)
        GenBusPostingGroupFieldRef := TempRecordRef.Field(80); // "Gen. Bus. Posting Group"
        GenProdPostingGroupFieldRef := TempRecordRef.Field(81); // "Gen. Prod. Posting Group"

        GenBusPostingGroup := Format(GenBusPostingGroupFieldRef.Value);
        GenProdPostingGroup := Format(GenProdPostingGroupFieldRef.Value);
        Description := Format(DescriptionFieldRef.Value);

        // Update Gen. Bus. Posting Group from TEMP 169
        if (OverwriteExistingValues or (AdvanceJobLedgerEntryLocal."Gen. Bus. Posting Group" = '')) and
           (GenBusPostingGroup <> '') and
           (AdvanceJobLedgerEntryLocal."Gen. Bus. Posting Group" <> GenBusPostingGroup) then begin
            AdvanceJobLedgerEntryLocal."Gen. Bus. Posting Group" := GenBusPostingGroup;
            IsModified := true;
        end;

        // Update Gen. Prod. Posting Group from TEMP 169
        if (OverwriteExistingValues or (AdvanceJobLedgerEntryLocal."Gen. Prod. Posting Group" = '')) and
           (GenProdPostingGroup <> '') and
           (AdvanceJobLedgerEntryLocal."Gen. Prod. Posting Group" <> GenProdPostingGroup) then begin
            AdvanceJobLedgerEntryLocal."Gen. Prod. Posting Group" := GenProdPostingGroup;
            IsModified := true;
        end;

        TempRecordRef.Close();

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
        exit(UpdateVATPostingGroupsVar and
             ((AdvanceJobLedgerEntryLocal."VAT Bus. Posting Group" = '') or
              (AdvanceJobLedgerEntryLocal."VAT Prod. Posting Group" = '') or
              OverwriteExistingValues));
    end;

    local procedure NeedsGeneralPostingGroups(AdvanceJobLedgerEntryLocal: Record KVSADVAdvanceJobLedgerEntry): Boolean
    begin
        exit(UpdateGeneralPostingGroupsVar and
             ((AdvanceJobLedgerEntryLocal."Gen. Bus. Posting Group" = '') or
              (AdvanceJobLedgerEntryLocal."Gen. Prod. Posting Group" = '') or
              OverwriteExistingValues));
    end;
}