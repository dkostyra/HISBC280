codeunit 50089 HISJobForecastFunctions
{
    // TODO new PSA
    //[EventSubscriber(ObjectType::Codeunit, Codeunit::"KVSPSAJob Forecast Functions", KVSPSAOnBeforeTransferPSPLines, '', false, false)]
    local procedure SetFilterOnBeforeTransferPSPLines(var JobPSPLine: Record KVSPSAJobPSPLine)
    begin
        JobPSPLine.SetFilter("No.", '<>%1', '');
    end;
}