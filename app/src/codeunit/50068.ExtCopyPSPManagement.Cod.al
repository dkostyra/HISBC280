codeunit 50068 "HISExt. Copy PSP Management"
{
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"KVSPSACopy PSP Management", KVSPSAOnAfterCopyPSPLineFieldsOnPSPCopy, '', false, false)]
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

        if ToJobLoc."HISOutline Agreement No." <> FromJobLoc."HISOutline Agreement No." then
            if ToJobPSPLine.HISOutlineAgreementPerformance then
                ToJobPSPLine."HISOutline Agreement No." := ToJobLoc."HISOutline Agreement No."
            else
                ToJobPSPLine."HISOutline Agreement No." := '';

        if (ToJobPSPLine.Type = ToJobPSPLine.Type::"Work Package") and
           (ToJobPSPLine."No." <> '')
        then begin
            WorkPackageLoc.Get(ToJobPSPLine."No.");
            ToJobPSPLine.HISAddendum := WorkPackageLoc.HISAddendum;
        end;
    end;
}
