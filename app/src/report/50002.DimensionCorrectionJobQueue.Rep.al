report 50002 "Dimension Correction Job Queue"
{
    Caption = 'Dimension Correction Job Queue';
    ProcessingOnly = true;

    dataset
    {
        dataitem(DimensionCorrection; "Dimension Correction")
        {
            DataItemTableView = where(Status = const(Draft));

            trigger OnAfterGetRecord()
            var
                DimensionCorrectionMgt: Codeunit "Dimension Correction Mgt";
            begin
                if RunDimensionChange(DimensionCorrection, DimensionCorrectionMgt) then
                    ProcessedCount += 1
                else
                    ErrorCount += 1;
            end;
        }
    }

    var
        ProcessedCount: Integer;
        ErrorCount: Integer;

    trigger OnPostReport()
    begin
        if GuiAllowed then
            Message('Verarbeitung abgeschlossen. Erfolgreich: %1, Fehler: %2', ProcessedCount, ErrorCount);
    end;

    local procedure RunDimensionChange(var DimCorrection: Record "Dimension Correction"; var DimensionCorrectionMgt: Codeunit "Dimension Correction Mgt"): Boolean
    begin
        if not VerifyAndSchedule(DimCorrection, DimensionCorrectionMgt) then begin
            ClearLastError();
            exit(false);
        end;
        exit(true);
    end;

    local procedure VerifyAndSchedule(var DimCorrection: Record "Dimension Correction"; var DimensionCorrectionMgt: Codeunit "Dimension Correction Mgt"): Boolean
    begin
        DimensionCorrectionMgt.VerifyCanValidateDimensionCorrection(DimCorrection);
        DimensionCorrectionMgt.VerifyCanStartJob(DimCorrection);
        exit(DimensionCorrectionMgt.ScheduleRunJob(DimCorrection));
    end;
}
