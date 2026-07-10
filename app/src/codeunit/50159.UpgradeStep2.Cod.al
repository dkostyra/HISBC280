codeunit 50159 HISUpgradeStep2

{
    /*
    trigger OnRun()

    begin

        PerformUpgradeStep2(true);
        Page.RunModal(Page::HISMigrationTagList);
    end;

    internal procedure PerformUpgradeStep2(Initialize: Boolean)
    var
        MigTag: Record HISMigrationTags;
    begin

        if Initialize then begin
            MigTag.InsertTag('Firmendaten Benutzuererfahrung auf Premium setzen', 'UpdateCompanyInformation', false);
            MigTag.InsertTag('Rollen- und Profile Rollencenter zuweisen', 'UpdateRoleCenters', true);
            MigTag.InsertTag('Benutzerrechte Access Control Updaten', 'UpdateAccessControl', true);
            MigTag.InsertTag('Funktionsverwaltung neue Preisfindung aktivieren und Daten migrieren', 'SetFeatureToNewPriceLogic', false);
            MigTag.InsertTag('Neue Preislisten prüfen', 'CheckNewPriceLists', false);
            MigTag.InsertTag('Anzahlungszeilen Typ Verkauf in Zahlungsplan kopieren', 'MovePrepaymentLines', false);
            MigTag.InsertTag('OPPlus aktivieren', 'ActivateContinia', false);
            MigTag.InsertTag('OPPLus Lizenzinformationen Aktionen Module einrichten', 'CreateOPPSetup', false);
            MigTag.InsertTag('Handyman Setup initialisieren', 'InitHandymanSetup', false);
            //MigTag.InsertTag('Aufgabenwarteschlangenposten für aWF', 'UpdateaWFJobQueue', false);
            MigTag.InsertTag('Zuschläge aus EP herausrechnen und aktualisieren', 'UpdateAdditions', false);
            if not MigTag.IsEmpty then
                repeat
                    TestMigTag(MigTag);
                until MigTag.Next() = 0;
        end else begin
            MigTag.SetRange(Execute, true);
            MigTag.SetRange(Processed, true);
            if not MigTag.IsEmpty then begin
                if Confirm('There are selected Tags, which are already processed. Do you want to process them again?', false) then begin
                    MigTag.Reset();
                    MigTag.SetRange(Execute, true);

                end else begin
                    MigTag.SetRange(Execute, true);
                    MigTag.SetRange(Processed, false);
                end;
            end else begin
                MigTag.SetRange(Execute, true);
                MigTag.SetRange(Processed, false);
            end;

            if MigTag.FindSet(true) then
                repeat
                    ExecuteMigTag(MigTag);
                until MigTag.Next() = 0;
        end;

        if GuiAllowed then
            Message('Skript beendet');
    end;

    local procedure ActivateContinia()
    var
        ConfirmMgt: Codeunit "Confirm Management";
        ContiniaSetup: Page "CSC Solution Mgt. (Onprem)";
    begin
        if not ConfirmMgt.GetResponseOrDefault('Möchten Sie Continia Lösungen aktivieren?', false) then
            exit;
        ContiniaSetup.RunModal();
    end;

    local procedure CheckNewPriceLists();
    var
        PriceListHeader: Record "Price List Header";
        PriceListLine: Record "Price List Line";
        ConfirmMgt: Codeunit "Confirm Management";
        PriceListManagement: Codeunit "Price List Management";
        CountAllCustomers, CountAllVendors, NoOfPriceListHeaders : Integer;
    begin
        if not ConfirmMgt.GetResponseOrDefault('Preise bereinigen und prüfen?', true) then
            exit;
        PriceListLine.SetRange("Source Type", PriceListLine."Source Type"::Vendor);
        PriceListLine.SetRange("Source No.", '');
        if not PriceListLine.IsEmpty then begin
            CountAllVendors := PriceListLine.Count();
            PriceListLine.ModifyAll("Source Type", PriceListLine."Source Type"::"All Vendors");
        end;
        Message('%1 Preislistenzeilen ohne Kreditor auf "Alle Kreditoren" umgestellt', CountAllVendors);

        PriceListLine.Reset();
        PriceListLine.SetRange("Source Type", PriceListLine."Source Type"::Customer);
        PriceListLine.SetRange("Source No.", '');
        if not PriceListLine.IsEmpty then begin
            CountAllCustomers := PriceListLine.Count();
            PriceListLine.ModifyAll("Source Type", PriceListLine."Source Type"::"All Customers");
        end;
        Message('%1 Preislistenzeilen ohne Debitor auf "Alle Debitoren" umgestellt', CountAllCustomers);

        if PriceListHeader.FindSet() then begin
            NoOfPriceListHeaders := PriceListHeader.Count();
            repeat
                PriceListManagement.ActivateDraftLines(PriceListHeader);
            until PriceListHeader.Next() = 0;
        end;
        Message('Es wurden für %1 Preislistenköpfe die Preiszeilen aktiviert', NoOfPriceListHeaders);
    end;

    local procedure CreateJobQueueForTempvision()
    var
        JobQueueEntry: Record "Job Queue Entry";
        ConfirmMgt: Codeunit "Confirm Management";
    begin
        if CompanyName in ['Hörmann Automationsservice',
                           'Hörmann Energy Solutions',
                           'Hörmann Kommunikation Netze',
                           'Hörmann Logistik',
                           'Hörmann Logistik Systeme AT',
                           'Hörmann Warnsysteme'] then
            if ConfirmMgt.GetResponseOrDefault('Möchten Sie die TempVision Job Queues einrichten?', true) then begin

                JobQueueEntry.ScheduleJobQueueEntryForLater(70000, CurrentDateTime, 'TEMPVISION', 'IMPORT');
                JobQueueEntry.ScheduleJobQueueEntryForLater(70000, CurrentDateTime, 'TEMPVISION', 'EXPORT');
                JobQueueEntry.ScheduleJobQueueEntryForLater(70001, CurrentDateTime, 'TEMPVISION', '');
                JobQueueEntry.ScheduleJobQueueEntryForLater(70004, CurrentDateTime, 'TEMPVISION', '');
                JobQueueEntry.ScheduleJobQueueEntryForLater(60000, CurrentDateTime, 'TEMPVISION', '');
            end;
    end;

    local procedure CreateOPPSetup()
    var
        ConfirmMgt: Codeunit "Confirm Management";
        OPPAnalysisTools: Codeunit "OPP Analysis Tools";
        OPPFATools: Codeunit "OPP FA Tools";
        oppPaymentExport: Codeunit "OPP Pmt. Export Tools";
        oppPaymentImport: Codeunit "OPP Pmt. Import Tools";
    begin
        if ConfirmMgt.GetResponseOrDefault('Möchten Sie OPP Zahlungsimport Einrichtungsdaten erstellen?', true) then
            oppPaymentImport.Installation_Initialize();
        if ConfirmMgt.GetResponseOrDefault('Möchten Sie OPP Zahlungsexport Einrichtungsdaten erstellen?', true) then
            oppPaymentExport.SetupPaymentExport();
        if ConfirmMgt.GetResponseOrDefault('Möchten Sie OPP Anlagen Einrichtungsdaten erstellen?', true) then
            OPPFATools.SetupFA();
        if ConfirmMgt.GetResponseOrDefault('Möchten Sie OPP Bilanz und Umsatzsteuer Einrichtungsdaten erstellen?', true) then
            OPPAnalysisTools.SetupAnalysis();
    end;

    local procedure ExecuteMigTag(var MigTag: Record HISMigrationTags)
    begin
        case MigTag.FunctionCall of
            // - Firmendaten Benutzuererfahrung auf Premium setzen

            'UpdateCompanyInformation':
                begin
                    UpdateCompanyInformation();
                    MigTag.UpdateTag('Done');
                    Commit();
                end;
            // Rollencenter zuweisen in Profilen
            'UpdateRoleCenters':
                begin
                    UpdateRoleCenters();
                    MigTag.UpdateTag('Done');
                    Commit();
                end;

            // Benutzerrechte Access Control Updaten
            'UpdateAccessControl':
                begin
                    UpdateAccessControl();
                    MigTag.UpdateTag('Done');
                    Commit();
                end;
            // - Funktionsverwaltung neue Preisfindung aktivieren und Daten migrieren
            'SetFeatureToNewPriceLogic':
                begin
                    SetFeatureToNewPriceLogic();
                    MigTag.UpdateTag('Done');
                    Commit();
                end;
            // - Neue Preislisten prüfen
            'CheckNewPriceLists':
                begin
                    CheckNewPriceLists();
                    MigTag.UpdateTag('Done');
                    Commit();
                end;
            // Anzahlungszeilen Typ Verkauf in Zahlungsplan kopieren
            'MovePrepaymentLines':
                begin
                    MovePrepaymentLines();
                    MigTag.UpdateTag('Done');
                    Commit();
                end;
            // - OPPlus aktivieren
            'ActivateContinia':
                begin
                    ActivateContinia();
                    MigTag.UpdateTag('Done');
                    Commit();
                end;
            // - OPPLus Lizenzinformationen Aktionen Module einrichten
            'CreateOPPSetup':
                begin
                    CreateOPPSetup();
                    MigTag.UpdateTag('Done');
                    Commit();
                end;
            // Handyman Setup initialisieren
            'InitHandymanSetup':
                begin
                    InitHandymanSetup();
                    MigTag.UpdateTag('Done');
                    Commit();
                end;
            // - Aufgabenwarteschlangenposten für TempVision
            'CreateJobQueueForTempvision':
                begin
                    CreateJobQueueForTempvision();
                    MigTag.UpdateTag('Done');
                    Commit();
                end;
            // - Aufgabenwarteschlangenposten für aWF
            'UpdateaWFJobQueue':
                begin
                    UpdateaWFJobQueue();
                    MigTag.UpdateTag('Done');
                    Commit();
                end;
            // - Zuschläge aus EP herausrechnen und aktualisieren
            'UpdateAdditions':
                begin
                    UpdateAdditions();
                    MigTag.UpdateTag('Done');
                    Commit();
                end;
        end; //case
    end;

    local procedure InitHandymanSetup()
    var
        HandySetup: Record "GSG Handyman Add-in Settings";
        ConfirmMgt: Codeunit "Confirm Management";
    begin
        if HandySetup.Get() then
            exit;
        if ConfirmMgt.GetResponseOrDefault('Möchten Sie Handyman Setup initialisieren?', true) then begin
            HandySetup.Init();
            HandySetup.Insert(true);
        end;
    end;

    local procedure MovePrepaymentLines()
    var
        AdvLine: Record "KVSADVAdvance Planning Entry";
        PayLine: Record KVSPSAJobPaymentPlanningEntry;
        WorkPackage: Record "KVSPSAWork Package";
        ConfirmMgt: Codeunit "Confirm Management";
        NextEntryNo: Integer;
        ConfirmDeleteLabel: Label 'Möchten Sie %1 Anzahlungszeilen Typ Verkauf im Anzahlungsplan löschen?', Locked = true;
        ConfirmProcessLabel: Label 'Möchten Sie %1 Anzahlungszeilen Typ Verkauf in den Zahlplan übernehmen?', Locked = true;
    begin
        AdvLine.SetRange("Planing Type", 3);
        AdvLine.SetRange("Source Account Type", AdvLine."Source Account Type"::Customer);
        if AdvLine.FindSet(true) then begin
            if not ConfirmMgt.GetResponseOrDefault(StrSubstNo(ConfirmProcessLabel, AdvLine.Count()), false) then
                exit;
            if PayLine.FindLast() then
                NextEntryNo := PayLine."Entry No.";

            repeat
                NextEntryNo += 1;
                PayLine.Init();
                PayLine."Entry No." := NextEntryNo;
                PayLine.SetSkipMessage(true);
                PayLine."Bill-to Customer No." := AdvLine."Source Account No.";
                PayLine.Description := AdvLine.Description;
                PayLine."Dimension Set ID" := AdvLine."Dimension Set ID";
                //PayLine."Doc. Line No. (Re-Calc.)" := AdvLine.
                //PayLine."Doc. No. (Re-Calc.)"
                //PayLine."Doc. Type (Re-Calc.)"
                PayLine."Invoice Date (Planned)" := AdvLine."Date of Invoice";
                PayLine."Invoice Line No." := AdvLine."Source Line No.";
                PayLine."Invoice No." := AdvLine."Advance Invoice No.";
                PayLine."Invoice Type" := PayLine."Invoice Type"::"G/L Account";
#pragma warning disable AL0432
                PayLine."No. of Invoice" := AdvLine."HISG/L Account No.";
#pragma warning restore AL0432
                PayLine."Is Milestone" := AdvLine."KVSPSAADVMilestone passed";
                PayLine."Job No." := AdvLine."Job No.";
                PayLine."Job Responsible" := AdvLine."Person Responsible";
                PayLine."Milestone Passed" := AdvLine."KVSPSAADVMilestone passed";
                PayLine."Net Amount" := AdvLine."Adv.Amount";
                PayLine."Net Amount (LCY)" := AdvLine."Adv.Amount (LCY)";
                PayLine."Payment Terms Code" := AdvLine."Payment Terms Code";
                PayLine."Phase Code" := AdvLine."KVSPSAADVPhase Code";
                PayLine."Planning Type" := PayLine."Planning Type"::Invoice;
                PayLine."PSPJob Budget Name" := AdvLine.KVSPSAADVPSPJobBudgetName;
                PayLine."PSPLine No." := AdvLine."KVSPSAADVPSPLineNo.";
                PayLine."PSPVersion No." := AdvLine."KVSPSAADVPSPVersionNo.";
                PayLine."Rate %" := AdvLine."Percent of Amount";
                //PayLine."Refer to Sales" := AdvLine.
                //PayLine."Refer to Sales (Re-Calc.)"
                PayLine."Sell-to Customer No." := AdvLine."Source Account No.";
                PayLine."Shortcut Dimension 1 Code" := AdvLine."Shortcut Dimension 1 Code";
                PayLine."Shortcut Dimension 2 Code" := AdvLine."Shortcut Dimension 2 Code";
                PayLine."Source Invoicing Type" := PayLine."Source Invoicing Type"::Milestone;
                PayLine."Source Phase Code" := AdvLine."KVSPSAADVPhase Code";
                PayLine."Source Step Code" := AdvLine."KVSPSAADVStep Code";
                PayLine."Source Subtype" := PayLine."Source Subtype"::"PSP-Line";
                PayLine."Source Task Code" := AdvLine."KVSPSAADVTask Code";
                PayLine."Source Work Package Code" := AdvLine."KVSPSAADVWork Package Code";
                if WorkPackage.Get(AdvLine."KVSPSAADVWork Package Code") then begin
                    PayLine."WP Description" := WorkPackage.Description;
                    PayLine."Source WP Description" := WorkPackage.Description;
                end;
                PayLine."Step Code" := AdvLine."KVSPSAADVStep Code";
                PayLine."Task Code" := AdvLine."KVSPSAADVTask Code";
                PayLine."Work Package Code" := AdvLine."KVSPSAADVWork Package Code";
                PayLine."HISCustomer Reference No." := AdvLine."HISCustomer Reference No.";
                PayLine."HISDescription 2" := AdvLine."Description 2";
                PayLine."HISGuarantee Statement No." := AdvLine."HISGuarantee Statement No.";
                PayLine."HISMilestone Date" := AdvLine."HISMilestone Date";
                PayLine."HISMilestone UserID" := AdvLine."HISMilestone UserID";
                PayLine."HISPurch. Inv. Posting Date" := AdvLine."HISPurch. Inv. Posting Date";
                PayLine.Insert(true);
            until AdvLine.Next() = 0;
            if ConfirmMgt.GetResponseOrDefault(StrSubstNo(ConfirmDeleteLabel, AdvLine.Count()), false) then
                AdvLine.DeleteAll();
        end;
    end;

    local procedure SetFeatureToNewPriceLogic();
    var
        FeatureDataUpdateStatus: Record "Feature Data Update Status";
        ConfirmMgt: Codeunit "Confirm Management";
        FeatureMgt: Codeunit "Feature Management Facade";
    begin
        if not ConfirmMgt.GetResponseOrDefault('Neues Feature Preisfindung aktivieren?', true) then
            exit;
        if FeatureDataUpdateStatus.Get('SalesPrices', CompanyName) then
            if FeatureDataUpdateStatus."Feature Status" in
              [FeatureDataUpdateStatus."Feature Status"::Incomplete,
               FeatureDataUpdateStatus."Feature Status"::Pending] then
                FeatureMgt.Update(FeatureDataUpdateStatus);
    end;

    local procedure TestActivateContinia(): Boolean
    var
        ContiniaSetup: Record "CTS-CBF Company Setup";
    begin
        exit(ContiniaSetup.IsEmpty);
    end;

    local procedure TestCheckNewPriceLists(): Boolean;
    var
        PriceListLine: Record "Price List Line";
        IsPending: Boolean;
    begin
        PriceListLine.SetRange("Source Type", PriceListLine."Source Type"::Vendor);
        PriceListLine.SetRange("Source No.", '');
        if not PriceListLine.IsEmpty then
            IsPending := true;

        PriceListLine.Reset();
        PriceListLine.SetRange("Source Type", PriceListLine."Source Type"::Customer);
        PriceListLine.SetRange("Source No.", '');
        if not PriceListLine.IsEmpty then
            IsPending := true;
        exit(IsPending);
    end;

    local procedure TestCreateJobQueueForTempvision(): Boolean;
    var
        JobQueueEntry: Record "Job Queue Entry";
        ConfirmMgt: Codeunit "Confirm Management";
    begin
        if CompanyName in ['Hörmann Automationsservice',
                           'Hörmann Energy Solutions',
                           'Hörmann Kommunikation Netze',
                           'Hörmann Logistik',
                           'Hörmann Logistik Systeme AT',
                           'Hörmann Warnsysteme'] then begin

            if ConfirmMgt.GetResponseOrDefault('Möchten Sie die TempVision Job Queues einrichten?', true) then begin
                JobQueueEntry.SetFilter("Object ID to Run", '70000|70001|70004|60000');
                JobQueueEntry.SetRange("Job Queue Category Code", 'TEMPVISION');
                exit(JobQueueEntry.IsEmpty);
            end;
        end else
            exit(false);
    end;

    local procedure TestCreateOppSetup(): Boolean
    var
        PmtImpSetup: Record "OPP Pmt. Import Setup";
    begin
        exit(PmtImpSetup.IsEmpty);
    end;

    local procedure TestInitHandymanSetup(): Boolean
    var
        HandySetup: Record "GSG Handyman Add-in Settings";
    begin
        exit(HandySetup.IsEmpty);
    end;

    local procedure TestMigTag(var MigTag: Record HISMigrationTags)
    begin
        case MigTag.FunctionCall of
            // - Firmendaten Benutzuererfahrung auf Premium setzen

            'UpdateCompanyInformation':
                begin
                    MigTag."Output Message" := CopyStr(TestUpdateCompanyInformation(), 1, MaxStrLen(MigTag."Output Message"));
                    MigTag.Modify();
                end;

            // Benutzerrechte Access Control Updaten
            'UpdateAccessControl':
                begin
                    MigTag.Pending := TestUpdateAccessControl();
                    MigTag.Modify();
                end;
            // - Funktionsverwaltung neue Preisfindung aktivieren und Daten migrieren
            'SetFeatureToNewPriceLogic':
                begin
                    MigTag.Pending := TestSetFeatureToNewPriceLogic();
                    MigTag.Modify();
                end;
            // - Neue Preislisten prüfen
            'CheckNewPriceLists':
                begin
                    MigTag.Pending := TestCheckNewPriceLists();
                    MigTag.Modify();
                end;
            // Anzahlungszeilen Typ Verkauf in Zahlungsplan kopieren
            'MovePrepaymentLines':
                begin
                    MigTag.Pending := TestMovePrepaymentLines();
                    MigTag.Modify();
                end;
            // - OPPlus aktivieren
            'ActivateContinia':
                begin
                    MigTag.Pending := TestActivateContinia();
                    MigTag.Modify();
                end;
            // - OPPLus Lizenzinformationen Aktionen Module einrichten
            'CreateOPPSetup':
                begin
                    MigTag.Pending := TestCreateOppSetup();
                    MigTag.Modify();
                end;
            // Handyman Setup initialisieren
            'InitHandymanSetup':
                begin
                    MigTag.Pending := TestInitHandymanSetup();
                    MigTag.Modify();
                end;
            // - Aufgabenwarteschlangenposten für TempVision
            'CreateJobQueueForTempvision':
                begin
                    MigTag.Pending := TestCreateJobQueueForTempvision();
                    MigTag.Modify();
                end;
            // - Aufgabenwarteschlangenposten für aWF
            'UpdateaWFJobQueue':
                begin
                    MigTag.Pending := TestUpdateaWFJobQueue();
                    MigTag.Modify();
                end;
            // - Zuschläge aus EP herausrechnen und aktualisieren
            'UpdateAdditions':
                begin
                    MigTag.Pending := TestUpdateAdditions();
                    MigTag.Modify();
                end;
        end; //case
    end;

    local procedure TestMovePrepaymentLines(): Boolean
    var
        AdvLine: Record "KVSADVAdvance Planning Entry";

    begin
        AdvLine.SetRange("Planing Type", 3);
        AdvLine.SetRange("Source Account Type", AdvLine."Source Account Type"::Customer);
        exit(not AdvLine.IsEmpty);
    end;

    local procedure TestSetFeatureToNewPriceLogic(): Boolean;
    var
        FeatureDataUpdateStatus: Record "Feature Data Update Status";
    begin
        if FeatureDataUpdateStatus.Get('SalesPrices', CompanyName) then
            if FeatureDataUpdateStatus."Feature Status" in
              [FeatureDataUpdateStatus."Feature Status"::Incomplete,
               FeatureDataUpdateStatus."Feature Status"::Pending] then
                exit(true);
    end;

    local procedure TestUpdateAccessControl(): Boolean
    var
        MyAccessControl: Record "Access Control";
    begin
        MyAccessControl.SetRange(Scope, MyAccessControl.Scope::System);
        MyAccessControl.SetRange("Role Name", '');
        exit(not MyAccessControl.IsEmpty());
    end;

    local procedure TestUpdateAdditions(): Boolean

    var
        AdditionSetup: Record HISAdditionSetup;
    begin
        if AdditionSetup.Get() then
            if AdditionSetup.OverheadLevel1NotInUnitCost then
                exit(false);
        exit(true);
    end;

    local procedure TestUpdateaWFJobQueue(): Boolean
    var
        aWFSetup: Record "aWF - Workflow Setup";
        ConfirmMgt: Codeunit "Confirm Management";
    begin
        if not ConfirmMgt.GetResponseOrDefault('Möchten Sie die aWF Workflow Aufgabenwarteschlangenposten erzeugen?', false) then
            exit;
        aWFSetup.CreateCueSetup();
    end;

    local procedure TestUpdateCompanyInformation(): Text
    var
        ApplicationAreaMgmtFacade: Codeunit "Application Area Mgmt. Facade";
        Experience: Text;
    begin
        ApplicationAreaMgmtFacade.GetExperienceTierCurrentCompany(Experience);
        exit(Experience);
    end;

    local procedure UpdateAccessControl()
    var
        AccessControl: Record "Access Control";
        ConfirmMgt: Codeunit "Confirm Management";
    begin
        if not ConfirmMgt.GetResponseOrDefault('Möchten Sie importierte Access Control Datensätze korrigieren?', false) then
            exit;

        if AccessControl.FindSet() then
            repeat
                ValidateRoleid(AccessControl);
            until AccessControl.Next() = 0;
    end;

    local procedure UpdateAdditions()

    var
        ConfirmMgt: Codeunit "Confirm Management";
    begin
        if not ConfirmMgt.GetResponseOrDefault('Möchten Sie die Zuschläge aus den Einstandspreisen herausrechnen und die Zuschläge aktualisieren?') then begin
            if not ConfirmMgt.GetResponseOrDefault('Möchten Sie nur die Zuschläge aktualisieren?', true) then
                exit
            else
                Report.RunModal(Report::HISUpdateAddition, true, false);
        end else
            if not Codeunit.Run(Codeunit::HISAdditionCorrection) then
                Message(GetLastErrorText);
    end;

    local procedure UpdateaWFJobQueue()
    var
        aWFSetup: Record "aWF - Workflow Setup";
        ConfirmMgt: Codeunit "Confirm Management";
    begin
        if not ConfirmMgt.GetResponseOrDefault('Möchten Sie die aWF Workflow Aufgabenwarteschlangenposten erzeugen?', false) then
            exit;
        aWFSetup.CreateCueSetup();
    end;

    local procedure UpdateCompanyInformation()
    var
        ConfirmMgt: Codeunit "Confirm Management";
    //ApplicationAreaMgmtFacade: Codeunit "Application Area Mgmt. Facade";
    //Experience: Text;
    begin
        if not ConfirmMgt.GetResponseOrDefault('Möchten Sie in den Firmendaten die Benutzererfahrung ändern?', false) then
            exit;
        Page.RunModal(Page::"Company Information");
        //ApplicationAreaMgmtFacade.GetExperienceTierCurrentCompany(Experience);
        //ApplicationAreaMgmtFacade.LookupExperienceTier(Experience);
    end;

    local procedure UpdateRoleCenters()
    var
        AllProfile: Record "All Profile";
        ConfirmMgt: Codeunit "Confirm Management";
    begin
        if not ConfirmMgt.GetResponseOrDefault('Möchten Sie die Rollencenter in den Profilen zuweisen?', false) then
            exit;
        if AllProfile.FindSet(true) then
            repeat

                case AllProfile."Profile ID" of
                    'WKFL - ADMINISTRATOR':
                        WriteProfileRoleCenter(AllProfile, 5127901);
                    'WKFL - ADMINISTRATOR WEB':
                        WriteProfileRoleCenter(AllProfile, 5127901);
                    'WKFL - BUCHHALTER/IN':
                        WriteProfileRoleCenter(AllProfile, 5514564);
                    'WKFL - BUCHHALTUNGS-MANAGER':
                        WriteProfileRoleCenter(AllProfile, 5514564);
                    'CONTROLLER/IN':
                        WriteProfileRoleCenter(AllProfile, 5000300);
                    'DC':
                        WriteProfileRoleCenter(AllProfile, 6085574);
                    'WKFL - EINKÄUFER':
                        WriteProfileRoleCenter(AllProfile, 9007);
                    'WKFL - BUCHHALTUNG':
                        WriteProfileRoleCenter(AllProfile, 5514564);
                    'PSA HIN PL':
                        WriteProfileRoleCenter(AllProfile, 5025981);
                    'PSA HKN PERSONAL':
                        WriteProfileRoleCenter(AllProfile, 5056738);
                    'PSA HKN PL':
                        WriteProfileRoleCenter(AllProfile, 5025981);
                    'HL PL':
                        WriteProfileRoleCenter(AllProfile, 5025981);
                    'PSA HRR PL':
                        WriteProfileRoleCenter(AllProfile, 5025981);
                    'PSA HRR ZEIT':
                        WriteProfileRoleCenter(AllProfile, 5025890);
                    'PSA PL':
                        WriteProfileRoleCenter(AllProfile, 5025981);
                    'PSA ZEITERF':
                        WriteProfileRoleCenter(AllProfile, 5025890);
                end;
            until AllProfile.Next() = 0;
    end;

    local procedure ValidateRoleid(AccessControl: Record "Access Control")
    var
        MyAccessControl: Record "Access Control";
        PermissionSetLookupRecord: Record "Aggregate Permission Set";
    begin
        PermissionSetLookupRecord.SetRange("Role ID", AccessControl."Role ID");
        if not PermissionSetLookupRecord.FindFirst() then
            exit;

        if PermissionSetLookupRecord.Count > 1 then
            exit;

        if not MyAccessControl.Get(AccessControl."User Security ID", AccessControl."Role ID", AccessControl."Company Name", PermissionSetLookupRecord.Scope, PermissionSetLookupRecord."App ID") then
            AccessControl.Rename(AccessControl."User Security ID", AccessControl."Role ID", AccessControl."Company Name", PermissionSetLookupRecord.Scope, PermissionSetLookupRecord."App ID");
    end;

    local procedure WriteProfileRoleCenter(var AllProfile: Record "All Profile"; RoleCenterID: Integer)
    begin
        AllProfile."Role Center ID" := RoleCenterID;
        AllProfile.Modify();
    end;
    */
}
