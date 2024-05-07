codeunit 50046 HISJobEvaluationMgt
{
    [EventSubscriber(ObjectType::Page, Page::"KVSPSAEvaluation Template", KVSPSAOnAfterLookupTotalingCaseElse, '', false, false)]
    local procedure LookupHISCasesTotalingEvaluationTemplate(EvaluationTemplate: Record "KVSPSAEvaluation Template"; var Text: Text; var IsHandled: Boolean; var ReturnValue: Boolean)
    var
        JobAccountList: Page "KVSPSAJob Account List";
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

        JobAccountList.LookupMode(true);
        if not (JobAccountList.RunModal() = Action::LookupOK) then begin
            ReturnValue := false;
            exit;
        end else
            Text := JobAccountList.GetSelectionFilter();
        ReturnValue := true;
    end;
}