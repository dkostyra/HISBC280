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
    local procedure InsertOwnFieldsBeforeInsert(var Rec: Record "KVSPSA Job Budget Line"; RunTrigger: Boolean)
    var
        JobsSetupLoc: Record "Jobs Setup";
        PSAJobPSPLineLoc: Record KVSPSAJobPSPLine;
    begin
        if not PSAJobPSPLineLoc.Get(Rec."Job No.", Rec."Job Budget Name", Rec."Version No.", Rec."PSP Line No.") then
            exit;
        // HIS126.DAKO++
        Rec.Validate("HISCustomer Reference", PSAJobPSPLineLoc."HISCustomer Reference");
        // HIS126.DAKO--

        // HIS336.DAKO++
        JobsSetupLoc.Get;
        if JobsSetupLoc."HISDefault Ship-to Job Address" then begin
            Rec.Validate("HISShip-to Job Address", true);
        end;
        if JobsSetupLoc."HISDefault Vendor Job Budget" <> '' then begin
            Rec.Validate("HISShip-to Vendor No.", JobsSetupLoc."HISDefault Vendor Job Budget");
        end;
        // HIS336.DAKO--

        // HIS259.DAKO++
        Rec."HISCauser of Demand" := UserId;
        // HIS259.DAKO--
    end;

    internal procedure CalcStockLiability(var PSAJobBudgetLineVar: Record "KVSPSA Job Budget Line"): Decimal
    var
        ItemLedgerEntryLoc: Record "Item Ledger Entry";
        ItemStockLiabilityLoc: Decimal;
    begin
        ItemStockLiabilityLoc := 0;

        ItemLedgerEntryLoc.SetCurrentKey("Job No.", "KVSPSAWork Package Code");
        ItemLedgerEntryLoc.SetRange("Job No.", PSAJobBudgetLineVar."Job No.");
        ItemLedgerEntryLoc.SetRange("KVSPSAWork Package Code", PSAJobBudgetLineVar."No.");
        ItemLedgerEntryLoc.SetRange("KVSPSAPhase Code", PSAJobBudgetLineVar."Phase Code");
        ItemLedgerEntryLoc.SetRange("KVSPSATask Code", PSAJobBudgetLineVar."Task Code");
        ItemLedgerEntryLoc.SetRange("KVSPSAStep Code", PSAJobBudgetLineVar."Step Code");
        ItemLedgerEntryLoc.SetRange("KVSPSABudget Line No.", PSAJobBudgetLineVar."Line No.");
        ItemLedgerEntryLoc.SetRange(Open, true);
        ItemLedgerEntryLoc.SetRange("Entry Type", ItemLedgerEntryLoc."Entry Type"::Purchase);
        ItemLedgerEntryLoc.SetAutoCalcFields("Cost Amount (Expected)", "Cost Amount (Actual)");
        if ItemLedgerEntryLoc.FINDSET(FALSE) then begin
            repeat
                ItemStockLiabilityLoc :=
                  ItemStockLiabilityLoc +
                  (ItemLedgerEntryLoc."Cost Amount (Expected)" + ItemLedgerEntryLoc."Cost Amount (Actual)") /
                   ItemLedgerEntryLoc.Quantity * ItemLedgerEntryLoc."Remaining Quantity";
            until ItemLedgerEntryLoc.Next = 0;
        end;
        exit(ItemStockLiabilityLoc);
    end;

    internal procedure GetGenProdPostingGrp(var PSAJobBudgetLineVar: Record "KVSPSA Job Budget Line"): Code[20]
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
            PSAJobBudgetLineVar.Type::"G/L Account":
                begin
                    GLAccountLoc.Get(PSAJobBudgetLineVar."No.");
                    GLAccountLoc.TestField("Gen. Prod. Posting Group");
                    exit(GLAccountLoc."Gen. Prod. Posting Group");
                end;
            PSAJobBudgetLineVar.Type::"Group (Resource)":
                begin
                    ResourceGroupLoc.Get(PSAJobBudgetLineVar."No.");
                    ResourceGroupLoc.TestField(KVSPSAGenProductPostingGroup);
                    exit(ResourceGroupLoc.KVSPSAGenProductPostingGroup);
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

    internal procedure SplitLineByAmount(var PSAJobBudgetLineVar: Record "KVSPSA Job Budget Line")
    var
        SplitBudgetLineQuantityLoc: Report "Split Budget Line Dir. U. Cost";
    begin
        SplitBudgetLineQuantityLoc.SetJobBudgetLine(PSAJobBudgetLineVar);
        SplitBudgetLineQuantityLoc.RunModal;
    end;
}

