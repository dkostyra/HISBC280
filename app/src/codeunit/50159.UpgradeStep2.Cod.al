codeunit 50159 HISUpgradeStep2

{
    trigger OnRun()
    var
        ConfirmMgt: Codeunit "Confirm Management";
    begin
        if ConfirmMgt.GetResponseOrDefault('Dieser Upgrade Step muss für jeden Mandanten separat ausgeführt werden. Möchten Sie starten?', true) then
            PerformUpgradeStep2();
    end;

    local procedure ActivateContinia()
    var
        // UpgradeTagDefinitions: Codeunit HISUpgradeTagDefinition;
        // UpgradeTag: Codeunit "Upgrade Tag";
        ConfirmMgt: Codeunit "Confirm Management";
        ContiniaSetup: Page "CSC Solution Mgt. (Onprem)";
    begin
        // if UpgradeTag.HasUpgradeTag(UpgradeTagDefinitions.ActivateContinia()) then
        //     exit;
        if not ConfirmMgt.GetResponseOrDefault('Möchten Sie Continia Lösungen aktivieren?', false) then
            exit;
        ContiniaSetup.RunModal();
        // UpgradeTag.SetUpgradeTag(UpgradeTagDefinitions.ActivateContinia());
    end;

    local procedure CheckNewPriceLists();
    var
        PriceListHeader: Record "Price List Header";
        PriceListLine: Record "Price List Line";
        // UpgradeTagDefinitions: Codeunit HISUpgradeTagDefinition;
        // UpgradeTag: Codeunit "Upgrade Tag";
        ConfirmMgt: Codeunit "Confirm Management";
        PriceListManagement: Codeunit "Price List Management";
        CountAllCustomers, CountAllVendors, NoOfPriceListHeaders : Integer;
    begin
        // if UpgradeTag.HasUpgradeTag(UpgradeTagDefinitions.CheckNewPriceLists()) then
        //     exit;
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

        // UpgradeTag.SetUpgradeTag(UpgradeTagDefinitions.CheckNewPriceLists());
    end;

    local procedure CreateJobQueueForTempvision()
    var
        JobQueueEntry: Record "Job Queue Entry";
        ConfirmMgt: Codeunit "Confirm Management";
    // UpgradeTagDefinitions: Codeunit HISUpgradeTagDefinition;
    // UpgradeTag: Codeunit "Upgrade Tag";
    begin
        // if UpgradeTag.HasUpgradeTag(UpgradeTagDefinitions.CreateJobQueueForTempvision()) then
        //     exit;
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
        // UpgradeTag.SetUpgradeTag(UpgradeTagDefinitions.CreateJobQueueForTempvision());
    end;

    // Unterstützes Setup

    local procedure CreateOPPSetup()
    var
        // UpgradeTagDefinitions: Codeunit HISUpgradeTagDefinition;
        // UpgradeTag: Codeunit "Upgrade Tag";
        ConfirmMgt: Codeunit "Confirm Management";
        OPPAnalysisTools: Codeunit "OPP Analysis Tools";
        OPPFATools: Codeunit "OPP FA Tools";
        oppPaymentExport: Codeunit "OPP Pmt. Export Tools";
        oppPaymentImport: Codeunit "OPP Pmt. Import Tools";
    begin
        // if UpgradeTag.HasUpgradeTag(UpgradeTagDefinitions.CreateOPPSetup()) then
        //     exit;
        if ConfirmMgt.GetResponseOrDefault('Möchten Sie OPP Zahlungsimport Einrichtungsdaten erstellen?', true) then
            oppPaymentImport.Installation_Initialize();
        if ConfirmMgt.GetResponseOrDefault('Möchten Sie OPP Zahlungsexport Einrichtungsdaten erstellen?', true) then
            oppPaymentExport.SetupPaymentExport();
        if ConfirmMgt.GetResponseOrDefault('Möchten Sie OPP Anlagen Einrichtungsdaten erstellen?', true) then
            OPPFATools.SetupFA();
        if ConfirmMgt.GetResponseOrDefault('Möchten Sie OPP Bilanz und Umsatzsteuer Einrichtungsdaten erstellen?', true) then
            OPPAnalysisTools.SetupAnalysis();
        // UpgradeTag.SetUpgradeTag(UpgradeTagDefinitions.CreateOPPSetup());
    end;

    local procedure InitHandymanSetup()
    var
        HandySetup: Record "GSG Handyman Add-in Settings";
        ConfirmMgt: Codeunit "Confirm Management";
    // UpgradeTagDefinitions: Codeunit HISUpgradeTagDefinition;
    // UpgradeTag: Codeunit "Upgrade Tag";
    begin
        // if UpgradeTag.HasUpgradeTag(UpgradeTagDefinitions.InitHandymanSetup()) then
        //     exit;
        if HandySetup.Get() then
            // UpgradeTag.SetUpgradeTag(UpgradeTagDefinitions.InitHandymanSetup());
            exit;
        if ConfirmMgt.GetResponseOrDefault('Möchten Sie Handyman Setup initialisieren?', true) then begin
            HandySetup.Init();
            HandySetup.Insert(true);
        end;
        // UpgradeTag.SetUpgradeTag(UpgradeTagDefinitions.InitHandymanSetup());
    end;

    local procedure PerformUpgradeStep2()
    begin
        // Nach migration
        // - Firmendaten Benutzuererfahrung auf Premium setzen.
        UpdateCompanyInformation();
        Commit();

        // - Funktionsverwaltung neue Preisfindung aktivieren und Daten migrieren
        SetFeatureToNewPriceLogic();
        Commit();

        // - Preise ohne Kreitor müssen auf "Alle Kreditoren" umgestellt werden
        // - Preise ohne Debitor müssen auf "Alle Debitoren" umgestellt werden
        // - Die Preislisteköpfe müssen über Funktion geprüft werden.
        CheckNewPriceLists();
        Commit();


        // Anzahlungszeilen Typ Verkauf in Zahlungsplan kopieren
        MovePrepaymentLines();
        Commit();


        // - OPPlus aktivieren
        // Continia Lösungsverwaltung Lösung OPPlus aktivieren
        // Mandant Art Produktiv checken
        ActivateContinia();
        Commit();

        // - OPPLus Lizenzinformationen Aktionen Module einrichten
        // Zlg. Import Einrichtungsdaten erstellen überall wo es geht
        CreateOPPSetup();
        Commit();
        // - Benutzerkarte Kontakt-Email (macht Thomas)

        // - 2 E-Mail Konten einrichten
        // SMTP-Konten Anonym
        // - Kontoname Benutzer
        // Absendder Akt. benutzer
        //ServerURL  owa.ad-hac.eu
        // Port 25
        // Auth Anonymous
        // kein SSL
        // Standard ist Benutzer Konto, nicht anonym
        //noreply@hoermann-grupe.com für Anonym

        //CreateSMTPMailConfig();

        // Init Handyman Setup

        InitHandymanSetup();
        Commit();
        // - Aufgabenwarteschlangenposten fürTempVision
        CreateJobQueueForTempvision();
        Commit();
        // - Aufgabenwarteschlangenposten für aWF
        // Workflow Einirchtung Funktion Aufgabenwarteschlangenposten initialisieren
        UpdateaWFJobQueue();
        Commit();

        // - Zuschlagsberechnung
        UpdateAdditions();
        Commit();
        // ENDE

        if GuiAllowed then
            Message('Skript beendet');
    end;

    // Kann nicht automatisiert erfolgen
    local procedure SetFeatureToNewPriceLogic();
    var
        FeatureDataUpdateStatus: Record "Feature Data Update Status";
        // UpgradeTagDefinitions: Codeunit HISUpgradeTagDefinition;
        // UpgradeTag: Codeunit "Upgrade Tag";
        ConfirmMgt: Codeunit "Confirm Management";
        FeatureMgt: Codeunit "Feature Management Facade";
    begin
        // if UpgradeTag.HasUpgradeTag(UpgradeTagDefinitions.SetFeatureToNewPriceLogic()) then
        //     exit;
        if not ConfirmMgt.GetResponseOrDefault('Neues Feature Preisfindung aktivieren?', true) then
            exit;
        if FeatureDataUpdateStatus.Get('SalesPrices', CompanyName) then
            if FeatureDataUpdateStatus."Feature Status" in
              [FeatureDataUpdateStatus."Feature Status"::Incomplete,
               FeatureDataUpdateStatus."Feature Status"::Pending] then
                FeatureMgt.Update(FeatureDataUpdateStatus);
        // UpgradeTag.SetUpgradeTag(UpgradeTagDefinitions.SetFeatureToNewPriceLogic());
    end;

    local procedure UpdateAdditions()

    var
        // UpgradeTagDefinitions: Codeunit HISUpgradeTagDefinition;
        // UpgradeTag: Codeunit "Upgrade Tag";
        ConfirmMgt: Codeunit "Confirm Management";
    begin
        // if UpgradeTag.HasUpgradeTag(UpgradeTagDefinitions.UpdateAdditions()) then
        // exit;

        if not ConfirmMgt.GetResponseOrDefault('Möchten Sie die Zuschläge aus den Einstandspreisen herausrechnen und die Zuschläge aktualisieren?') then begin
            if not ConfirmMgt.GetResponseOrDefault('Möchten Sie nur die Zuschläge aktualisieren?', true) then
                exit
            else
                Report.RunModal(Report::HISUpdateAddition, true, false);
        end else
            if not Codeunit.Run(Codeunit::"Addition Correction") then
                Message(GetLastErrorText);
        // UpgradeTag.SetUpgradeTag(UpgradeTagDefinitions.UpdateAdditions());
    end;

    // Manuell starten
    local procedure UpdateaWFJobQueue()
    var
        aWFSetup: Record "aWF - Workflow Setup";
        // UpgradeTagDefinitions: Codeunit HISUpgradeTagDefinition;
        // UpgradeTag: Codeunit "Upgrade Tag";
        ConfirmMgt: Codeunit "Confirm Management";
    begin
        // if UpgradeTag.HasUpgradeTag(UpgradeTagDefinitions.UpdateaWFJobQueue()) then
        //     exit;
        if not ConfirmMgt.GetResponseOrDefault('Möchten Sie die aWF Workflow Aufgabenwarteschlangenposten erzeugen?', false) then
            exit;
        aWFSetup.CreateCueSetup();
        // UpgradeTag.SetUpgradeTag(UpgradeTagDefinitions.UpdateaWFJobQueue());
    end;

    local procedure UpdateCompanyInformation()
    var
        CompInf: Record "Company Information";
        ApplicationAreaMgmtFacade: Codeunit "Application Area Mgmt. Facade";
        // UpgradeTagDefinitions: Codeunit HISUpgradeTagDefinition;
        // UpgradeTag: Codeunit "Upgrade Tag";
        ConfirmMgt: Codeunit "Confirm Management";
        Experience: Text;
    begin
        // if UpgradeTag.HasUpgradeTag(UpgradeTagDefinitions.UpdateCompanyInformation()) then
        //     exit;
        if not ConfirmMgt.GetResponseOrDefault('Möchten Sie in den Firmendaten die Benutzererfahrung ändern?', false) then
            exit;
        if CompInf.Get() then begin
            ApplicationAreaMgmtFacade.GetExperienceTierCurrentCompany(Experience);
            ApplicationAreaMgmtFacade.LookupExperienceTier(Experience);
        end;
        // UpgradeTag.SetUpgradeTag(UpgradeTagDefinitions.UpdateCompanyInformation());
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
                //PayLine."Currency Code" := AdvLine.
                PayLine.Description := AdvLine.Description;
                Payline."Dimension Set ID" := AdvLine."Dimension Set ID";
                //PayLine."Doc. Line No. (Re-Calc.)" := AdvLine.
                //PayLine."Doc. No. (Re-Calc.)"
                //PayLine."Doc. Type (Re-Calc.)"
                PayLine."Invoice Date (Planned)" := AdvLine."Date of Invoice";
                PayLine."Invoice Line No." := AdvLine."Source Line No.";
                PayLine."Invoice No." := AdvLine."Advance Invoice No.";
                PayLine."Invoice Type" := PayLine."Invoice Type"::"G/L Account";
#pragma warning disable AL0432 // TODO HIS - das eigene Feld ist pending? 
                PayLine."HISG/L Account No." := AdvLine."HISG/L Account No.";
#pragma warning restore
                PayLine."Is Milestone" := AdvLine."KVSPSAADVMilestone passed";
                PayLine."Job No." := AdvLine."Job No.";
                PayLine."Job Responsible" := AdvLine."Person Responsible";
                PayLine."Milestone Passed" := AdvLine."KVSPSAADVMilestone passed";
                PayLine."Net Amount" := AdvLine."Adv.Amount";
                PayLine."Net Amount (LCY)" := AdvLine."Adv.Amount (LCY)";
                //PayLine."No. of Invoice" := AdvLine.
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
                if WorkPackage.Get(AdvLine."KVSPSAADVWork Package Code") then
                    PayLine."Source WP Description" := WorkPackage.Description;
                PayLine."Step Code" := AdvLine."KVSPSAADVStep Code";
                PayLine."Task Code" := AdvLine."KVSPSAADVTask Code";
                //PayLine."Transfer in Invoice Suggestion" := 
                PayLine."Work Package Code" := AdvLine."KVSPSAADVWork Package Code";
                if WorkPackage.Get(AdvLine."KVSPSAADVWork Package Code") then
                    PayLine."WP Description" := WorkPackage.Description;
                PayLine."HISCustomer Reference No." := AdvLine."HISCustomer Reference No.";
                PayLine."HISDescription 2" := AdvLine."Description 2";

#pragma warning disable AL0432
                PayLine."HISG/L Account No." := AdvLine."HISG/L Account No.";
#pragma warning restore

                PayLine."HISGuarantee Statement No." := AdvLine."HISGuarantee Statement No.";
                PayLine."HISMilestone Date" := AdvLine."HISMilestone Date";
                PayLine."HISMilestone UserID" := AdvLine."HISMilestone UserID";
                PayLine."HISPurch. Inv. Posting Date" := AdvLine."HISPurch. Inv. Posting Date";
                PayLine.insert(true);

            until AdvLine.next() = 0;
            if ConfirmMgt.GetResponseOrDefault(StrSubstNo(ConfirmDeleteLabel, AdvLine.Count()), false) then
                AdvLine.DeleteAll();
        end;
    end;
}
