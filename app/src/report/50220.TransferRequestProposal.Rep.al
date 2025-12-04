report 50220 "HISTransfer Request Proposal"
{
    ApplicationArea = All;
    Caption = 'Transfer Request Proposal';
    ProcessingOnly = true;
    UsageCategory = None;

    dataset
    {
        dataitem(Job; Job)
        {
            dataitem("PSP Line"; KVSPSAJobPSPLine)
            {
                DataItemLink = "Job No." = field("No.");
                DataItemTableView = where(Type = const("Work Package"), Active = const(true), HISExported = const(true));

                dataitem("Budget Line"; "KVSPSA Job Budget Line")
                {
                    DataItemLink =
                        "Job No." = field("Job No."),
                        "Job Budget Name" = field("Job Budget Name"),
                        "Version No." = field("Version No."),
                        "PSP Line No." = field("Line No.");
                    DataItemTableView = where(Type = const(Item));

                    trigger OnAfterGetRecord()
                    begin
                        InitializeTransferOrder();
                        CreateTransferLine("Budget Line");
                    end;
                }

                trigger OnPreDataItem()
                begin
                    if StepCodeFilter <> '' then
                        SetFilter("Step Code", StepCodeFilter);
                end;
            }

            trigger OnPreDataItem()
            begin
                if JobNoFilter <> '' then
                    SetFilter("No.", JobNoFilter);
            end;
        }
    }

    requestpage
    {
        layout
        {
            area(Content)
            {
                group(Options)
                {
                    Caption = 'Options';
                    field(JobNoField; JobNoFilter)
                    {
                        ApplicationArea = All;
                        Caption = 'Job No.';
                        TableRelation = Job."No.";
                        ToolTip = 'Specify the job number to filter.';
                        ShowMandatory = true;
                    }
                    field(StepCodeField; StepCodeFilter)
                    {
                        ApplicationArea = All;
                        Caption = 'Step Code';
                        ToolTip = 'Specify the step code to filter.';
                        ShowMandatory = true;
                        TableRelation = KVSPSAStep.Code;

                        trigger OnLookup(var Text: Text): Boolean
                        var
                            KVSPSAStep: Record KVSPSAStep;
                        begin
                            if JobNoFilter <> '' then
                                KVSPSAStep.SetRange("Job No.", JobNoFilter);
                            if Page.RunModal(0, KVSPSAStep) = Action::LookupOK then begin
                                Text := KVSPSAStep.Code;
                                exit(true);
                            end;
                        end;
                    }
                }
            }
        }
    }

    trigger OnPreReport()
    begin
        if JobNoFilter = '' then
            Error(JobNoMustBeSpecifiedErr);
        if StepCodeFilter = '' then
            Error(StepCodeMustBeSpecifiedErr);
    end;

    trigger OnPostReport()
    begin
        if LinesAddedCount > 0 then
            Message(LinesAddedMsg, LinesAddedCount, TransferHeader."No.");
    end;

    var
        TransferHeader: Record "Transfer Header";
        TransferLine: Record "Transfer Line";
        JobNoFilter: Code[20];
        StepCodeFilter: Code[20];
        TransferOrderNo: Code[20];
        LineNo: Integer;
        LinesAddedCount: Integer;
        LinesAddedMsg: Label '%1 transfer lines added to Transfer Order %2.';
        JobNoMustBeSpecifiedErr: Label 'Job No. Filter must be specified.';
        StepCodeMustBeSpecifiedErr: Label 'Step Code Filter must be specified.';
        TransferOrderMissingErr: Label 'Transfer Order No. must be specified.';
        TransferOrderNotFoundErr: Label 'Transfer Order %1 does not exist.';
        NoProjectInventoryMsg: Label 'No project inventory available';

    local procedure InitializeTransferOrder()
    begin
        if TransferHeader."No." <> '' then
            exit;

        if TransferOrderNo = '' then
            Error(TransferOrderMissingErr);

        if not TransferHeader.Get(TransferOrderNo) then
            Error(TransferOrderNotFoundErr, TransferOrderNo);

        // Get the next line number
        TransferLine.SetRange("Document No.", TransferHeader."No.");
        if TransferLine.FindLast() then
            LineNo := TransferLine."Line No."
        else
            LineNo := 0;
    end;

    local procedure CreateTransferLine(JobBudgetLine: Record "KVSPSA Job Budget Line")
    var
        Item: Record Item;
        JobInventory: Decimal;
        BudgetQuantity: Decimal;
        DifferenceQuantity: Decimal;
    begin
        if TransferHeader."No." = '' then
            exit;

        if not Item.Get(JobBudgetLine."No.") then
            exit;

        // Only process items with Type = Inventory
        if Item.Type <> Item.Type::Inventory then
            exit;

        // Only process budget lines where Location Code matches Transfer-from Code
        if JobBudgetLine."Location Code" <> TransferHeader."Transfer-from Code" then
            exit;

        JobBudgetLine.CalcFields(Quantity);
        BudgetQuantity := JobBudgetLine.Quantity;
        if BudgetQuantity <= 0 then
            BudgetQuantity := 1;

        // Use Job Inventory (Base) from budget line as project inventory
        JobBudgetLine.CalcFields("Job Inventory (Base)");
        JobInventory := JobBudgetLine."Job Inventory (Base)";

        if JobInventory = 0 then
            // Case 1: No project inventory - create line without item ledger entry link and set notice
            CreateSingleTransferLine(JobBudgetLine, BudgetQuantity, false, NoProjectInventoryMsg)
        else
            if JobInventory >= BudgetQuantity then
                // Case 2: Sufficient project inventory - create line with item ledger entry link
                CreateSingleTransferLine(JobBudgetLine, BudgetQuantity, true, '')
            else begin
                // Case 3: Partial project inventory - create two lines
                // First line: Project inventory quantity with item ledger entry link
                CreateSingleTransferLine(JobBudgetLine, JobInventory, true, '');

                // Second line: Difference quantity without item ledger entry link
                DifferenceQuantity := BudgetQuantity - JobInventory;
                CreateSingleTransferLine(JobBudgetLine, DifferenceQuantity, false, '');
            end;
    end;

    local procedure CreateSingleTransferLine(BudgetLine: Record "KVSPSA Job Budget Line"; Quantity: Decimal; LinkWithItemEntry: Boolean; NoticeMessage: Text[250])
    var
        Location: Record Location;
    begin
        LineNo += 10000;

        if not Location.Get(TransferHeader."Transfer-to Code") then
            exit;

        // Initialize and insert the transfer line

        Clear(TransferLine);
        TransferLine.Init();
        TransferLine."Document No." := TransferHeader."No.";
        TransferLine."Line No." := LineNo;
        TransferLine.Validate("Item No.", BudgetLine."No.");
        TransferLine.Validate(Quantity, Quantity);

        if BudgetLine."Unit of Measure Code" <> '' then
            TransferLine.Validate("Unit of Measure Code", BudgetLine."Unit of Measure Code");
        if Location."Bin Mandatory" then
            TransferLine.Validate("Transfer-To Bin Code", Location."Default Bin Code");

        // if NoticeMessage <> NoProjectInventoryMsg then begin
        //     TransferLine.Description := BudgetLine.Description;
        //     TransferLine."KVSPSAJob No." := BudgetLine."Job No.";
        //     TransferLine."KVSPSAWork Package Code" := BudgetLine."Work Package Code";
        //     TransferLine."KVSPSAPhase Code" := BudgetLine."Phase Code";
        //     TransferLine."KVSPSATask Code" := BudgetLine."Task Code";
        //     TransferLine."KVSPSAStep Code" := BudgetLine."Step Code";
        //     TransferLine."KVSPSABudget Line No." := BudgetLine."Line No.";
        // end;

        // Set notice message if provided
        if NoticeMessage <> '' then
            TransferLine."HISError/Notice" := NoticeMessage;

        TransferLine.Insert(true);
        LinesAddedCount += 1;

        // Link with Item Ledger Entry only if requested
        if LinkWithItemEntry then
            LinkWithItemLedgerEntry(TransferLine, BudgetLine);
    end;

    procedure SetTransferOrderNo(TransferOrderNoParam: Code[20])
    begin
        TransferOrderNo := TransferOrderNoParam;
    end;

    local procedure LinkWithItemLedgerEntry(var TransferLineParam: Record "Transfer Line"; BudgetLine: Record "KVSPSA Job Budget Line")
    var
        ItemLedgerEntry: Record "Item Ledger Entry";
        ItemLedgerEntryCount: Integer;
        MultipleEntriesMsg: Label 'Multiple Item Ledger Entries found. Manual processing required';
    begin
        // Find matching Item Ledger Entry based on:
        // - Item No.
        // - Job No.
        // - Work Package Code (Arbeitspaket)
        // - Phase Code
        // - Task Code
        // - Step Code
        // - Budget Line No.
        ItemLedgerEntry.SetRange("Item No.", BudgetLine."No.");
        ItemLedgerEntry.SetRange("Job No.", BudgetLine."Job No.");
        ItemLedgerEntry.SetRange("KVSPSAWork Package Code", BudgetLine."Work Package Code");
        ItemLedgerEntry.SetRange("KVSPSAPhase Code", BudgetLine."Phase Code");
        ItemLedgerEntry.SetRange("KVSPSATask Code", BudgetLine."Task Code");
        ItemLedgerEntry.SetRange("KVSPSAStep Code", BudgetLine."Step Code");
        ItemLedgerEntry.SetRange("KVSPSABudget Line No.", BudgetLine."Line No.");
        ItemLedgerEntry.SetRange(Open, true);
        ItemLedgerEntry.SetRange(Positive, true);

        // Count the number of matching item ledger entries
        ItemLedgerEntryCount := ItemLedgerEntry.Count();

        case ItemLedgerEntryCount of
            0:
                // No item ledger entries found - no action needed
                exit;
            1:
                begin
                    // Exactly one item ledger entry found - create the link
                    ItemLedgerEntry.FindFirst();
                    TransferLineParam.Validate("Appl.-to Item Entry", ItemLedgerEntry."Entry No.");
                    TransferLineParam.Modify(true);
                end;
            else begin
                // Multiple item ledger entries found - set warning message
                TransferLineParam."HISError/Notice" := MultipleEntriesMsg;
                TransferLineParam.Modify(true);
            end;
        end;
    end;
}