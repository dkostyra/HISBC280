codeunit 50069 "Ext. JobEvaluationJnlPost Line"
{
    [EventSubscriber(ObjectType::Codeunit, Codeunit::KVSPSAJobEvaluationJnlPostLine, KVSPSAOnAfterJobEvaluationJnlLinePost, '', false, false)]
    local procedure UpdateJobDeactiviatedAfterJobEvaluationJnlLinePost(JobEvaluationJnlLine: Record "KVSPSAJob Evaluation Jnl Line"; JobEvaluationEntry: Record "KVSPSAJob Evaluation Entry")
    var
        JobLoc: Record Job;
        GLIntegrationCodeLoc: Record "KVSPSAG/L Integration Code";
    begin
        if JobEvaluationEntry."Evaluation Type" <> JobEvaluationEntry."Evaluation Type"::Deactivation then
            exit;

        if not GLIntegrationCodeLoc.Get(JobEvaluationEntry."G/L Integration") then
            exit;

        if GLIntegrationCodeLoc.HISEvaluationafterClInvoice then
            exit;

        JobEvaluationEntry.TestField("Job No.");
        JobLoc.Get(JobEvaluationEntry."Job No.");
        if JobLoc."HISDeactivated with Cl Invoice" then
            exit;

        JobLoc."HISDeactivated with Cl Invoice" := true;
        JobLoc.Modify(false);
    end;
}
