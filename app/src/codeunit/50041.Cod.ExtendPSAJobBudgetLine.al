codeunit 50041 HISExtendPSAJobBudgetLine
{
    [EventSubscriber(ObjectType::Table, Database::"KVSPSA Job Budget Line", KVSPSAOnValidateNoAfterValidateTypeItem, '', false, false)]
    local procedure TransferVendorItemNo(var JobBudgetLine: Record "KVSPSA Job Budget Line"; Item: Record Item)
    begin
        JobBudgetLine."HISVendor Item No." := Item."Vendor Item No.";
    end;
}