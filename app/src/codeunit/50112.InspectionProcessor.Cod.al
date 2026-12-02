codeunit 50112 HISInspectionProcessor
{
    trigger OnRun()
    begin
        ProcessInspections();
    end;

    procedure ProcessInspections()
    var
        Inspection: Record HISInspection;
        UpdatedCount: Integer;
        NotFoundCount: Integer;
        EquipmentNotFoundCount: Integer;
        Result: Integer;
    begin
        UpdatedCount := 0;
        NotFoundCount := 0;
        EquipmentNotFoundCount := 0;

        if Inspection.FindSet() then
            repeat
                Result := ProcessSingleInspection(Inspection);
                case Result of
                    1:
                        UpdatedCount += 1;
                    2:
                        NotFoundCount += 1;
                    3:
                        EquipmentNotFoundCount += 1;
                end;
                UpdateInspectionStatus(Inspection, Result);
            until Inspection.Next() = 0;

        Message('Verarbeitung abgeschlossen:\Aktualisiert: %1\Prüfposten nicht gefunden: %2\Inventar nicht vorhanden: %3',
            UpdatedCount, NotFoundCount, EquipmentNotFoundCount);

        Page.Run(Page::HISInspectionList);
    end;

    procedure ProcessSingleInspectionPublic(Inspection: Record HISInspection): Integer
    begin
        exit(ProcessSingleInspection(Inspection));
    end;

    procedure UpdateInspectionStatusPublic(var Inspection: Record HISInspection; Result: Integer)
    begin
        UpdateInspectionStatus(Inspection, Result);
    end;

    local procedure ProcessSingleInspection(Inspection: Record HISInspection): Integer
    var
        Equipment: Record HISEquipment;
        EquipmentCheckEntry: Record "HISEquipment Check Entry";
        StartDate: Date;
        EndDate: Date;
    begin
        if not Equipment.Get(Inspection."Equipment No.") then
            exit(3);

        EquipmentCheckEntry.SetRange("Equipment No.", Inspection."Equipment No.");
        EquipmentCheckEntry.SetRange("Entry Type", EquipmentCheckEntry."Entry Type"::Test);
        EquipmentCheckEntry.SetRange(Open, true);
        EquipmentCheckEntry.SetRange(Date, Inspection."Inspection Date");

        if not EquipmentCheckEntry.FindFirst() then begin
            StartDate := CalcDate('<-3M>', Inspection."Inspection Date");
            EndDate := CalcDate('<+3M>', Inspection."Inspection Date");
            EquipmentCheckEntry.SetRange(Date, StartDate, EndDate);
            if not EquipmentCheckEntry.FindFirst() then
                exit(2);
        end;

        if not EquipmentCheckEntry.Open then
            exit(4);

        if Inspection."Inspection Passed" then
            EquipmentCheckEntry.Validate("Test Result", EquipmentCheckEntry."Test Result"::Okay)
        else
            EquipmentCheckEntry.Validate("Test Result", EquipmentCheckEntry."Test Result"::NotOkay);
        EquipmentCheckEntry.Modify(true);
        exit(1);
    end;

    local procedure UpdateInspectionStatus(var Inspection: Record HISInspection; Result: Integer)
    begin
        case Result of
            1:
                Inspection."Processing Status" := Inspection."Processing Status"::Processed;
            2:
                Inspection."Processing Status" := Inspection."Processing Status"::"Test Entry Not Found";
            3:
                Inspection."Processing Status" := Inspection."Processing Status"::"Equipment Not Found";
            4:
                Inspection."Processing Status" := Inspection."Processing Status"::"Already Passed";
        end;
        Inspection.Modify();
    end;
}
