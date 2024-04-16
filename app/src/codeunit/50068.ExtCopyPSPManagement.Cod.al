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
            ToJobPSPLine.HISFCOverheadLevel1LCY := 0;
            ToJobPSPLine.HISFCOverheadLevel2LCY := 0;
            ToJobPSPLine.HISFCAdministrationOhLCY := 0;
            ToJobPSPLine.HISFCSalesOverheadLCY := 0;
            ToJobPSPLine.HISFCRiskOverheadLCY := 0;
            ToJobPSPLine.HISFCInterestOverheadLCY := 0;
            ToJobPSPLine.HISFCTotalCostWithOverheadLCY := 0;
            ToJobPSPLine.HISQuantityFC := 0;
            ToJobPSPLine.HISTotalCostLCYFC := 0;
            ToJobPSPLine.HISTotalPriceLCYFC := 0;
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
