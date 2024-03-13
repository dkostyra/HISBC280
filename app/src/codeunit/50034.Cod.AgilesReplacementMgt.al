codeunit 50034 HISAgilesReplacementMgt
{
    [EventSubscriber(ObjectType::Table, Database::"aWF - Time of Absence", OnAfterValidateEvent, "HISReplacement by", false, false)]
    local procedure SetManuallyChangedOnTimeOfAbsence(var Rec: Record "aWF - Time of Absence"; var xRec: Record "aWF - Time of Absence"; CurrFieldNo: Integer)
    begin
        if (Rec."HISReplacement by" <> xRec."HISReplacement by") and
           (CurrFieldNo = Rec.FieldNo("HISReplacement by"))
        then
            Rec."HISManually Changed" := true;
    end;
}