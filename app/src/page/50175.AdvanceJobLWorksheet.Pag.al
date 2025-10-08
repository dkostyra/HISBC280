page 50175 "HISAdvance Job L. Worksheet"
{
    ApplicationArea = All;
    Caption = 'Advance Job Ledger Worksheet';
    PageType = Worksheet;
    SourceTable = KVSADVAdvanceJobLedgerEntry;
    SourceTableTemporary = true;
    UsageCategory = Tasks;
    DelayedInsert = true;
    MultipleNewLines = true;
    InsertAllowed = false;
    DeleteAllowed = false;
    ModifyAllowed = false;

    layout
    {
        area(content)
        {
            group(Filters)
            {
                Caption = 'Filters';
                field(CompanyFilter; CompanyFilterText)
                {
                    ApplicationArea = All;
                    Caption = 'Company Filter';
                    ToolTip = 'Specifies the company filter. Leave blank to show all companies.';

                    trigger OnValidate()
                    begin
                        ApplyFilters();
                    end;

                    trigger OnLookup(var Text: Text): Boolean
                    begin
                        exit(SelectCompanies(Text));
                    end;
                }
                field(VATProductPostingGroupFilter; VATProductPostingGroupFilterText)
                {
                    ApplicationArea = All;
                    Caption = 'VAT Product Posting Group Filter';
                    ToolTip = 'Specifies the VAT Product Posting Group filter.';

                    trigger OnValidate()
                    begin
                        ApplyFilters();
                    end;

                    trigger OnLookup(var Text: Text): Boolean
                    var
                        VATProductPostingGroup: Record "VAT Product Posting Group";
                    begin
                        if Page.RunModal(Page::"VAT Product Posting Groups", VATProductPostingGroup) = Action::LookupOK then begin
                            Text := VATProductPostingGroup.Code;
                            exit(true);
                        end;
                    end;
                }
                field(VATBusPostingGroupFilter; VATBusPostingGroupFilterText)
                {
                    ApplicationArea = All;
                    Caption = 'VAT Bus. Posting Group Filter';
                    ToolTip = 'Specifies the VAT Business Posting Group filter.';

                    trigger OnValidate()
                    begin
                        ApplyFilters();
                    end;

                    trigger OnLookup(var Text: Text): Boolean
                    var
                        VATBusPostingGroup: Record "VAT Business Posting Group";
                    begin
                        if Page.RunModal(Page::"VAT Business Posting Groups", VATBusPostingGroup) = Action::LookupOK then begin
                            Text := VATBusPostingGroup.Code;
                            exit(true);
                        end;
                    end;
                }
                field(GLAccountFilter; GLAccountFilterText)
                {
                    ApplicationArea = All;
                    Caption = 'G/L Account Filter';
                    ToolTip = 'Specifies the G/L Account filter.';

                    trigger OnValidate()
                    begin
                        ApplyFilters();
                    end;

                    trigger OnLookup(var Text: Text): Boolean
                    var
                        GLAccount: Record "G/L Account";
                    begin
                        if Page.RunModal(Page::"G/L Account List", GLAccount) = Action::LookupOK then begin
                            Text := GLAccount."No.";
                            exit(true);
                        end;
                    end;
                }
                field(EntryTypeFilter; EntryTypeFilterOption)
                {
                    ApplicationArea = All;
                    Caption = 'Entry Type Filter';
                    OptionCaption = ' ,Requested Advance,Clearing req. Adv.,Paid Advance,Clos. Credit Memo';
                    ToolTip = 'Specifies the entry type filter.';

                    trigger OnValidate()
                    begin
                        ApplyFilters();
                    end;
                }
                field(EntryNoFilter; EntryNoFilterText)
                {
                    ApplicationArea = All;
                    Caption = 'Entry No. Filter';
                    ToolTip = 'Specifies the entry number filter. Use standard filter syntax (e.g., 1000..2000 or 1000|2000).';

                    trigger OnValidate()
                    begin
                        ApplyFilters();
                    end;
                }
                field(NewVATBusPostingGroup; NewVATBusPostingGroupCode)
                {
                    ApplicationArea = All;
                    Caption = 'New VAT Bus. Posting Group';
                    ToolTip = 'Specifies the VAT Business Posting Group to be assigned to selected entries.';

                    trigger OnLookup(var Text: Text): Boolean
                    var
                        VATBusinessPostingGroup: Record "VAT Business Posting Group";
                    begin
                        if Page.RunModal(Page::"VAT Business Posting Groups", VATBusinessPostingGroup) = Action::LookupOK then begin
                            Text := VATBusinessPostingGroup.Code;
                            exit(true);
                        end;
                    end;
                }
                field(NewVATProductPostingGroup; NewVATProductPostingGroupCode)
                {
                    ApplicationArea = All;
                    Caption = 'New VAT Product Posting Group';
                    ToolTip = 'Specifies the VAT Product Posting Group to be assigned to selected entries.';

                    trigger OnLookup(var Text: Text): Boolean
                    var
                        VATProductPostingGroup: Record "VAT Product Posting Group";
                    begin
                        if Page.RunModal(Page::"VAT Product Posting Groups", VATProductPostingGroup) = Action::LookupOK then begin
                            Text := VATProductPostingGroup.Code;
                            exit(true);
                        end;
                    end;
                }
            }
            repeater(Control1)
            {
                field("Company Name"; Rec."HISCompany Name")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Entry No."; Rec."HISEntry No. Adv.")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Job No."; Rec."Job No.")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Posting Date"; Rec."Posting Date")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Document No."; Rec."Document No.")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Entry Type"; Rec."Entry Type")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("G/L Account No."; Rec."G/L Account No.")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("VAT Prod. Posting Group"; Rec."VAT Prod. Posting Group")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("VAT Bus. Posting Group"; Rec."VAT Bus. Posting Group")
                {
                    ApplicationArea = All;
                    Editable = true;
                    StyleExpr = VATBusPostingGroupStyle;
                }
                field("Gen. Bus. Posting Group"; Rec."Gen. Bus. Posting Group")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Gen. Prod. Posting Group"; Rec."Gen. Prod. Posting Group")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Total Price (LCY)"; Rec."Total Price (LCY)")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                    Editable = false;
                }
            }
        }
    }

    actions
    {
        area(processing)
        {
            action(LoadData)
            {
                ApplicationArea = All;
                Caption = 'Load Data';
                Image = Refresh;
                ToolTip = 'Load advance job ledger entries from all companies based on the current filters.';

                trigger OnAction()
                begin
                    LoadAdvanceJobLedgerEntries();
                end;
            }
            action(SetVATBusPostingGroup)
            {
                ApplicationArea = All;
                Caption = 'Set VAT Bus. Posting Group';
                Image = SetupLines;
                ToolTip = 'Set the VAT Business Posting Group for selected entries.';

                trigger OnAction()
                begin
                    SetVATBusPostingGroupForSelected();
                end;
            }
            action(UpdateAllVATBusPostingGroupAction)
            {
                ApplicationArea = All;
                Caption = 'Set VAT Bus. Posting Group for All';
                Image = UpdateDescription;
                ToolTip = 'Set the VAT Business Posting Group for all currently displayed entries.';

                trigger OnAction()
                begin
                    UpdateAllVATBusPostingGroup();
                end;
            }
            action(SetVATProductPostingGroup)
            {
                ApplicationArea = All;
                Caption = 'Set VAT Product Posting Group';
                Image = SetupLines;
                ToolTip = 'Set the VAT Product Posting Group for selected entries.';

                trigger OnAction()
                begin
                    SetVATProductPostingGroupForSelected();
                end;
            }
            action(UpdateAllVATProductPostingGroupAction)
            {
                ApplicationArea = All;
                Caption = 'Set VAT Product Posting Group for All';
                Image = UpdateDescription;
                ToolTip = 'Set the VAT Product Posting Group for all currently displayed entries.';

                trigger OnAction()
                begin
                    UpdateAllVATProductPostingGroup();
                end;
            }
            action(ClearFilters)
            {
                ApplicationArea = All;
                Caption = 'Clear Filters';
                Image = ClearFilter;
                ToolTip = 'Clear all filters and reload data.';

                trigger OnAction()
                begin
                    ClearAllFilters();
                end;
            }
        }
        area(Promoted)
        {
            group(Category_Process)
            {
                Caption = 'Process';

                actionref(LoadData_Promoted; LoadData)
                {
                }
                actionref(UpdateAllVATBusPostingGroup_Promoted; UpdateAllVATBusPostingGroupAction)
                {
                }
                actionref(UpdateAllVATProductPostingGroup_Promoted; UpdateAllVATProductPostingGroupAction)
                {
                }
            }
        }
    }

    trigger OnOpenPage()
    begin
        // Initialize temp table as company-agnostic
        Rec.Reset();
        if Rec.IsTemporary then
            Rec.DeleteAll();

        // Data will be loaded when first filter is applied
    end;

    trigger OnAfterGetRecord()
    begin
        SetVATBusPostingGroupStyle();
    end;

    var
        CompanyFilterText: Text[250];
        VATProductPostingGroupFilterText: Code[20];
        VATBusPostingGroupFilterText: Code[20];
        GLAccountFilterText: Code[20];
        NewVATBusPostingGroupCode: Code[20];
        NewVATProductPostingGroupCode: Code[20];
        EntryTypeFilterOption: Option " ","Requested Advance","Clearing req. Adv.","Paid Advance","Clos. Credit Memo";
        EntryNoFilterText: Text[250];
        VATBusPostingGroupStyle: Text;

    local procedure LoadAdvanceJobLedgerEntries()
    var
        Company: Record Company;
        AdvanceJobLedgerEntry: Record KVSADVAdvanceJobLedgerEntry;
        Window: Dialog;
        EntryNo: Integer;
        CompanyCount: Integer;
        CurrentCompany: Integer;
        WindowTxt: Label 'Loading data from companies...\Company: #1##################\Progress: #2########## %';
    begin
        // Clear existing data
        Rec.Reset();
        Rec.DeleteAll();

        // Get companies
        Company.SetRange("Evaluation Company", false);
        if CompanyFilterText <> '' then
            Company.SetFilter(Name, CompanyFilterText);

        CompanyCount := Company.Count();
        if CompanyCount = 0 then
            exit;

        Window.Open(WindowTxt);
        CurrentCompany := 0;

        if Company.FindSet() then
            repeat
                CurrentCompany += 1;
                Window.Update(1, Company.Name);
                Window.Update(2, Round(CurrentCompany / CompanyCount * 10000, 1));

                // Change to company and load data
                AdvanceJobLedgerEntry.ChangeCompany(Company.Name);

                // Apply filters
                if VATProductPostingGroupFilterText <> '' then
                    AdvanceJobLedgerEntry.SetFilter("VAT Prod. Posting Group", VATProductPostingGroupFilterText);
                if VATBusPostingGroupFilterText <> '' then
                    AdvanceJobLedgerEntry.SetFilter("VAT Bus. Posting Group", VATBusPostingGroupFilterText);
                if GLAccountFilterText <> '' then
                    AdvanceJobLedgerEntry.SetFilter("G/L Account No.", GLAccountFilterText);
                if EntryTypeFilterOption <> EntryTypeFilterOption::" " then
                    AdvanceJobLedgerEntry.SetRange("Entry Type", EntryTypeFilterOption);
                if EntryNoFilterText <> '' then
                    AdvanceJobLedgerEntry.SetFilter("HISEntry No. Adv.", EntryNoFilterText);

                if AdvanceJobLedgerEntry.FindSet() then
                    repeat
                        Rec.Init();
                        Rec.TransferFields(AdvanceJobLedgerEntry);
                        Rec."HISCompany Name" := Company.Name;
                        // Use combination of Company and Entry No. as primary key for temp table
                        EntryNo += 1;
                        Rec."Entry No." := EntryNo;
                        Rec."HISEntry No. Adv." := AdvanceJobLedgerEntry."Entry No.";
                        if not Rec.Insert() then
                            Rec.Modify();
                    until AdvanceJobLedgerEntry.Next() = 0;

            until Company.Next() = 0;

        Window.Close();
        CurrPage.Update(false);
    end;

    local procedure ApplyFilters()
    begin
        LoadAdvanceJobLedgerEntries();
    end;

    local procedure ClearAllFilters()
    begin
        CompanyFilterText := '';
        VATProductPostingGroupFilterText := '';
        VATBusPostingGroupFilterText := '';
        GLAccountFilterText := '';
        NewVATBusPostingGroupCode := '';
        NewVATProductPostingGroupCode := '';
        Clear(EntryTypeFilterOption);
        EntryNoFilterText := '';
        LoadAdvanceJobLedgerEntries();
        CurrPage.Update(false);
    end;

    local procedure SetVATBusPostingGroupForSelected()
    var
        SelectedAdvanceJobLedgerEntry: Record KVSADVAdvanceJobLedgerEntry;
        ActualAdvanceJobLedgerEntry: Record KVSADVAdvanceJobLedgerEntry;
        ConfirmManagement: Codeunit "Confirm Management";
        UpdateCount: Integer;
        ConfirmMsg: Label 'Do you want to set VAT Bus. Posting Group "%1" for selected entries?', Comment = '%1 = VAT Bus. Posting Group Code';
        SuccessMsg: Label '%1 entries have been updated successfully.', Comment = '%1 = Number of updated entries';
        NoSelectionMsg: Label 'No entries selected.';
        NoVATBusPostingGroupMsg: Label 'Please specify a VAT Bus. Posting Group first.';
    begin
        if NewVATBusPostingGroupCode = '' then begin
            Message(NoVATBusPostingGroupMsg);
            exit;
        end;

        CurrPage.SetSelectionFilter(SelectedAdvanceJobLedgerEntry);
        if not SelectedAdvanceJobLedgerEntry.FindSet() then begin
            Message(NoSelectionMsg);
            exit;
        end;

        if not ConfirmManagement.GetResponseOrDefault(StrSubstNo(ConfirmMsg, NewVATBusPostingGroupCode), true) then
            exit;

        repeat
            // Get the actual record from the correct company
            ActualAdvanceJobLedgerEntry.ChangeCompany(SelectedAdvanceJobLedgerEntry."HISCompany Name");
            if ActualAdvanceJobLedgerEntry.Get(SelectedAdvanceJobLedgerEntry."HISEntry No. Adv.") then begin
                ActualAdvanceJobLedgerEntry."VAT Bus. Posting Group" := NewVATBusPostingGroupCode;
                ActualAdvanceJobLedgerEntry.Modify(false);
                UpdateCount += 1;
            end;
        until SelectedAdvanceJobLedgerEntry.Next() = 0;

        Message(SuccessMsg, UpdateCount);
        LoadAdvanceJobLedgerEntries();
        CurrPage.Update(false);
    end;

    local procedure SetVATBusPostingGroupStyle()
    begin
        if (NewVATBusPostingGroupCode <> '') and (Rec."VAT Bus. Posting Group" <> NewVATBusPostingGroupCode) then
            VATBusPostingGroupStyle := 'Attention'
        else
            VATBusPostingGroupStyle := '';
    end;

    local procedure SelectCompanies(var Text: Text): Boolean
    var
        Company: Record Company;
        CompanySelectionPage: Page "HISCompany Selection";
        SelectedCompanies: Text;
    begin
        // Setup company filter for non-evaluation companies
        Company.SetRange("Evaluation Company", false);

        // Show company selection page
        CompanySelectionPage.SetTableView(Company);
        CompanySelectionPage.LookupMode(true);

        if CompanySelectionPage.RunModal() = Action::LookupOK then begin
            CompanySelectionPage.SetSelectionFilter(Company);

            // Build filter string from selected companies
            SelectedCompanies := '';
            if Company.FindSet() then
                repeat
                    if SelectedCompanies <> '' then
                        SelectedCompanies += '|';
                    SelectedCompanies += Company.Name;
                until Company.Next() = 0;

            Text := SelectedCompanies;
            exit(true);
        end;
        exit(false);
    end;

    local procedure UpdateAllVATBusPostingGroup()
    var
        TempAllAdvanceJobLedgerEntry: Record KVSADVAdvanceJobLedgerEntry temporary;
        ActualAdvanceJobLedgerEntry: Record KVSADVAdvanceJobLedgerEntry;
        ConfirmManagement: Codeunit "Confirm Management";
        UpdateCount: Integer;
        TotalCount: Integer;
        Window: Dialog;
        ConfirmMsg: Label 'Do you want to set VAT Bus. Posting Group "%1" for all %2 displayed entries?', Comment = '%1 = VAT Bus. Posting Group Code, %2 = Number of entries';
        SuccessMsg: Label '%1 of %2 entries have been updated successfully.', Comment = '%1 = Updated entries, %2 = Total entries';
        NoVATBusPostingGroupMsg: Label 'Please specify a VAT Bus. Posting Group first.';
        NoDataMsg: Label 'No entries to update.';
        ProgressTxt: Label 'Updating entries...\Progress: #1########## %\Company: #2##################\Entry: #3##########';
    begin
        if NewVATBusPostingGroupCode = '' then begin
            Message(NoVATBusPostingGroupMsg);
            exit;
        end;

        // Count total entries to update
        TempAllAdvanceJobLedgerEntry.Copy(Rec, true);
        TotalCount := TempAllAdvanceJobLedgerEntry.Count();

        if TotalCount = 0 then begin
            Message(NoDataMsg);
            exit;
        end;

        if not ConfirmManagement.GetResponseOrDefault(StrSubstNo(ConfirmMsg, NewVATBusPostingGroupCode, TotalCount), true) then
            exit;

        Window.Open(ProgressTxt);
        UpdateCount := 0;

        if TempAllAdvanceJobLedgerEntry.FindSet() then
            repeat
                Window.Update(1, Round((UpdateCount + 1) / TotalCount * 10000, 1));
                Window.Update(2, TempAllAdvanceJobLedgerEntry."HISCompany Name");
                Window.Update(3, TempAllAdvanceJobLedgerEntry."HISEntry No. Adv.");

                // Get the actual record from the correct company
                ActualAdvanceJobLedgerEntry.ChangeCompany(TempAllAdvanceJobLedgerEntry."HISCompany Name");
                if ActualAdvanceJobLedgerEntry.Get(TempAllAdvanceJobLedgerEntry."HISEntry No. Adv.") then begin
                    ActualAdvanceJobLedgerEntry."VAT Bus. Posting Group" := NewVATBusPostingGroupCode;
                    ActualAdvanceJobLedgerEntry.Modify(false);

                    // Update the temp record as well
                    TempAllAdvanceJobLedgerEntry."VAT Bus. Posting Group" := NewVATBusPostingGroupCode;
                    TempAllAdvanceJobLedgerEntry.Modify();

                    UpdateCount += 1;
                end;
            until TempAllAdvanceJobLedgerEntry.Next() = 0;

        Window.Close();
        Message(SuccessMsg, UpdateCount, TotalCount);
        CurrPage.Update(false);
    end;

    local procedure SetVATProductPostingGroupForSelected()
    var
        SelectedAdvanceJobLedgerEntry: Record KVSADVAdvanceJobLedgerEntry;
        ActualAdvanceJobLedgerEntry: Record KVSADVAdvanceJobLedgerEntry;
        ConfirmManagement: Codeunit "Confirm Management";
        UpdateCount: Integer;
        ConfirmMsg: Label 'Do you want to set VAT Product Posting Group "%1" for selected entries?', Comment = '%1 = VAT Product Posting Group Code';
        SuccessMsg: Label '%1 entries have been updated successfully.', Comment = '%1 = Number of updated entries';
        NoSelectionMsg: Label 'No entries selected.';
        NoVATProductPostingGroupMsg: Label 'Please specify a VAT Product Posting Group first.';
    begin
        if NewVATProductPostingGroupCode = '' then begin
            Message(NoVATProductPostingGroupMsg);
            exit;
        end;

        CurrPage.SetSelectionFilter(SelectedAdvanceJobLedgerEntry);
        if not SelectedAdvanceJobLedgerEntry.FindSet() then begin
            Message(NoSelectionMsg);
            exit;
        end;

        if not ConfirmManagement.GetResponseOrDefault(StrSubstNo(ConfirmMsg, NewVATProductPostingGroupCode), true) then
            exit;

        repeat
            // Get the actual record from the correct company
            ActualAdvanceJobLedgerEntry.ChangeCompany(SelectedAdvanceJobLedgerEntry."HISCompany Name");
            if ActualAdvanceJobLedgerEntry.Get(SelectedAdvanceJobLedgerEntry."HISEntry No. Adv.") then begin
                ActualAdvanceJobLedgerEntry."VAT Prod. Posting Group" := NewVATProductPostingGroupCode;
                ActualAdvanceJobLedgerEntry.Modify(false);
                UpdateCount += 1;
            end;
        until SelectedAdvanceJobLedgerEntry.Next() = 0;

        Message(SuccessMsg, UpdateCount);
        CurrPage.Update(false);
    end;

    local procedure UpdateAllVATProductPostingGroup()
    var
        TempAllAdvanceJobLedgerEntry: Record KVSADVAdvanceJobLedgerEntry temporary;
        ActualAdvanceJobLedgerEntry: Record KVSADVAdvanceJobLedgerEntry;
        ConfirmManagement: Codeunit "Confirm Management";
        Window: Dialog;
        UpdateCount, TotalCount : Integer;
        ConfirmMsg: Label 'Do you want to set VAT Product Posting Group "%1" for all %2 displayed entries?', Comment = '%1 = VAT Product Posting Group Code, %2 = Number of entries';
        SuccessMsg: Label '%1 of %2 entries have been updated successfully.', Comment = '%1 = Updated entries, %2 = Total entries';
        NoDataMsg: Label 'No entries to update.';
        NoVATProductPostingGroupMsg: Label 'Please specify a VAT Product Posting Group first.';
        ProgressTxt: Label 'Updating entries...\\Progress: #1########## %\\Company: #2##################\\Entry: #3##########';
    begin
        if NewVATProductPostingGroupCode = '' then begin
            Message(NoVATProductPostingGroupMsg);
            exit;
        end;

        // Count total entries to update
        TempAllAdvanceJobLedgerEntry.Copy(Rec, true);
        TotalCount := TempAllAdvanceJobLedgerEntry.Count();

        if TotalCount = 0 then begin
            Message(NoDataMsg);
            exit;
        end;

        if not ConfirmManagement.GetResponseOrDefault(StrSubstNo(ConfirmMsg, NewVATProductPostingGroupCode, TotalCount), true) then
            exit;

        Window.Open(ProgressTxt);
        Window.Update(1, 0);

        if TempAllAdvanceJobLedgerEntry.FindSet() then
            repeat
                Window.Update(1, Round((UpdateCount + 1) / TotalCount * 10000, 1));
                Window.Update(2, TempAllAdvanceJobLedgerEntry."HISCompany Name");
                Window.Update(3, TempAllAdvanceJobLedgerEntry."HISEntry No. Adv.");

                // Get the actual record from the correct company
                ActualAdvanceJobLedgerEntry.ChangeCompany(TempAllAdvanceJobLedgerEntry."HISCompany Name");
                if ActualAdvanceJobLedgerEntry.Get(TempAllAdvanceJobLedgerEntry."HISEntry No. Adv.") then begin
                    ActualAdvanceJobLedgerEntry."VAT Prod. Posting Group" := NewVATProductPostingGroupCode;
                    ActualAdvanceJobLedgerEntry.Modify(false);

                    // Update the temp record as well
                    TempAllAdvanceJobLedgerEntry."VAT Prod. Posting Group" := NewVATProductPostingGroupCode;
                    TempAllAdvanceJobLedgerEntry.Modify();

                    UpdateCount += 1;
                end;
            until TempAllAdvanceJobLedgerEntry.Next() = 0;

        Window.Close();
        Message(SuccessMsg, UpdateCount, TotalCount);
        CurrPage.Update(false);
    end;

}