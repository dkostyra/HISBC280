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

    [EventSubscriber(ObjectType::Codeunit, 5026251, KVSPSAOnAfterCopyPSPLineFieldsOnPSPCopy, '', false, false)]
    local procedure CopyMyFieldsAfterCopyPSPLineFieldsOnPSPCopy(var FromJobPSPLine: Record KVSPSAJobPSPLine; var ToJobPSPLine: Record KVSPSAJobPSPLine)
    var
        FromJobLoc: Record Job;
        ToJobLoc: Record Job;
        WorkPackageLoc: Record "KVSPSAWork Package";
    begin
        FromJobPSPLine.TestField("Job No.");
        ToJobPSPLine.TestField("Job No.");

        if FromJobPSPLine."Job No." <> ToJobPSPLine."Job No." then begin
            ToJobPSPLine."HISFC Overhead Level 1 (LCY)" := 0;
            ToJobPSPLine."HISFC Overhead Level 2 (LCY)" := 0;
            ToJobPSPLine."HISFC Administration Oh. (LCY)" := 0;
            ToJobPSPLine."HISFC Sales Overhead (LCY)" := 0;
            ToJobPSPLine."HISFC Risk Overhead (LCY)" := 0;
            ToJobPSPLine."HISFC Interest Overhead (LCY)" := 0;
            ToJobPSPLine."HISFCTotal Cost with Oh. (LCY)" := 0;
            ToJobPSPLine."HISQuantity FC" := 0;
            ToJobPSPLine."HISTotal Cost (LCY) FC" := 0;
            ToJobPSPLine."HISTotal Price (LCY) FC" := 0;
        end;

        FromJobLoc.Get(FromJobPSPLine."Job No.");
        ToJobLoc.Get(ToJobPSPLine."Job No.");

        if ToJobLoc."HISOutline Agreement No." <> FromJobLoc."HISOutline Agreement No." then begin
            if ToJobPSPLine.HISOutlineAgreementPerformance then begin
                ToJobPSPLine."HISOutline Agreement No." := ToJobLoc."HISOutline Agreement No.";
            end else begin
                ToJobPSPLine."HISOutline Agreement No." := '';
            end;
        end;

        if (ToJobPSPLine.Type = ToJobPSPLine.Type::"Work Package") and
           (ToJobPSPLine."No." <> '')
        then begin
            WorkPackageLoc.Get(ToJobPSPLine."No.");
            ToJobPSPLine.HISAddendum := WorkPackageLoc.HISAddendum;
        end;
    end;
}

