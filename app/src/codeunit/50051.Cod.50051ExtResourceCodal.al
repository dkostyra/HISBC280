codeunit 50051 "HIS50051.ExtResource.Cod.al"
{
    TableNo = Resource;

    [EventSubscriber(ObjectType::Table, Database::Resource, OnAfterValidateEvent, "Blocked", false, false)]
    local procedure SetBlockedSinceOnAfterValidateBlockedOnResource(var Rec: Record Resource; var xRec: Record Resource; CurrFieldNo: Integer)
    begin
        if Rec.blocked then
            Rec."HISBlocked Since" := WorkDate()
        else
            Rec."HISBlocked Since" := 0D;
    end;

}
