codeunit 50069 "Ext. JobEvaluationJnlPost Line"
{
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-12-09  stw     1055         set "Deactivated with Cl. Invoice" on Job


    trigger OnRun()
    begin
    end;

    [EventSubscriber(ObjectType::Codeunit, 5026215, KVSPSAOnAfterJobEvaluationJnlLinePost, '', false, false)]
    local procedure UpdateJobDeactiviatedAfterJobEvaluationJnlLinePost(JobEvaluationJnlLine: Record "KVSPSAJob Evaluation Jnl Line"; JobEvaluationEntry: Record "KVSPSAJob Evaluation Entry")
    var
        GLIntegrationCodeLoc: Record "KVSPSAG/L Integration Code";
        JobLoc: Record Job;
    begin
        if JobEvaluationEntry."Evaluation Type" <> JobEvaluationEntry."Evaluation Type"::Deactivation then begin
            exit;
        end;

        if not GLIntegrationCodeLoc.Get(JobEvaluationEntry."G/L Integration") then begin
            exit;
        end;

        if GLIntegrationCodeLoc."HISEvaluation after Cl. Invoice" then begin
            exit;
        end;

        JobEvaluationEntry.TestField("Job No.");
        JobLoc.Get(JobEvaluationEntry."Job No.");
        if JobLoc."HISDeactivated with Cl Invoice" then begin
            exit;
        end;

        JobLoc."HISDeactivated with Cl Invoice" := true;
        JobLoc.Modify(false);
    end;
}

