codeunit 50112 "Ext. PSA Job PSP Line Template"
{
    [EventSubscriber(ObjectType::Table, Database::"KVSPSA Job PSP Line Template", 'OnAfterValidateEvent', 'No.', false, false)]
    local procedure TransferInfoFromWorkPackageAfterValidateNo(var Rec: Record "KVSPSA Job PSP Line Template"; var xRec: Record "KVSPSA Job PSP Line Template"; CurrFieldNo: Integer)
    var
        WorkPackageLoc: Record "KVSPSAWork Package";
    begin
        if (Rec.Type <> Rec.Type::"Work Package") or
           (Rec."No." = '')
        then
            exit;

        WorkPackageLoc.Get(Rec."No.");
        Rec."HISDiffer. Budget Calculation" := WorkPackageLoc."HISDiffer. Budget Calculation";
    end;
}
