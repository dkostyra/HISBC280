codeunit 50137 HISExtJobAdvanceChains
{
    [EventSubscriber(ObjectType::Codeunit, Codeunit::KVSADVJobAdvanceChainsSales, OnAfterFillAdvanceChainFieldsFromSourceAccount, '', false, false)]
    local procedure TransferFieldsOnAfterFillAdvanceChainFieldsFromSourceAccountSales(Job: Record Job; Customer: Record Customer; var AdvanceChain: Record KVSADVAdvanceChain)
    var
        JobsSetup: Record "Jobs Setup";
    begin
        if Job."No." = '' then
            exit;
        JobsSetup.SetLoadFields("HISAdv. Payment Term from Job");
        JobsSetup.Get();

        if JobsSetup."HISAdv. Payment Term from Job" then
            AdvanceChain."Payment Terms Code" := Job."Payment Terms Code";
    end;
}









