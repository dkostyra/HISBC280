codeunit 50105 "HISTimeSheet Import"
{
#pragma warning disable AL0432
    var
        Map: Record "HISTimeSheet Import Mapping";
        DataMissing: Boolean;
        Counter: Integer;
        txtDataMissing: Label 'New data was found, please map missing values in table Timesheet Mapping (%1)';

    trigger OnRun()
    begin
        DataMissing := false;
        VerifyIncomingData();
        if not DataMissing then
            WriteTimeSheet()
        else begin
            Commit();
            Map.SetRange("Internal Value", '');
            Page.RunModal(50133, Map);
        end;
    end;

    local procedure VerifyIncomingData(): Boolean
    var
        Data: Record "HISTimeSheet Import";
        Job: Record Job;
        WorkPackage: Record "KVSPSAWork Package";
        Resource: Record Resource;

    begin

        Data.Reset();
        if Data.FindSet() then
            repeat

                // Check Employee
                if not Resource.Get(Data.Employee) then begin
                    Map.Reset();
                    Map.SetRange(Type, Map.Type::Employee);
                    Map.SetRange("Incoming Value", Data.Employee);
                    Map.SetFilter("Internal Value", '<>%1', '');

                    if not Map.FindFirst() then
                        CreateMappingEntry(Data, Enum::HISTimeSheetImportType::Employee)
                    else begin
                        Data."Resource No." := Map."Internal Value";
                        Data.Modify();
                    end;
                end else begin
                    Data."Resource No." := CopyStr(Data.Employee, 1, MaxStrLen(Data."Resource No."));
                    Data.Modify();
                end;
                // Check WorkPackage
                if not WorkPackage.Get(Data."Work Package") then begin
                    Map.Reset();
                    Map.SetRange(Type, Map.Type::"Work Package");
                    Map.SetRange("Incoming Value", Data."Work Package");
                    Map.SetFilter("Internal Value", '<>%1', '');
                    if not Map.FindFirst() then
                        CreateMappingEntry(Data, Enum::HISTimeSheetImportType::"Work Package")
                    else begin
                        Data."Work Package Code" := Map."Internal Value";
                        Data.Modify();
                    end;
                end else begin
                    Data."Work Package Code" := CopyStr(Data."Work Package", 1, MaxStrLen(Data."Work Package Code"));
                    Data.Modify();
                end;
                // Check Job
                if not Job.Get(Data."Job No.") then begin
                    Map.Reset();
                    Map.SetRange(Type, Map.Type::Job);
                    Map.SetRange("Incoming Value", Data."Job No.");
                    Map.SetFilter("Internal Value", '<>%1', '');
                    if not Map.FindFirst() then
                        CreateMappingEntry(Data, Enum::HISTimeSheetImportType::Job)
                    else begin
                        Data."Job No." := Map."Internal Value";
                        Data.Modify();
                    end;
                end;
            until Data.Next() = 0;
        if DataMissing then begin
            Message(txtDataMissing, Counter);
            Data.Reset();
            Data.DeleteAll();
        end;
        exit(DataMissing);
    end;

    local procedure CreateMappingEntry(pData: Record "HISTimeSheet Import"; pType: Enum HISTimeSheetImportType)
    var
        NextEntryNo: Integer;
    begin

        Map.Reset();
        Map.SetRange(Type, pType);
        case pType of
            pType::Employee:
                Map.SetRange("Incoming Value", pData.Employee);
            pType::Job:
                Map.SetRange("Incoming Value", pData."Job No.");
            pType::"Work Package":
                Map.SetRange("Incoming Value", pData."Work Package");
        end; // CASE
        if Map.FindFirst() then begin
            if Map."Internal Value" = '' then
                DataMissing := true;
            exit;
        end;
        Map.Reset();
        if Map.FindLast() then
            NextEntryNo := Map."Entry No." + 1
        else
            NextEntryNo := 1;
        Map.Init();
        Map."Entry No." := NextEntryNo;
        Map.Type := pType;
        case pType of
            pType::Employee:
                Map."Incoming Value" := pData.Employee;
            pType::Job:
                Map."Incoming Value" := pData."Job No.";
            pType::"Work Package":
                Map."Incoming Value" := pData."Work Package";
        end; // CASE
        Map.Insert();
        DataMissing := true;
        Counter += 1;
    end;

    /*
    local procedure MapValue(pType: Enum HISTimeSheetImportType; pValue: Code[20]) MappedValue: Code[20]
    var
        Mapping: Record "HISTimeSheet Import Mapping";
    begin

        Mapping.SETRANGE(Type, pType);
        Mapping.SetRange("Incoming Value", pValue);
        if Mapping.FindFirst() then
            exit(Mapping."Internal Value")
        else
            exit(pValue);
    end;
    */
    local procedure WriteTimeSheet()
    var
        Data: Record "HISTimeSheet Import";
        BudgetLine: Record "KVSPSA Job Budget Line";
        PSPLine: Record KVSPSAJobPSPLine;
        JnlBatch: Record KVSPSAJobTimeJournalBatch;
        JnlLine: Record KVSPSAJobTimeJournalLine;
        ResCost: Record "KVSPSAResource Cost";
        WorkPackage: Record "KVSPSAWork Package";
        Resource: Record Resource;
        ResGroup: Record "Resource Group";
        NextLineNo: Integer;
    begin

        Data.SetCurrentKey("Resource No.");
        if Data.FindSet() then
            repeat
                JnlBatch.SetRange("Journal Template Name", 'PROJZEIT');
                JnlBatch.SetRange("Res.-No.", Data."Resource No.");
                if not JnlBatch.FindFirst() then begin
                    JnlBatch.Init();
                    JnlBatch."Journal Template Name" := 'PROJZEIT';
                    JnlBatch.Name := CopyStr(Data."Resource No.", 1, MaxStrLen(JnlBatch.Name));
                    JnlBatch.Description := CopyStr(Data.Employee, 1, MaxStrLen(JnlBatch.Description));
                    JnlBatch."Res.-No." := Data."Resource No.";
                    JnlBatch.Insert();
                end;
                JnlLine.SetRange("Journal Template Name", 'PROJZEIT');
                JnlLine.SetRange("Journal Batch Name", JnlBatch.Name);
                if not JnlLine.FindLast() then
                    NextLineNo := 10000
                else
                    NextLineNo := JnlLine."Line No." + 10000;
                JnlLine.Reset();
                JnlLine.Init();
                JnlLine."Journal Template Name" := 'PROJZEIT';
                JnlLine."Journal Batch Name" := JnlBatch.Name;
                JnlLine."Line No." := NextLineNo;
                JnlLine.Validate("Posting Date", Data.Date);
                JnlLine.Validate("Resource No.", Data."Resource No.");
                JnlLine.Validate("Job No.", Data."Job No.");
                JnlLine.Insert();
                JnlLine.Validate("Work Package Code", Data."Work Package Code");
                //JnlLine.Description := Data."Work Package";
                JnlLine.Validate(Quantity, Data.Hours);
                if WorkPackage.Get(JnlLine."Work Package Code") then begin
                    JnlLine.Validate("KVSPSAInvoicing Type", WorkPackage."KVSPSAInvoicing Type");
                    JnlLine.Validate("Work Type Code", WorkPackage."Work Type Code");
                end;
                PSPLine.Reset();
                PSPLine.SetRange("Job No.", JnlLine."Job No.");
                PSPLine.SetRange(Type, PSPLine.Type::"Work Package");
                PSPLine.SetRange("No.", JnlLine."Work Package Code");
                if PSPLine.FindLast() then begin
                    JnlLine.Validate("Shortcut Dimension 1 Code", PSPLine."Shortcut Dimension 1 Code");
                    JnlLine.Validate("Shortcut Dimension 2 Code", PSPLine."Shortcut Dimension 2 Code");
                    if PSPLine."Phase Code" <> '' then
                        JnlLine.Validate("Phase Code", PSPLine."Phase Code");
                    if PSPLine."Task Code" <> '' then
                        JnlLine.Validate("Task Code", PSPLine."Task Code");
                    if PSPLine."Step Code" <> '' then
                        JnlLine.Validate("Step Code", PSPLine."Step Code");
                end;
                Resource.Get(Data."Resource No.");
                if Resource."Resource Group No." <> '' then
                    ResGroup.Get(Resource."Resource Group No.");
                BudgetLine.Reset();
                BudgetLine.SetRange("Job No.", PSPLine."Job No.");
                BudgetLine.SetRange("Work Package Code", PSPLine."No.");
                BudgetLine.SetFilter(Type, '%1|%2', BudgetLine.Type::Resource, BudgetLine.Type::"Group (Resource)");
                BudgetLine.SetFilter("No.", '%1|%2', ResGroup."No.", Resource."No.");
                //BudgetLine.SETRANGE("No.",JnlLine."Resource No.");
                if BudgetLine.FindLast() then begin
                    JnlLine.Validate("To-Do No.", BudgetLine."To-Do No.");
                    if BudgetLine."Unit Cost (LCY)" <> 0 then
                        JnlLine.Validate("Unit Cost", BudgetLine."Unit Cost (LCY)");
                end;

                if JnlLine."Unit Cost" = 0 then begin
                    if BudgetLine.Type = BudgetLine.Type::"Group (Resource)" then begin
                        ResCost.Type := ResCost.Type::"Group(Resource)";
                        ResCost.Code := BudgetLine."Resource Group No.";
                    end else begin
                        ResCost.Type := ResCost.Type::Resource;
                        ResCost.Code := BudgetLine."No.";
                    end;
                    //ResFindCost.RUN(ResCost);
                    JnlLine.Validate("Unit Cost", FindResourceGroupCost(JnlLine));
                end;
                JnlLine.Modify();
            until Data.Next() = 0;
        Data.Reset();
        Data.DeleteAll();
    end;


    local procedure FindResourceGroupCost(pJobTimeLine: Record KVSPSAJobTimeJournalLine): Decimal
    var
        ResCost: Record "Resource Cost";
    begin

        ResCost.SetRange(Type, ResCost.Type::"Group(Resource)");
        ResCost.SetRange(Code, pJobTimeLine."Resource Group No.");
        ResCost.SetFilter("KVSPSAEnding Date", '>%1|%2', WorkDate(), 0D);
        ResCost.SetFilter("KVSPSAStarting Date", '<%1|%2', WorkDate(), 0D);
        if ResCost.FindLast() then
            exit(ResCost."Unit Cost")
        else
            exit(0);
    end;
#pragma warning restore    
}
