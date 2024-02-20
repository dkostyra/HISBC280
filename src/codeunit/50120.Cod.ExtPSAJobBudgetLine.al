codeunit 50120 "HISExt. PSA Job Budget Line"
{
    [EventSubscriber(ObjectType::Table, Database::"KVSPSA Job Budget Line", 'OnBeforeInsertEvent', '', false, false)]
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
        JobsSetupLoc.Get();
        if JobsSetupLoc."HISDefault Ship-to Job Address" then
            Rec.Validate("HISShip-to Job Address", true);
        if JobsSetupLoc."HISDefault Vendor Job Budget" <> '' then
            Rec.Validate("HISShip-to Vendor No.", JobsSetupLoc."HISDefault Vendor Job Budget");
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
        if ItemLedgerEntryLoc.FindSet(false) then
            repeat
                ItemStockLiabilityLoc :=
                  ItemStockLiabilityLoc +
                  (ItemLedgerEntryLoc."Cost Amount (Expected)" + ItemLedgerEntryLoc."Cost Amount (Actual)") /
                   ItemLedgerEntryLoc.Quantity * ItemLedgerEntryLoc."Remaining Quantity";
            until ItemLedgerEntryLoc.Next() = 0;
        exit(ItemStockLiabilityLoc);
    end;

    internal procedure GetGenProdPostingGrp(var PSAJobBudgetLineVar: Record "KVSPSA Job Budget Line"): Code[20]
    var
        GLAccountLoc: Record "G/L Account";
        ItemLoc: Record Item;
        ResourceLoc: Record Resource;
        ResourceGroupLoc: Record "Resource Group";
    begin
        if PSAJobBudgetLineVar."No." = '' then
            exit;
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
            else
                PSAJobBudgetLineVar.FieldError(Type);
        end;
    end;

    internal procedure SplitLineByAmount(var PSAJobBudgetLineVar: Record "KVSPSA Job Budget Line")
    var
        SplitBudgetLineQuantityLoc: Report "Split Budget Line Dir. U. Cost";
    begin
        SplitBudgetLineQuantityLoc.SetJobBudgetLine(PSAJobBudgetLineVar);
        SplitBudgetLineQuantityLoc.RunModal();
    end;
}
