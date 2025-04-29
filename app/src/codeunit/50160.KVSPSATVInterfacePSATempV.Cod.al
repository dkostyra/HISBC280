codeunit 50160 HISInterfacePSATempVision
{
    Permissions =
        tabledata "Job Ledger Entry" = rm;

    trigger OnRun()
    var
        JobLedgerEntry: Record "Job Ledger Entry";
        TempVisionSetupPSA: Record KVSPSATVTempVisionSetupPSA;
        TimeStamp: DateTime;
        DialogWindow: Dialog;
    begin
        if TempVisionSetupPSA.FindFirst() then
            if TempVisionSetupPSA.TempvisionToProject then
                exit;

        // Transferring of Job Time Entries to Interface Table
        JobsSetup.Get();
        JobsSetup.TestField("KVSPSATVIntegration Active", true);

        if GuiAllowed then begin
            DialogWindow.Open('#1###############: #2#########');
            DialogWindow.Update(1, JobLedgerEntry.TableCaption());
        end;

        TimeStamp := CurrentDateTime();

        JobLedgerEntry.SetRange(HISTransToPSATempVision, true);
        JobLedgerEntry.SetRange(HISTransToPSATempVisionDT, 0DT);
        if not JobLedgerEntry.FindSet(true) then begin
            if GuiAllowed() then
                DialogWindow.Close();
            exit;
        end;

        repeat
            if IsTransferNecessary(JobLedgerEntry) then begin // external Ressources - should already be set by "Transfer to Tempvision" = No...
                if GuiAllowed() then
                    DialogWindow.Update(2, JobLedgerEntry."Entry No.");
                InsertInterface(JobLedgerEntry);
            end;

            UpdateJobLedgerEntry(JobLedgerEntry."Entry No.", TimeStamp);
        until JobLedgerEntry.Next() = 0;

        if GuiAllowed() then
            DialogWindow.Close();
    end;

    var
        JobsSetup: Record "Jobs Setup";

    local procedure GetEmployeeNo(ResourceNo: Code[20]) EmployeeTVXNo: Code[20]
    var
        EmployeeTVX: Record EmployeeTVX;
        NoTVEmployeeFoundByResNoErr: Label 'No TempVision Employee has been found, which is connected to the resource %1 by field %2.', Comment = '%1 = ResourceNo,%2 = EmployeeTVX.FieldCaption("Employee No. - Resource")';
    begin
        // Function to return TempVision Employee No., based on resource no.
        EmployeeTVX.Reset();
        EmployeeTVX.SetCurrentKey("Employee No. - Resource");
        EmployeeTVX.SetRange("Employee No. - Resource", ResourceNo);
        if not EmployeeTVX.FindFirst() then
            Error(NoTVEmployeeFoundByResNoErr, ResourceNo, EmployeeTVX.FieldCaption("Employee No. - Resource"));

        EmployeeTVXNo := EmployeeTVX."No.";
    end;

    local procedure GetNextLineNo(EmployeeP: Code[20]; PostDateP: Date): Integer;
    var
        InterfacePSATempVision: Record KVSPSATVInterfacePSATempVision;
    begin
        InterfacePSATempVision.Reset();
        InterfacePSATempVision.SetRange("Employee No.", EmployeeP);
        InterfacePSATempVision.SetRange(Date, PostDateP);
        if InterfacePSATempVision.FindLast() then
            exit(InterfacePSATempVision."Line No." + 1);

        exit(1);
    end;

    local procedure InsertInterface(JobLedgerEntry: Record "Job Ledger Entry");
    var
        InterfacePSATempVision: Record KVSPSATVInterfacePSATempVision;
    begin
        InterfacePSATempVision.Init();
        InterfacePSATempVision."Employee No." := GetEmployeeNo(JobLedgerEntry."No.");
        InterfacePSATempVision.Date := JobLedgerEntry."Posting Date";
        InterfacePSATempVision."Line No." := GetNextLineNo(InterfacePSATempVision."Employee No.", InterfacePSATempVision.Date);
        InterfacePSATempVision."Job No." := JobLedgerEntry."Job No.";
        InterfacePSATempVision."Work Package Code" := JobLedgerEntry."KVSPSAWork Package Code";
        InterfacePSATempVision."Phase Code" := JobLedgerEntry.KVSPSASourceICPartnerPhaseCode;
        InterfacePSATempVision."Task Code" := JobLedgerEntry.KVSPSASourceICPartnerTaskCode;
        InterfacePSATempVision."Step Code" := JobLedgerEntry.KVSPSASourceICPartnerStepCode;
        InterfacePSATempVision.Reversal := JobLedgerEntry."KVSPSAValue Correction";

        InterfacePSATempVision."Start Time" := 0T;
        InterfacePSATempVision."End Time" := 0T;
        InterfacePSATempVision.Break := 0;

        InterfacePSATempVision."Work Time Qty." := JobLedgerEntry."Quantity (Base)";

        InterfacePSATempVision.Insert(true);
    end;

    local procedure IsTransferNecessary(JobLedgerEntry: Record "Job Ledger Entry") IsTimeRequired: Boolean;
    var
        Resource: Record Resource;
    begin
        JobLedgerEntry.TestField(Type, JobLedgerEntry.Type::Resource);
        JobLedgerEntry.TestField("No.");
        Resource.Get(JobLedgerEntry."No.");

        IsTimeRequired := Resource.KVSPSAIsInternalPerson();
    end;

    local procedure UpdateJobLedgerEntry(EntryNo: Integer; TransferredTimeStamp: DateTime);
    var
        JobLedgerEntry: Record "Job Ledger Entry";
    begin
        JobLedgerEntry.Get(EntryNo);
        JobLedgerEntry.KVSPSATVTransferredTempVision := TransferredTimeStamp;
        JobLedgerEntry.Modify();
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Job Jnl.-Post Line", OnAfterRunCode, '', false, false)]
    local procedure "Job Jnl.-Post Line_OnAfterRunCode"(var Sender: Codeunit "Job Jnl.-Post Line"; var JobJournalLine: Record "Job Journal Line"; var JobLedgEntryNo: Integer; var JobRegister: Record "Job Register"; var NextEntryNo: Integer)
    var
        KVSPSAWorkPackage: record "KVSPSAWork Package";
        JobLedgerEntry: Record "Job Ledger Entry";
    begin
        if JobLedgerEntry.get(JobLedgEntryNo) then
            if KVSPSAWorkPackage.get(JobLedgerEntry."KVSPSAWork Package Code") then
                if KVSPSAWorkPackage.HISTransJobEntryToPSATempVis then begin
                    JobLedgerEntry.HISTransToPSATempVision := true;
                    JobLedgerEntry.Modify(false);
                end;
    end;
}