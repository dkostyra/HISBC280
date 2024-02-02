codeunit 50068 "HISExt. Copy PSP Management"
{
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 000 2021-12-09  stw     54           Clear FC Values when copying from another job
    //                         39           Refill OutlineAgreement No.
    //                         139          Get Addendum from WP


    trigger OnRun()
    begin
    end;

    [EventSubscriber(ObjectType::Codeunit, 5026251, 'OnAfterCopyPSPLineFieldsOnPSPCopy', '', false, false)]
    local procedure CopyMyFieldsAfterCopyPSPLineFieldsOnPSPCopy(var FromPSAJobPSPLineVar: Record KVSPSAJobPSPLine; var ToPSAJobPSPLineVar: Record KVSPSAJobPSPLine)
    var
        FromJobLoc: Record Job;
        ToJobLoc: Record Job;
        WorkPackageLoc: Record "KVSPSAWork Package";
    begin
        FromPSAJobPSPLineVar.TestField("Job No.");
        ToPSAJobPSPLineVar.TestField("Job No.");

        if FromPSAJobPSPLineVar."Job No." <> ToPSAJobPSPLineVar."Job No." then begin
            ToPSAJobPSPLineVar."HISFC Overhead Level 1 (LCY)" := 0;
            ToPSAJobPSPLineVar."HISFC Overhead Level 2 (LCY)" := 0;
            ToPSAJobPSPLineVar."HISFC Administration Oh. (LCY)" := 0;
            ToPSAJobPSPLineVar."HISFC Sales Overhead (LCY)" := 0;
            ToPSAJobPSPLineVar."HISFC Risk Overhead (LCY)" := 0;
            ToPSAJobPSPLineVar."HISFC Interest Overhead (LCY)" := 0;
            ToPSAJobPSPLineVar."HISFCTotal Cost with Oh. (LCY)" := 0;
            ToPSAJobPSPLineVar."HISQuantity FC" := 0;
            ToPSAJobPSPLineVar."HISTotal Cost (LCY) FC" := 0;
            ToPSAJobPSPLineVar."HISTotal Price (LCY) FC" := 0;
        end;

        FromJobLoc.Get(FromPSAJobPSPLineVar."Job No.");
        ToJobLoc.Get(ToPSAJobPSPLineVar."Job No.");

        if ToJobLoc."HISOutline Agreement No." <> FromJobLoc."HISOutline Agreement No." then begin
            if ToPSAJobPSPLineVar.HISOutlineAgreementPerformance then begin
                ToPSAJobPSPLineVar."HISOutline Agreement No." := ToJobLoc."HISOutline Agreement No.";
            end else begin
                ToPSAJobPSPLineVar."HISOutline Agreement No." := '';
            end;
        end;

        if (ToPSAJobPSPLineVar.Type = ToPSAJobPSPLineVar.Type::"Work Package") and
           (ToPSAJobPSPLineVar."No." <> '')
        then begin
            WorkPackageLoc.Get(ToPSAJobPSPLineVar."No.");
            ToPSAJobPSPLineVar.HISAddendum := WorkPackageLoc.HISAddendum;
        end;
    end;
}

