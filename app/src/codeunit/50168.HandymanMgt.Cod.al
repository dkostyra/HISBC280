codeunit 50168 HISHandymanMgt
{
    TableNo = "GSG Inbound Order Header";

    trigger OnRun()
    var
        Job: Record Job;
        JobTemplate: Record "KVSPSAJob Template";
        Customer: Record Customer;
        PSPHeader: Record KVSPSAJobPSPHeader;
        Resource: Record Resource;
        CopyPSPTemplateMgt: Codeunit KVSPSACopyPSPTemplateMgmt;
        UpdateOnly: Boolean;
        JobCreatedLbl: Label 'Job %1 has been created';
        JobUpdatedLbl: Label 'Job %1 has been updated';
    begin
        GlobalHandymanAddinSettings.Get();
        if not GetCustomer(Customer, Rec) then
            exit;
        if not GetJobTemplate(Rec, JobTemplate) then
            exit;
        if not GetResource(Resource, Rec) then
            exit;

        if Rec.OrderType = '10' then
            exit;

        UpdateOnly := CheckForJobExists(Customer."No.", Job, Rec);
        if UpdateOnly then begin
            GetPSPHeader(PSPHeader, Job);
            AddPSPLinesFromTemplate(GetLastLineNo(PSPHeader), PSPHeader, Rec, Job, JobTemplate);
            Message(JobUpdatedLbl, Job."No.");
        end
        else begin
            Rec.TestField(OrderName);
            Rec.TestField(ResponsibilityCenter);
            Job.Init();
            Job.KVSPSASetInsertFromTemplate(true);
            Job.KVSPSACreateJob(JobTemplate.Code);
            Job."Starting Date" := Today;
            Job.Insert(true);
            EditJobFields(Rec, Resource, Job);
            CopyPSPTemplateMgt.InsertFirstPSPFromTemplate(Job);
            Message(JobCreatedLbl, Job."No.");
        end;
        Rec.KVSProjectNo := Job."No.";
        Rec.HWS_Process_Status := Rec.HWS_Process_Status::"1";
        Rec.Modify();
    end;

    #region Eventsubscriber
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"GSG Sales Order Update", OnAfterInsertSalesOrderItemLine, '', false, false)]
    local procedure OnAfterInsertSalesOrderItemLine(var InboundOrderHeader: Record "GSG Inbound Order Header"; var InboundMaterialLine: Record "GSG Inb. Order Material Line"; var SalesLine: Record "Sales Line")
    begin
        UpdateJobInfosInSalesLine(SalesLine, InboundOrderHeader);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"GSG Sales Order Update", OnBeforeUpdateSalesOrderItemLine, '', false, false)]
    local procedure OnBeforeUpdateSalesOrderItemLine(var InboundOrderHeader: Record "GSG Inbound Order Header"; var SalesLine: Record "Sales Line")
    begin
        UpdateJobInfosInSalesLine(SalesLine, InboundOrderHeader);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"GSG Sales Order Update", OnBeforeUpdateSalesHeader, '', false, false)]
    local procedure OnBeforeUpdateSalesHeader(var InboundOrderHeader: Record "GSG Inbound Order Header"; var SalesHeader: Record "Sales Header")
    begin
        UpdateJobInfosInSalesHeader(SalesHeader, InboundOrderHeader);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::KVSPSATaskLinkManagement, KVSPSAOnBeforeHandleDates, '', false, false)]
    local procedure CalcDurationWithoutCalendarForOpenEndingDate(var Type: Option FromStartingDate,FromEndingDate,FromDuration; var StartingDate: Date; var EndingDate: Date; var Duration: Integer; var IsHandled: Boolean)
    begin
        if IsHandled then
            exit;
        if not (Type in [Type::FromStartingDate, Type::FromEndingDate]) then
            exit;
        if (EndingDate <> GetOpenEndingDate()) or (StartingDate = 0D) or (StartingDate > EndingDate) then
            exit;

        Duration := CalcWeekdaysBetween(StartingDate, EndingDate);
        IsHandled := true;
    end;

    #endregion

    #region Globals
    var
        GlobalHandymanAddinSettings: Record "GSG Handyman Add-in Settings";
    #endregion

    #region procedures
    procedure GetOpenEndingDate(): Date
    begin
        exit(20991231D);
    end;

    procedure CreateJournalLines(var InboundOrderHeader: Record "GSG Inbound Order Header")
    var
        InbOrderMaterialLine: Record "GSG Inb. Order Material Line";
        InbOrderSalarycode: Record "GSG Inbound Order Salarycode";
        Job: Record Job;
        JobJournalLinesPostedLbl: Label 'Materials have been posted';
        JobTimeJournalLinesPostedLbl: Label 'Hours/Costs have been posted';
    begin
        GlobalHandymanAddinSettings.Get();
        if not CheckForJobExists(InboundOrderHeader.CustomerNo, Job, InboundOrderHeader) then
            exit;

        GlobalHandymanAddinSettings.TestField(MiscellaniousItemsNumber);
        InbOrderMaterialLine.SetRange(HSID, InboundOrderHeader.HSID);
        InbOrderMaterialLine.SetRange(Exclude, false);
        InbOrderMaterialLine.SetFilter(HISProcessed, '=%1', false);
        if InbOrderMaterialLine.FindSet() then begin
            repeat
                if (InboundOrderHeader.OrderType = '10') and (InbOrderMaterialLine.Phase <> '') then  // Besser MaterialID <>'' statt Phase <> ''
                    CreateJobJournalLineForBudgetLine(InbOrderMaterialLine, InboundOrderHeader, Job)
                else
                    CreateJobJournalLine(InbOrderMaterialLine, InboundOrderHeader, Job, GlobalHandymanAddinSettings.MiscellaniousItemsNumber);
            until InbOrderMaterialLine.Next() = 0;
            Message(JobJournalLinesPostedLbl);
        end;

        GlobalHandymanAddinSettings.TestField(HISWorkTypeBrake);
        GlobalHandymanAddinSettings.TestField(HISJobTimeJnlTemplateName);
        GlobalHandymanAddinSettings.TestField(HISWorkTypeTravelKilometer);
        GlobalHandymanAddinSettings.TestField(HISWorkTypeTravelTime);

        InbOrderSalarycode.SetRange(HSID, InboundOrderHeader.HSID);
        InbOrderSalarycode.SetRange(Exclude, false);
        InbOrderSalarycode.SetFilter(SalaryCode, '<>%1', GlobalHandymanAddinSettings.HISWorkTypeBrake);
        InbOrderSalarycode.SetFilter(HISProcessed, '=%1', false);
        if InbOrderSalarycode.FindSet() then begin
            repeat
                if InbOrderSalarycode.SalaryCode = GlobalHandymanAddinSettings.HISWorkTypeTravelKilometer then
                    CreateJobJournalLineForKilometer(InbOrderSalarycode, InboundOrderHeader, Job, false)
                else
                    CreateJobTimeJournalLine(InbOrderSalarycode, InboundOrderHeader, Job, false);
            until InbOrderSalarycode.Next() = 0;
            Message(JobTimeJournalLinesPostedLbl);
        end;
    end;

    procedure ReleaseMaterials(var InboundOrderHeader: Record "GSG Inbound Order Header")
    var
        InbOrderMaterialLine: Record "GSG Inb. Order Material Line";
        Job: Record Job;
        JobJournalLinesPostedLbl: Label 'Materials have been posted';
        NoMaterialsToPostLbl: Label 'No materials to post';
        JobNotUpdatedLbl: Label 'The job has not been created or updated yet or the order has already been released.';
    begin
        if InboundOrderHeader.OrderType <> '10' then
            if InboundOrderHeader.HWS_Process_Status <> InboundOrderHeader.HWS_Process_Status::"1" then
                Error(JobNotUpdatedLbl);

        InboundOrderHeader.CalcFields(MatExists, TimeExists);
        if not InboundOrderHeader.MatExists then
            Error(NoMaterialsToPostLbl);

        GlobalHandymanAddinSettings.Get();
        if not CheckForJobExists(InboundOrderHeader.CustomerNo, Job, InboundOrderHeader) then
            exit;

        GlobalHandymanAddinSettings.TestField(MiscellaniousItemsNumber);
        InbOrderMaterialLine.SetRange(HSID, InboundOrderHeader.HSID);
        InbOrderMaterialLine.SetRange(Exclude, false);
        InbOrderMaterialLine.SetFilter(HISProcessed, '=%1', false);
        InbOrderMaterialLine.SetFilter(Quantity, '<>%1', 0);
        if InbOrderMaterialLine.FindSet() then begin
            repeat
                if (InboundOrderHeader.OrderType = '10') and (InbOrderMaterialLine.Phase <> '') then
                    CreateJobJournalLineForBudgetLine(InbOrderMaterialLine, InboundOrderHeader, Job)
                else
                    CreateJobJournalLine(InbOrderMaterialLine, InboundOrderHeader, Job, GlobalHandymanAddinSettings.MiscellaniousItemsNumber);
            until InbOrderMaterialLine.Next() = 0;
            Message(JobJournalLinesPostedLbl);
        end;

        InboundOrderHeader.MatProcessed := true;
        if not InboundOrderHeader.TimeExists or InboundOrderHeader.TimeProcecced then
            InboundOrderHeader.HWS_Process_Status := InboundOrderHeader.HWS_Process_Status::"2";
        InboundOrderHeader.Modify();
    end;

    procedure ReleaseHours(var InboundOrderHeader: Record "GSG Inbound Order Header")
    var
        InbOrderSalarycode: Record "GSG Inbound Order Salarycode";
        Job: Record Job;
        InternalOrder: Boolean;
        JobTimeJournalLinesPostedLbl: Label 'Hours/Costs have been posted';
        NoHoursToPostLbl: Label 'No hours to post';
        JobNotUpdatedLbl: Label 'The job has not been created or updated yet or the order has already been released.';
    begin
        if (InboundOrderHeader.OrderType <> '10') and (InboundOrderHeader.InternalOrder <> 1) then
            if InboundOrderHeader.HWS_Process_Status <> InboundOrderHeader.HWS_Process_Status::"1" then
                Error(JobNotUpdatedLbl);

        InboundOrderHeader.CalcFields(MatExists, TimeExists);
        if not InboundOrderHeader.TimeExists then
            Error(NoHoursToPostLbl);

        GlobalHandymanAddinSettings.Get();
        if InboundOrderHeader.InternalOrder = 1 then begin
            Job.Get(InboundOrderHeader.MainOrder);
            InternalOrder := true
        end else begin
            InternalOrder := false;
            if not CheckForJobExists(InboundOrderHeader.CustomerNo, Job, InboundOrderHeader) then
                exit;
        end;

        GlobalHandymanAddinSettings.TestField(HISWorkTypeBrake);
        GlobalHandymanAddinSettings.TestField(HISJobTimeJnlTemplateName);
        GlobalHandymanAddinSettings.TestField(HISWorkTypeTravelKilometer);
        GlobalHandymanAddinSettings.TestField(HISWorkTypeTravelTime);

        InbOrderSalarycode.SetRange(HSID, InboundOrderHeader.HSID);
        InbOrderSalarycode.SetRange(Exclude, false);
        InbOrderSalarycode.SetFilter(SalaryCode, '<>%1', GlobalHandymanAddinSettings.HISWorkTypeBrake);
        InbOrderSalarycode.SetFilter(HISProcessed, '=%1', false);
        if InbOrderSalarycode.FindSet() then begin
            repeat
                if InbOrderSalarycode.SalaryCode = GlobalHandymanAddinSettings.HISWorkTypeTravelKilometer then
                    CreateJobJournalLineForKilometer(InbOrderSalarycode, InboundOrderHeader, Job, InternalOrder)
                else
                    CreateJobTimeJournalLine(InbOrderSalarycode, InboundOrderHeader, Job, InternalOrder);
            until InbOrderSalarycode.Next() = 0;
            Message(JobTimeJournalLinesPostedLbl);
        end;

        InboundOrderHeader.TimeProcecced := true;
        if not InboundOrderHeader.MatExists or InboundOrderHeader.MatProcessed then
            InboundOrderHeader.HWS_Process_Status := InboundOrderHeader.HWS_Process_Status::"2";
        InboundOrderHeader.Modify();
    end;
    #endregion

    #region local procedures
    local procedure GetCustomer(var Customer: Record Customer; InboundOrderHeader: Record "GSG Inbound Order Header"): Boolean
    var
        CustomerNotFoundError: Label 'Customer %1 does not exist', Comment = 'Debitor %1 existiert nicht';
    begin
        if not Customer.Get(InboundOrderHeader.CustomerNo) then begin
            InboundOrderHeader.UpdateError := true;
            InboundOrderHeader.UpdateErrorText := StrSubstNo(CustomerNotFoundError, InboundOrderHeader.CustomerNo);
            InboundOrderHeader.Modify();
            exit(false);
        end;
        exit(true);
    end;

    local procedure CheckForJobExists(CustomerNo: Code[20]; var Job: Record Job; InboundOrderHeader: Record "GSG Inbound Order Header"): Boolean
    begin
        Job.Reset();
        Job.SetRange("Sell-to Customer No.", CustomerNo);
        case InboundOrderHeader.OrderType of
            '10':
                Job.SetRange("No.", InboundOrderHeader.MainOrder);
            '11':
                Job.SetRange("KVSPSAJob Type", GlobalHandymanAddinSettings.HISJobTypeRepair);
            '12', '13':
                Job.SetRange("KVSPSAExt. Job No.", InboundOrderHeader.ContractID);
        end;
        Job.SetFilter(Status, '<>%1', Job.Status::Completed);
        if not Job.FindFirst() then
            exit(false);
        exit(true);
    end;

    local procedure GetJobTemplate(var InboundOrderHeader: Record "GSG Inbound Order Header"; var JobTemplate: Record "KVSPSAJob Template"): Boolean
    var
        OrderTypeMapping: Record HISHandymanOrderTypeMapping;
        OrderTypeMappingMissingLbl: Label 'The Mapping for Order Type %1 is missing', Comment = 'Das Mapping für den Auftragstyp %1 fehlt';
    begin
        if not OrderTypeMapping.Get(InboundOrderHeader.OrderType) then begin
            InboundOrderHeader.UpdateError := true;
            InboundOrderHeader.UpdateErrorText := StrSubstNo(OrderTypeMappingMissingLbl, InboundOrderHeader.OrderType);
            InboundOrderHeader.Modify();
            exit(false);
        end;
        JobTemplate.Get(OrderTypeMapping."Job Template");
        exit(true);
    end;

    local procedure GetPSPHeader(var PSPHeader: Record KVSPSAJobPSPHeader; Job: Record Job)
    begin
        Job.CalcFields("KVSPSAActive Job Budget Name", "KVSPSAActive Version No.");
        PSPHeader.Get(Job."No.", Job."KVSPSAActive Job Budget Name", Job."KVSPSAActive Version No.");
    end;

    local procedure GetLastLineNo(PSPHeader: Record KVSPSAJobPSPHeader): Integer
    var
        JobPSPLine: Record KVSPSAJobPSPLine;
    begin
        JobPSPLine.SetRange("Job No.", PSPHeader."Job No.");
        JobPSPLine.SetRange("Job Budget Name", PSPHeader."Job Budget Name");
        JobPSPLine.SetRange("Version No.", PSPHeader."Version No.");
        if not JobPSPLine.FindLast() then
            exit(10000);

        exit(JobPSPLine."Line No." + 10000);
    end;

    local procedure EditJobFields(InboundOrderHeader: Record "GSG Inbound Order Header"; Resource: Record Resource; var Job: Record Job)
    begin
        Job.Description := CopyStr(InboundOrderHeader.OrderName, 1, MaxStrLen(Job.Description));
        Job.Validate("Sell-to Customer No.", InboundOrderHeader.CustomerNo);
        Job.Validate("Bill-to Customer No.", InboundOrderHeader.CustomerNo);
        Job.Validate("KVSPSAResponsibility Center", InboundOrderHeader.ResponsibilityCenter);
        Job.Validate("Person Responsible", Resource."No.");
        Job.Validate("KVSPSASalesperson Code", Resource."No.");
        Job."Ending Date" := GetOpenEndingDate();
        if InboundOrderHeader.OrderType <> '11' then
            Job."KVSPSAExt. Job No." := InboundOrderHeader.ContractID;
        Job.Modify();
        FinishJob(Job);
    end;

    local procedure GetResource(var Resource: Record Resource; var InboundOrderHeader: Record "GSG Inbound Order Header"): Boolean
    var
        ResourceNotFoundLbl: Label 'The Resource with Salesperson/Purchase Code %1 could not be found';
    begin
        Resource.SetRange("HISSalesperson/Purchaser Code", InboundOrderHeader.Manager);
        if not Resource.FindFirst() then begin
            InboundOrderHeader.UpdateError := true;
            InboundOrderHeader.UpdateErrorText := StrSubstNo(ResourceNotFoundLbl, InboundOrderHeader.Manager);
            InboundOrderHeader.Modify();
            exit(false);
        end;
        exit(true);
    end;

    local procedure AddPSPLinesFromTemplate(NextLineNo: Integer; PSPHeader: Record KVSPSAJobPSPHeader; InboundOrderHeader: Record "GSG Inbound Order Header"; Job: Record Job; JobTemplate: Record "KVSPSAJob Template")
    var
        JobPSPLine: Record KVSPSAJobPSPLine;
        CopyPSPTemplateMgt: Codeunit KVSPSACopyPSPTemplateMgmt;
    begin
        JobPSPLine.SetRange("Job No.", Job."No.");
        JobPSPLine.SetRange("Step Code", CopyStr(InboundOrderHeader.Address1, 1, MaxStrLen(JobPSPLine."Step Code")));
        JobPSPLine.SetRange(Active, true);
        if not JobPSPLine.IsEmpty then
            exit;

        JobPSPLine.Init();
        JobPSPLine.SetSkipWPText(true);
        JobPSPLine."Job No." := PSPHeader."Job No.";
        JobPSPLine."Job Budget Name" := PSPHeader."Job Budget Name";
        JobPSPLine."Version No." := PSPHeader."Version No.";
        JobPSPLine."Line No." := NextLineNo;
        JobPSPLine.Insert(true);
        JobPSPLine."Invoice Currency Factor" := PSPHeader."Invoice Currency Factor";
        JobPSPLine."Invoice Currency Date" := PSPHeader."Invoice Currency Date";
        JobPSPLine."Starting Date" := 0D;
        JobPSPLine."Ending Date" := 0D;
        JobPSPLine.PSPStatus := JobPSPLine.PSPStatus::Open;
        JobPSPLine.Active := true;
        JobPSPLine."Location Code" := Job."Location Code";
        JobPSPLine."Bin Code" := Job."Bin Code";
        JobPSPLine.Type := JobPSPLine.Type::Block;
        JobPSPLine."No." := JobTemplate.Code;
        JobPSPLine.Validate(Type, JobPSPLine.Type::Block);
        JobPSPLine.Validate("No.", JobTemplate.Code);
        JobPSPLine.Modify(true);

        CopyPSPTemplateMgt.SetHideConfirm(true);
        CopyPSPTemplateMgt.SetHideMessage(true);
        CopyPSPTemplateMgt.SetCommitIsSupressed(true);
        CopyPSPTemplateMgt.ExplodeCatalog(JobPSPLine);
        CopyPSPTemplateMgt.SetHideConfirm(false);
        CopyPSPTemplateMgt.SetHideMessage(false);
        CopyPSPTemplateMgt.SetCommitIsSupressed(false);
    end;

    local procedure CreateJobJournalLine(InbOrderMaterialLine: Record "GSG Inb. Order Material Line"; InboundOrderHeader: Record "GSG Inbound Order Header"; Job: Record Job; MiscellaneousItem: Code[20])
    var
        JobJournalLine: Record "Job Journal Line";
        JobPSPLine: Record KVSPSAJobPSPLine;
        Item: Record Item;
        WorkPackageMapping: Record HISHandymanWorkPackageMapping;
        Location: Record Location;
        JobJnlPostLine: Codeunit "Job Jnl.-Post Line";
    begin

        Item.Get(InbOrderMaterialLine.ItemNo);
        if Item."HISNo Usage From Handyman" then
            exit;

        if InbOrderMaterialLine.ItemNo = MiscellaneousItem then begin
            WorkPackageMapping.Get(Enum::HISHandymanWorkPackageType::Revenues);
            GetJobPSPLine(JobPSPLine, Job."No.", WorkPackageMapping."Work Package", InboundOrderHeader, true, false);
        end
        else begin
            WorkPackageMapping.Get(Enum::HISHandymanWorkPackageType::Material);
            GetJobPSPLine(JobPSPLine, Job."No.", WorkPackageMapping."Work Package", InboundOrderHeader, true, false);
        end;

        Location.Get(CopyStr(InbOrderMaterialLine.StoreNo, 1, MaxStrLen(Location.Code)));

        JobJournalLine.Init();
        if InbOrderMaterialLine.ItemNo = MiscellaneousItem then
            JobJournalLine."Entry Type" := JobJournalLine."Entry Type"::Sale
        else
            JobJournalLine."Entry Type" := JobJournalLine."Entry Type"::Usage;
        JobJournalLine.Validate("Job No.", Job."No.");
        JobJournalLine.Validate("KVSPSAWork Package Code", JobPSPLine."No.");
        JobJournalLine."KVSPSAPhase Code" := JobPSPLine."Phase Code";
        JobJournalLine."KVSPSAStep Code" := JobPSPLine."Step Code";
        JobJournalLine."KVSPSATask Code" := JobPSPLine."Task Code";
        JobJournalLine."Document No." := Format(InboundOrderHeader.HSID);
        JobJournalLine."Posting Date" := Today;
        JobJournalLine."Document Date" := Today;
        JobJournalLine."KVSPSAEfficiency Date" := InbOrderMaterialLine.Date3;
        JobJournalLine.Type := JobJournalLine.Type::Item;
        JobJournalLine.Validate("No.", InbOrderMaterialLine.ItemNo);
        if Item.Type = Item.Type::Inventory then begin
            JobJournalLine.Validate("Location Code", CopyStr(InbOrderMaterialLine.StoreNo, 1, MaxStrLen(JobJournalLine."Location Code")));
            if Location."Bin Mandatory" then
                JobJournalLine.Validate("Bin Code", CopyStr(InbOrderMaterialLine.Bin, 1, MaxStrLen(JobJournalLine."Bin Code")));
        end;
        JobJournalLine.Validate(Quantity, InbOrderMaterialLine.Quantity);
        JobJournalLine.Validate("Unit of Measure Code", Item."Base Unit of Measure");
        if InbOrderMaterialLine.ItemNo = MiscellaneousItem then
            JobJournalLine.Validate("Unit Cost (LCY)", 0);
        JobJournalLine.Validate("Unit Price", InbOrderMaterialLine.CustomerPrice);
        JobJournalLine.Description := CopyStr(InbOrderMaterialLine.Description3, 1, MaxStrLen(JobJournalLine.Description));
        CalculateDimensionsForJobJournalLine(JobJournalLine);
        JobJnlPostLine.Run(JobJournalLine);

        InbOrderMaterialLine.HISProcessed := true;
        InbOrderMaterialLine.Modify();
    end;

    local procedure CreateJobJournalLineForBudgetLine(InbOrderMaterialLine: Record "GSG Inb. Order Material Line"; InboundOrderHeader: Record "GSG Inbound Order Header"; Job: Record Job)
    var
        JobBudgetLine: Record "KVSPSA Job Budget Line";
        JobJournalLine: Record "Job Journal Line";
        Item: Record Item;
        Location: Record Location;
        JobJnlPostLine: Codeunit "Job Jnl.-Post Line";
    begin
        Item.Get(InbOrderMaterialLine.ItemNo);
        if Item."HISNo Usage From Handyman" then
            exit;

        JobBudgetLine.SetRange("To-Do No.", InbOrderMaterialLine.Phase);
        JobBudgetLine.FindFirst();

        Location.Get(CopyStr(InbOrderMaterialLine.StoreNo, 1, MaxStrLen(Location.Code)));

        JobJournalLine.Init();
        JobJournalLine."Entry Type" := JobJournalLine."Entry Type"::Usage;
        JobJournalLine.Validate("Job No.", Job."No.");
        JobJournalLine.Validate("KVSPSAWork Package Code", JobBudgetLine."Work Package Code");
        JobJournalLine."KVSPSATo-Do No.19" := JobBudgetLine."To-Do No.";
        JobJournalLine."KVSPSAPhase Code" := JobBudgetLine."Phase Code";
        JobJournalLine."KVSPSAStep Code" := JobBudgetLine."Step Code";
        JobJournalLine."KVSPSATask Code" := JobBudgetLine."Task Code";
        JobJournalLine."Document No." := Format(InboundOrderHeader.HSID);
        JobJournalLine."Posting Date" := Today;
        JobJournalLine."Document Date" := Today;
        JobJournalLine."KVSPSAEfficiency Date" := InbOrderMaterialLine.Date3;
        JobJournalLine.Type := JobJournalLine.Type::Item;
        JobJournalLine.Validate("No.", InbOrderMaterialLine.ItemNo);
        if Item.Type = Item.Type::Inventory then begin
            JobJournalLine.Validate("Location Code", CopyStr(InbOrderMaterialLine.StoreNo, 1, MaxStrLen(JobJournalLine."Location Code")));
            if Location."Bin Mandatory" then
                JobJournalLine.Validate("Bin Code", CopyStr(InbOrderMaterialLine.Bin, 1, MaxStrLen(JobJournalLine."Bin Code")));
        end;
        JobJournalLine.Validate(Quantity, InbOrderMaterialLine.Quantity);
        JobJournalLine.Validate("Unit of Measure Code", Item."Base Unit of Measure");
        JobJournalLine.Validate("Unit Price", InbOrderMaterialLine.CustomerPrice);
        JobJournalLine.Description := CopyStr(InbOrderMaterialLine.Description3, 1, MaxStrLen(JobJournalLine.Description));
        CalculateDimensionsForJobJournalLine(JobJournalLine);
        JobJnlPostLine.Run(JobJournalLine);

        InbOrderMaterialLine.HISProcessed := true;
        InbOrderMaterialLine.Modify();
    end;

    procedure CreateJobJournalLineForKilometer(InbOrderSalarycode: Record "GSG Inbound Order Salarycode"; InboundOrderHeader: Record "GSG Inbound Order Header"; Job: Record Job; InternalOrder: Boolean)
    var
        JobJournalLine: Record "Job Journal Line";
        JobPSPLine: Record KVSPSAJobPSPLine;
        WorkTypeMapping: Record HISHandymanWorkTypeMapping;
        JobJnlPostLine: Codeunit "Job Jnl.-Post Line";
    begin
        GlobalHandymanAddinSettings.Get();
        WorkTypeMapping.Get(CopyStr(InbOrderSalarycode.SalaryCode, 1, MaxStrLen(WorkTypeMapping."Work Type")));
        GetJobPSPLine(JobPSPLine, Job."No.", WorkTypeMapping."Work Package", InboundOrderHeader, false, InternalOrder);

        JobJournalLine.Init();
        JobJournalLine."Entry Type" := JobJournalLine."Entry Type"::Usage;
        JobJournalLine.Validate("Job No.", Job."No.");
        JobJournalLine.Type := JobJournalLine.Type::Resource;
        JobJournalLine.Validate("No.", InbOrderSalarycode.EmployeeNo);
        JobJournalLine."KVSPSAPhase Code" := JobPSPLine."Phase Code";
        JobJournalLine."KVSPSAStep Code" := JobPSPLine."Step Code";
        JobJournalLine."KVSPSATask Code" := JobPSPLine."Task Code";
        JobJournalLine.Validate("KVSPSAWork Package Code", JobPSPLine."No.");
        JobJournalLine."Document No." := Format(InboundOrderHeader.HSID);
        JobJournalLine."Posting Date" := Today;
        JobJournalLine."Document Date" := Today;
        JobJournalLine."KVSPSAEfficiency Date" := DT2Date(InbOrderSalarycode.Date);
        JobJournalLine.Validate(Quantity, InbOrderSalarycode.Amount);
        JobJournalLine.Description := CopyStr(InbOrderSalarycode.Info, 1, MaxStrLen(JobJournalLine.Description));
        CalculateDimensionsForJobJournalLine(JobJournalLine);
        JobJnlPostLine.Run(JobJournalLine);

        InbOrderSalarycode.HISProcessed := true;
        InbOrderSalarycode.Modify();
    end;

    procedure CreateJobTimeJournalLine(InbOrderSalarycode: Record "GSG Inbound Order Salarycode"; InboundOrderHeader: Record "GSG Inbound Order Header"; Job: Record Job; InternalOrder: Boolean)
    var
        JobTimeJournalLine: Record KVSPSAJobTimeJournalLine;
        JobJournalLine: Record "Job Journal Line";
        JobPSPLine: Record KVSPSAJobPSPLine;
        JobTimeJnlBatch: Record KVSPSAJobTimeJournalBatch;
        WorkTypeMapping: Record HISHandymanWorkTypeMapping;
        JobTimeJnlPostLine: Codeunit "KVSPSAJob-Time Jnl.-Post Line";
        JobJnlPostLine: Codeunit "Job Jnl.-Post Line";
    begin
        if InternalOrder then begin
            GlobalHandymanAddinSettings.Get();
            GetJobPSPLine(JobPSPLine, Job."No.", GlobalHandymanAddinSettings.HISWorkPackageUnprodHours, InboundOrderHeader, false, InternalOrder);
        end
        else begin
            WorkTypeMapping.Get(CopyStr(InbOrderSalarycode.SalaryCode, 1, MaxStrLen(WorkTypeMapping."Work Type")));
            GetJobPSPLine(JobPSPLine, Job."No.", WorkTypeMapping."Work Package", InboundOrderHeader, false, InternalOrder);
        end;
        if not GetJobTimeJnlBatch(JobTimeJnlBatch, InbOrderSalarycode.EmployeeNo, InboundOrderHeader) then
            exit;

        JobTimeJournalLine.Init();
        JobTimeJournalLine.Validate("Journal Template Name", GlobalHandymanAddinSettings.HISJobTimeJnlTemplateName);
        JobTimeJournalLine.Validate("Journal Batch Name", JobTimeJnlBatch.Name);
        JobTimeJournalLine."Resource No." := InbOrderSalarycode.EmployeeNo;
        JobTimeJournalLine.Validate("Job No.", Job."No.");
        JobTimeJournalLine."Work Package Code" := JobPSPLine."No.";
        JobTimeJournalLine."Work Type Code" := CopyStr(InbOrderSalarycode.SalaryCode, 1, MaxStrLen(JobTimeJournalLine."Work Type Code"));
        JobTimeJournalLine."Phase Code" := JobPSPLine."Phase Code";
        JobTimeJournalLine."Step Code" := JobPSPLine."Step Code";
        JobTimeJournalLine."Task Code" := JobPSPLine."Task Code";
        JobTimeJournalLine."Posting Date" := DT2Date(InbOrderSalarycode.Date);
        JobTimeJournalLine.Validate(Quantity, InbOrderSalarycode.Amount);
        JobTimeJournalLine.Description := CopyStr(InbOrderSalarycode.Info, 1, MaxStrLen(JobTimeJournalLine.Description));
        JobTimeJournalLine.KVSPSATVTransfertoTempVision := true;
        if InternalOrder then
            JobTimeJournalLine."Shortcut Dimension 1 Code" := Job."Global Dimension 1 Code";

        JobTimeJnlPostLine.Run(JobTimeJournalLine);
        InsertJobJnlBatchLine(JobJournalLine, JobPSPLine, InbOrderSalarycode.Date, InboundOrderHeader);
        JobJnlPostLine.Run(JobJournalLine);

        InbOrderSalarycode.HISProcessed := true;
        InbOrderSalarycode.Modify();
    end;

    local procedure GetJobPSPLine(var JobPSPLine: Record KVSPSAJobPSPLine; JobNo: Code[20]; WorkPackage: Code[20]; InboundOrderHeader: Record "GSG Inbound Order Header"; FilterInstallationSite: Boolean; InternalOrder: Boolean)
    begin
        JobPSPLine.SetRange("Job No.", JobNo);
        if not InternalOrder then
            if InboundOrderHeader.OrderType = '10' then begin
                if FilterInstallationSite then
                    JobPSPLine.SetRange("HISInstallation Site", InboundOrderHeader.Address4);
            end else
                JobPSPLine.SetRange("Step Code", CopyStr(InboundOrderHeader.Address1, 1, MaxStrLen(JobPSPLine."Step Code")));
        JobPSPLine.SetRange("No.", WorkPackage);
        JobPSPLine.SetRange(Active, true);
        JobPSPLine.FindFirst();
    end;

    local procedure GetJobTimeJnlBatch(JobTimeJnlBatch: Record KVSPSAJobTimeJournalBatch; ResourceNo: Code[20]; var InboundOrderHeader: Record "GSG Inbound Order Header"): Boolean
    var
        NoJnlBatchFoundErrorLbl: Label 'No Journal Template found for Resource %1';
    begin
        JobTimeJnlBatch.SetRange("Journal Template Name", GlobalHandymanAddinSettings.HISJobTimeJnlTemplateName);
        JobTimeJnlBatch.SetRange("Res.-No.", ResourceNo);
        if not JobTimeJnlBatch.FindFirst() then begin
            InboundOrderHeader.UpdateErrorText := StrSubstNo(NoJnlBatchFoundErrorLbl, ResourceNo);
            InboundOrderHeader.UpdateError := true;
            InboundOrderHeader.Modify();
            exit(false);
        end;
        exit(true);
    end;

    local procedure UpdateJobInfosInSalesLine(var SalesLine: Record "Sales Line"; InboundOrderHeader: Record "GSG Inbound Order Header")
    var
        Job: Record Job;
        JobPSPLine: Record KVSPSAJobPSPLine;
        WorkpackageMapping: Record HISHandymanWorkPackageMapping;
    begin
        CheckForJobExists(InboundOrderHeader.CustomerNo, Job, InboundOrderHeader);
        WorkpackageMapping.Get(Enum::HISHandymanWorkPackageType::Revenues);
        GetJobPSPLine(JobPSPLine, Job."No.", WorkpackageMapping."Work Package", InboundOrderHeader, false, false);

        SalesLine.Validate("Job No.", Job."No.");
        SalesLine."KVSPSAWork Package Code" := JobPSPLine."No.";
        SalesLine."KVSPSAPhase Code" := JobPSPLine."Phase Code";
        SalesLine."KVSPSAStep Code" := JobPSPLine."Step Code";
        SalesLine."KVSPSATask Code" := JobPSPLine."Task Code";
        SalesLine.Modify();
    end;

    local procedure UpdateJobInfosInSalesHeader(var SalesHeader: Record "Sales Header"; InboundOrderHeader: Record "GSG Inbound Order Header")
    var
        Job: Record Job;
    begin
        if not CheckForJobExists(InboundOrderHeader.CustomerNo, Job, InboundOrderHeader) then
            exit;

        if SalesHeader."KVSPSAJob No." <> '' then
            exit;

        SalesHeader.Validate("KVSPSAJob No.", Job."No.");
        SalesHeader.Modify();
    end;

    local procedure FinishJob(var Job: Record Job)
    var
        JobsSetup: Record "Jobs Setup";
        MandatoryFieldsLib: Codeunit "KVSPSA Mandatory Fields Lib";
    begin
        JobsSetup.Get();
        if JobsSetup.KVSPSACheckMandatoryFieldsJob then
            MandatoryFieldsLib.CheckMandatoryFieldsJob(Job, false, true);

        Job.Modify();
    end;

    local procedure InsertJobJnlBatchLine(var JobJournalLine: Record "Job Journal Line"; JobPSPLine: Record KVSPSAJobPSPLine; PostingDate: DateTime; InboundOrderHeader: Record "GSG Inbound Order Header")
    var
        WorkType: Record "Work Type";
        Resource: Record Resource;
        JobTimeLedgerEntry: Record KVSPSAJobTimeLedgerEntry;
    begin
        if not GetJobTimeLedgerEntry(JobTimeLedgerEntry, JobPSPLine, PostingDate) then
            exit;
        JobJournalLine.Reset();

        if not Resource.Get(JobTimeLedgerEntry."Resource No.") then
            exit;

        Resource.TestField("Base Unit of Measure");

        if JobTimeLedgerEntry."Work Type Code" <> '' then
            WorkType.Get(JobTimeLedgerEntry."Work Type Code");

        InsertJobJournalLine(JobJournalLine, JobPSPLine, InboundOrderHeader, JobTimeLedgerEntry);
    end;

    local procedure GetJobTimeLedgerEntry(var JobTimeLedgerEntry: Record KVSPSAJobTimeLedgerEntry; JobPSPLine: Record KVSPSAJobPSPLine; PostingDate: DateTime): Boolean
    begin
        JobTimeLedgerEntry.SetRange("Job No.", JobPSPLine."Job No.");
        JobTimeLedgerEntry.SetRange("Work Package Code", JobPSPLine."No.");
        JobTimeLedgerEntry.SetRange("Phase Code", JobPSPLine."Phase Code");
        JobTimeLedgerEntry.SetRange("Task Code", JobPSPLine."Task Code");
        JobTimeLedgerEntry.SetRange("Step Code", JobPSPLine."Step Code");
        JobTimeLedgerEntry.SetRange("Posting Date", DT2Date(PostingDate));
        JobTimeLedgerEntry.SetRange("Transfered into Job", false);
        JobTimeLedgerEntry.SetRange("Correction of Entry No.", 0);
        exit(JobTimeLedgerEntry.FindFirst());
    end;

    local procedure InsertJobJournalLine(var JobJournalLine: Record "Job Journal Line"; var JobPSPLine: Record KVSPSAJobPSPLine; InboundOrderHeader: Record "GSG Inbound Order Header"; JobTimeLedgerEntry: Record KVSPSAJobTimeLedgerEntry)
    var
        JobTransferLine: Codeunit KVSPSAJobTransferLine;
    begin
        JobJournalLine.Init();
        JobJournalLine."Line No." := JobJournalLine."Line No." + 10000;
        JobJournalLine."Document No." := Format(InboundOrderHeader.HSID);
        JobJournalLine."Entry Type" := JobJournalLine."Entry Type"::Usage;

        JobTransferLine.FromJobTimeLedgerEntryToJobJournalLine(JobJournalLine, JobTimeLedgerEntry, JobPSPLine);
    end;

    local procedure CalculateDimensionsForJobJournalLine(var JobJournalLine: Record "Job Journal Line")
    var
        DimensionManagement: Codeunit DimensionManagement;
        PSADimensionManagement: Codeunit KVSPSADimensionManagement;
        DefaultDimSource: List of [Dictionary of [Integer, Code[20]]];
    begin
        DimensionManagement.AddDimSource(DefaultDimSource, Database::Job, JobJournalLine."Job No.");
        DimensionManagement.AddDimSource(DefaultDimSource, DimensionManagement.TypeToTableID2(JobJournalLine.Type.AsInteger()), JobJournalLine."No.");
        DimensionManagement.AddDimSource(DefaultDimSource, Database::"Resource Group", JobJournalLine."Resource Group No.");
        DimensionManagement.AddDimSource(DefaultDimSource, Database::"KVSPSAWork Package", JobJournalLine."KVSPSAWork Package Code");
        PSADimensionManagement.HandleJobPlanDimensions(JobJournalLine.RecordId(), DefaultDimSource, JobJournalLine."Job No.",
            JobJournalLine."KVSPSAWork Package Code", JobJournalLine."KVSPSAPhase Code", JobJournalLine."KVSPSATask Code", JobJournalLine."KVSPSAStep Code", JobJournalLine."KVSPSABudget Line No.");
        JobJournalLine.CreateDim(DefaultDimSource);
    end;

    local procedure CalcWeekdaysBetween(StartingDate: Date; EndingDate: Date): Integer
    var
        FullWeeks: Integer;
        i: Integer;
        RemainingDays: Integer;
        TotalDays: Integer;
        Weekdays: Integer;
    begin
        TotalDays := EndingDate - StartingDate + 1;
        FullWeeks := TotalDays div 7;
        RemainingDays := TotalDays mod 7;
        Weekdays := FullWeeks * 5;
        for i := 0 to RemainingDays - 1 do
            if Date2DWY(StartingDate + FullWeeks * 7 + i, 1) <= 5 then
                Weekdays += 1;

        // Same minimum as the standard calculation in KVSPSATaskLinkManagement.CalcDuration
        if Weekdays = 0 then
            Weekdays := 1;
        exit(Weekdays);
    end;
    #endregion
}