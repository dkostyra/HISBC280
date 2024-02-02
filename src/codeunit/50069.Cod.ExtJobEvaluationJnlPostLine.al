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

    [EventSubscriber(ObjectType::Codeunit, 5026215, 'OnAfterJobEvaluationJnlLinePost', '', false, false)]
    local procedure UpdateJobDeactiviatedAfterJobEvaluationJnlLinePost(JobEvaluationJnlLinePar: Record "KVSPSAJob Evaluation Jnl Line"; JobEvaluationEntryPar: Record "KVSPSAJob Evaluation Entry")
    var
        GLIntegrationCodeLoc: Record "KVSPSAG/L Integration Code";
        JobLoc: Record Job;
    begin
        if JobEvaluationEntryPar."Evaluation Type" <> JobEvaluationEntryPar."Evaluation Type"::Deactivation then begin
            exit;
        end;

        if not GLIntegrationCodeLoc.Get(JobEvaluationEntryPar."G/L Integration") then begin
            exit;
        end;

        if GLIntegrationCodeLoc."HISEvaluation after Cl. Invoice" then begin
            exit;
        end;

        JobEvaluationEntryPar.TestField("Job No.");
        JobLoc.Get(JobEvaluationEntryPar."Job No.");
        if JobLoc."HISDeactivated with Cl Invoice" then begin
            exit;
        end;

        JobLoc."HISDeactivated with Cl Invoice" := true;
        JobLoc.Modify(false);
    end;
}

