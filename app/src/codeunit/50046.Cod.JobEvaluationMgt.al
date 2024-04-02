codeunit 50046 HISJobEvaluationMgt
{
    [EventSubscriber(ObjectType::page, Page::"KVSPSAEvaluation Template", KVSPSAOnAfterLookupTotalingCaseElse, '', false, false)]
    local procedure MyProcedure(EvaluationTemplate: Record "KVSPSAEvaluation Template"; var Text: Text; var IsHandled: Boolean; var ReturnValue: Boolean)
    var
        JobAccList: page 5025867;
    begin
        if EvaluationTemplate.TotalingType <> Enum::KVSPSAJobEvalTotalingType::Account then
            exit;
        if not (EvaluationTemplate.SourceTable in
            [Enum::KVSPSAEvalTemplSourceTableType::HISCommitment,
             Enum::KVSPSAEvalTemplSourceTableType::HISReceivedNotInvoiced,
             Enum::KVSPSAEvalTemplSourceTableType::HISNotInvoicedResource])
        then
            exit;

        IsHandled := true;

        JobAccList.LOOKUPMODE(TRUE);
        IF NOT (JobAccList.RUNMODAL = ACTION::LookupOK) THEN begin
            ReturnValue := false;
            exit;
        end ELSE
            Text := JobAccList.GetSelectionFilter;
        ReturnValue := true;
    end;
}