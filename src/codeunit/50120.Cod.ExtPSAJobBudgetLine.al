codeunit 50120 "HISExt. PSA Job Budget Line"
{
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-11-15  stw     50           New Function CalcStockLiability
    //                         61           SplitLineByAmount - New Function
    //                         96           New Field 50615 Commitment w. OH (LCY)
    //                         102          Setup "Posting in Quote per Job"
    //                         112          Job Specific Addition Rates
    //                         153          Extend Status with Lost
    //                                      Skip Added Tables
    //                         195          New Field 90000 "Job No. Filter" Code20
    //                         957          Indirect Cost % for Calculation


    trigger OnRun()
    begin
    end;

    [EventSubscriber(ObjectType::Table, 5026261, 'OnBeforeInsertEvent', '', false, false)]
    local procedure InsertOwnFieldsBeforeInsert(var Rec: Record "PSA Job Budget Line"; RunTrigger: Boolean)
    var
        JobsSetupLoc: Record "Jobs Setup";
        PSAJobPSPLineLoc: Record "PSA Job PSP Line";
    begin
        if not PSAJobPSPLineLoc.Get(Rec."Job No.", Rec."Job Budget Name", Rec."Version No.", Rec."PSP Line No.") then
            exit;
        // HIS126.DAKO++
        Rec.Validate("Customer Reference", PSAJobPSPLineLoc."Customer Reference");
        // HIS126.DAKO--

        // HIS336.DAKO++
        JobsSetupLoc.Get;
        if JobsSetupLoc."Default Ship-to Job Address" then begin
            Rec.Validate("Ship-to Job Address", true);
        end;
        if JobsSetupLoc."Default Vendor Job Budget" <> '' then begin
            Rec.Validate("Ship-to Vendor No.", JobsSetupLoc."Default Vendor Job Budget");
        end;
        // HIS336.DAKO--

        // HIS259.DAKO++
        Rec."Causer of Demand" := UserId;
        // HIS259.DAKO--
    end;

    [Scope('Internal')]
    procedure CalcStockLiability(var PSAJobBudgetLineVar: Record "PSA Job Budget Line"): Decimal
    var
        ItemLedgerEntryLoc: Record "Item Ledger Entry";
        ItemStockLiabilityLoc: Decimal;
    begin
        ItemStockLiabilityLoc := 0;

        ItemLedgerEntryLoc.SetCurrentKey("Job No.", "Work Package Code");
        ItemLedgerEntryLoc.SetRange("Job No.", PSAJobBudgetLineVar."Job No.");
        ItemLedgerEntryLoc.SetRange("Work Package Code", PSAJobBudgetLineVar."No.");
        ItemLedgerEntryLoc.SetRange("Phase Code", PSAJobBudgetLineVar."Phase Code");
        ItemLedgerEntryLoc.SetRange("Task Code", PSAJobBudgetLineVar."Task Code");
        ItemLedgerEntryLoc.SetRange("Step Code", PSAJobBudgetLineVar."Step Code");
        ItemLedgerEntryLoc.SetRange("Budget Line No.", PSAJobBudgetLineVar."Line No.");
        ItemLedgerEntryLoc.SetRange(Open, true);
        ItemLedgerEntryLoc.SetRange("Entry Type", ItemLedgerEntryLoc."Entry Type"::Purchase);
        ItemLedgerEntryLoc.SetAutoCalcFields("Cost Amount (Expected)", "Cost Amount (Actual)");
        if ItemLedgerEntryLoc.FindSet(false, false) then begin
            repeat
                ItemStockLiabilityLoc :=
                  ItemStockLiabilityLoc +
                  (ItemLedgerEntryLoc."Cost Amount (Expected)" + ItemLedgerEntryLoc."Cost Amount (Actual)") /
                   ItemLedgerEntryLoc.Quantity * ItemLedgerEntryLoc."Remaining Quantity";
            until ItemLedgerEntryLoc.Next = 0;
        end;
        exit(ItemStockLiabilityLoc);
    end;

    [Scope('Internal')]
    procedure GetGenProdPostingGrp(var PSAJobBudgetLineVar: Record "PSA Job Budget Line"): Code[20]
    var
        GLAccountLoc: Record "G/L Account";
        ResourceGroupLoc: Record "Resource Group";
        ResourceLoc: Record Resource;
        ItemLoc: Record Item;
    begin
        if PSAJobBudgetLineVar."No." = '' then begin
            exit;
        end;
        case PSAJobBudgetLineVar.Type of
            PSAJobBudgetLineVar.Type::"Account (G/L)":
                begin
                    GLAccountLoc.Get(PSAJobBudgetLineVar."No.");
                    GLAccountLoc.TestField("Gen. Prod. Posting Group");
                    exit(GLAccountLoc."Gen. Prod. Posting Group");
                end;
            PSAJobBudgetLineVar.Type::"Group (Resource)":
                begin
                    ResourceGroupLoc.Get(PSAJobBudgetLineVar."No.");
                    ResourceGroupLoc.TestField("Gen. Product Posting Group");
                    exit(ResourceGroupLoc."Gen. Product Posting Group");
                end;
            PSAJobBudgetLineVar.Type::Resource:
                begin
                    ResourceLoc.Get(PSAJobBudgetLineVar."No.");
                    ResourceLoc.TestField("Gen. Prod. Posting Group");
                    exit(ResourceLoc."Gen. Prod. Posting Group");
                end;
            PSAJobBudgetLineVar.Type::Item:
                begin
                    ItemLoc.Get(PSAJobBudgetLineVar."No.");
                    ItemLoc.TestField("Gen. Prod. Posting Group");
                    exit(ItemLoc."Gen. Prod. Posting Group");
                end;
            else begin
                    PSAJobBudgetLineVar.FieldError(Type);
                end;
        end;
    end;

    [Scope('Internal')]
    procedure SplitLineByAmount(var PSAJobBudgetLineVar: Record "PSA Job Budget Line")
    var
        SplitBudgetLineQuantityLoc: Report "Split Budget Line Dir. U. Cost";
    begin
        SplitBudgetLineQuantityLoc.SetJobBudgetLine(PSAJobBudgetLineVar);
        SplitBudgetLineQuantityLoc.RunModal;
    end;
}

