codeunit 50030 "Upgrade Step1"
// Vor Migration im Altsystem
// - ggf. Artikelpreise löschen ohne Artikelnummer mit Typ Artikel


{
    Subtype = Upgrade;
    trigger OnUpgradePerDatabase()
    var
        MyModuleInfo: ModuleInfo;
    begin
        NavApp.GetCurrentModuleInfo(MyModuleInfo);

        if MyModuleInfo.DataVersion <= Version.Create(23, 4, 287, 0) then;
        //InstallUpgradeMgt.PerDBSetReportExtLayoutAsStandardLayout();
    end;

    trigger OnUpgradePerCompany()
    begin
        // Nach migration 

        // - Einkauf Einrichtung Preisfundung auf Erweitert 
        UpdatePurchSetup();

        // - Verkauf Einrichtung Preisfundung auf Erweitert
        UpdateSalesSetup();

        // - Artikelpreise löschen ohne Artikelnummer mit Typ Artikel
        DeleteEmptyItemPurchasePrices();

        // - Funktionsverwaltung neue Preisfindung aktivieren und Daten migrieren
        //SetFeatureToNewPriceLogic();

        // - Preise ohne Kreitor müssen auf "Alle Kreditoren" umgestellt werden
        // - Preise ohne Debitor müssen auf "Alle Debitoren" umgestellt werden
        // - Die Preislisteköpfe müssen über Funktion geprüft werden.
        //CheckNewPriceLists();

        // - Zuschlagsberechnung
        //UpdateAdditions();

        // - Firmendaten Benutzuererfahrung auf Premium setzen.
        //UpdateCompanyInformation();

        // - Mandantensprzifische Tempvision Integration anschalten in Projekt Einrichtung
        // besser bei Migration durch Herrn Engel
        UpdateJobSetup();

        // - Aufgabenwarteschlangenposten für aWF
        // Workflow Einirchtung Funktion Aufgabenwarteschlangenposten initialisieren
        //UpdateaWFJobQueue();

        // - OPPlus aktivieren 
        // Continia Lösungsverwaltung Lösung OPPlus aktivieren
        // Mandant Art Produktiv checken
        //ActivateContinia();

        // - OPPLus Lizenzinformationen Aktionen Module einrichten
        // Zlg. Import Einrichtungsdaten erstellen überall wo es geht
        //CreateOPPSetup();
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

        //     >> CreateSMTPMailConfig();

        // Verwendung MWST Datum deaktivieren
        UpdateGLAccountSetup();
        UpdateReportSelections();

        // Projektkarte AZ Plannebene PROJEKT (nicht PSP)
        UpdateJobs();

        // Aufgabenwarteschlange SAPAbsence mit Codeunit 60000
        UpdateJobQueue();

        // TODO Zerberus
        // ENDE
        if GuiAllowed then
            Message('Skript beendet');
    end;

    local procedure UpdateJobQueue()
    var
        JobQueueEntry: Record "Job Queue Entry";
        UpgradeTagDefinitions: Codeunit HISUpgradeTagDefinition;
        UpgradeTag: Codeunit "Upgrade Tag";
    begin
        if UpgradeTag.HasUpgradeTag(UpgradeTagDefinitions.UpdateJobQueue()) then
            exit;
        JobQueueEntry.SETRANGE("Object Type to Run", JobQueueEntry."Object Type to Run"::Codeunit);
        JobQueueEntry.SETRANGE("Object ID to Run", 5056499);
        IF JobQueueEntry.FindFirst() then begin
            JobQueueEntry."Object ID to Run" := 60000;
            JobQueueEntry.Modify();
        end;
        UpgradeTag.SetUpgradeTag(UpgradeTagDefinitions.UpdateJobQueue());
    end;

    local procedure UpdateJobs(): Code[250];
    var
        Job: Record Job;
        UpgradeTagDefinitions: Codeunit HISUpgradeTagDefinition;
        UpgradeTag: Codeunit "Upgrade Tag";
        PlanningJob: DataTransfer;
    begin
        if UpgradeTag.HasUpgradeTag(UpgradeTagDefinitions.UpdateJobs()) then
            exit;

        PlanningJob.SetTables(database::Job, Database::job);
        PlanningJob.AddSourceFilter(job.FieldNo("KVSPSAAdv./Paym. Planing Level"), '<>%1', Job."KVSPSAADVAdv.Planning Level"::Job);
        PlanningJob.AddConstantValue(Job."KVSPSAADVAdv.Planning Level"::Job, job.fieldno("KVSPSAADVAdv.Planning Level"));
        //PlanningJob.AddConstantValue(job.fieldno("KVSPSAADVAdv.Planning Level"), Job."KVSPSAADVAdv.Planning Level"::Job);
        PlanningJob.CopyFields();

        UpgradeTag.SetUpgradeTag(UpgradeTagDefinitions.UpdateJobs());
    end;

    local procedure UpdateReportSelections(): Code[250]
    var

        UpgradeTagDefinitions: Codeunit HISUpgradeTagDefinition;
        UpgradeTag: Codeunit "Upgrade Tag";
        ReportUsage: Enum Microsoft.Foundation.Reporting."Report Selection Usage";

    begin
        if UpgradeTag.HasUpgradeTag(UpgradeTagDefinitions.UpdateReportSelections()) then
            exit;
        UpdateReportSelection(ReportUsage::KVSPSAPostedJobShipment, report::"KVSPSAPosted Job - Shipment");
        UpdateReportSelection(ReportUsage::KVSPSAJobShipment, report::"KVSPSAUnposted Job - Shipment");
        UpdateReportSelection(ReportUsage::"S.Quote", report::KVSKBASalesQuote);
        UpdateReportSelection(ReportUsage::"S.Order", report::KVSKBAOrderConfirmation);
        UpdateReportSelection(ReportUsage::"S.Invoice", report::KVSKBASalesInvoice);
        UpdateReportSelection(ReportUsage::"KVSADVS.Adv.Invoice", report::KVSKBASalesInvoice);
        UpdateReportSelection(ReportUsage::"KVSADVS.Adv.Cl.Cr.Memo", report::KVSKBASalesInvoice);
        UpdateReportSelection(ReportUsage::"S.Cr.Memo", report::KVSKBASalesCreditMemo);
        UpdateReportSelection(ReportUsage::"S.Shipment", report::KVSKBASalesShipment);
        UpdateReportSelection(ReportUsage::"S.Blanket", report::KVSKBABlanketSalesOrder);
        UpdateReportSelection(ReportUsage::"S.Arch.Quote", report::KVSKBAArchivedSalesQuote);
        UpdateReportSelection(ReportUsage::"S.Arch.Order", report::KVSKBAArchivedSalesOrder);
        UpdateReportSelection(ReportUsage::"S.Return", Report::KVSKBASalesReturnReceipt);
        UpdateReportSelection(ReportUsage::"P.Quote", Report::KVSKBAPurchaseQuote);
        UpdateReportSelection(ReportUsage::"P.Order", Report::KVSKBAPurchaseOrder);
        UpdateReportSelection(ReportUsage::"P.Invoice", Report::KVSKBAPurchaseInvoice);
        UpdateReportSelection(ReportUsage::"P.Cr.Memo", Report::KVSKBAPurchaseCreditMemo);
        UpdateReportSelection(ReportUsage::"P.Receipt", Report::KVSKBAPurchaseReceipt);
        UpdateReportSelection(ReportUsage::"P.Blanket", Report::KVSKBABlanketPurchaseOrder);
        UpdateReportSelection(ReportUsage::"P.Arch.Quote", Report::KVSKBAArchivedPurchaseQuote);
        UpdateReportSelection(ReportUsage::"P.Arch.Order", Report::KVSKBAArchivedPurchaseOrder);
        UpdateReportSelection(ReportUsage::"P.Ret.Shpt.", Report::KVSKBAPurchReturnShipment);
        UpdateReportSelection(ReportUsage::"P.Return", Report::KVSKBAPurchaseReturnOrder);
        UpdateReportSelection(ReportUsage::"SM.Quote", Report::KVSKBAServiceQuote);
        UpdateReportSelection(ReportUsage::"SM.Order", Report::KVSKBAServiceOrder);
        UpdateReportSelection(ReportUsage::"SM.Invoice", Report::KVSKBAServiceInvoice);
        UpdateReportSelection(ReportUsage::"SM.Credit Memo", Report::KVSKBAServiceCreditMemo);
        UpdateReportSelection(ReportUsage::"SM.Shipment", Report::KVSKBAServiceShipment);
        UpdateReportSelection(ReportUsage::"SM.Contract Quote", Report::KVSKBAServiceContractQuote);
        UpdateReportSelection(ReportUsage::"SM.Contract", Report::KVSKBAServiceContract);
        UpdateReportSelection(ReportUsage::"Phys.Invt.Order", Report::KVSKBATransferShipment);
        UpdateReportSelection(ReportUsage::"Pro Forma S. Invoice", Report::KVSKBASalesProformainvoice);
        UpdateReportSelection(ReportUsage::"KVSADVS.Adv.Cr.Memo", report::KVSKBASalesCreditMemo);
        UpdateReportSelection(ReportUsage::HISSalesProFormaCreditMemo, 0); // TODO HIS - füllen mit pro forma GS
        //UpdateReportSelection(ReportUsage::"Phys.Invt.Rec.",

        UpgradeTag.SetUpgradeTag(UpgradeTagDefinitions.UpdateReportSelections());
    end;


    local procedure UpdateReportSelection(ReportUsage: Enum Microsoft.Foundation.Reporting."Report Selection Usage"; ReportID: integer)
    var
        ReportSelection: Record "Report Selections";
    begin
        // Updates only the first report.
        ReportSelection.setrange(Usage, ReportUsage);
        if ReportSelection.FindFirst() then begin
            ReportSelection.Validate("Report ID", ReportID);
            ReportSelection.Modify();
        end;

    end;

    local procedure "UpdateGLAccountSetup"()
    var
        GLSetup: Record "General Ledger Setup";
        UpgradeTagDefinitions: Codeunit HISUpgradeTagDefinition;
        UpgradeTag: Codeunit "Upgrade Tag";
    begin
        if UpgradeTag.HasUpgradeTag(UpgradeTagDefinitions.UpdateGLAccountSetup()) then
            exit;
        GLSetup.GET();
        if GLSetup."VAT Reporting Date Usage" <> GLSetup."VAT Reporting Date Usage"::Disabled then begin
            GLSetup."VAT Reporting Date Usage" := GLSetup."VAT Reporting Date Usage"::Disabled;
            GLSetup.Modify();
        end;
        UpgradeTag.SetUpgradeTag(UpgradeTagDefinitions.UpdateGLAccountSetup());

    end;

    // Unterstützes Setup

    // local procedure CreateOPPSetup()
    // var
    //     oppPaymentImport: Codeunit "OPP Pmt. Import Tools";
    //     oppPaymentExport: Codeunit "OPP Pmt. Export Tools";
    //     OPPFATools: Codeunit "OPP FA Tools";
    //     OPPAnalysisTools: Codeunit "OPP Analysis Tools";
    //     UpgradeTagDefinitions: Codeunit HISUpgradeTagDefinition;
    //     UpgradeTag: Codeunit "Upgrade Tag";
    //     ConfirmMgt: Codeunit "Confirm Management";
    // begin
    //     if UpgradeTag.HasUpgradeTag(UpgradeTagDefinitions.CreateOPPSetup()) then
    //         exit;
    //     if ConfirmMgt.GetResponseOrDefault('Möchten Sie OPP Zahlungsimport Einrichtungsdaten erstellen?', true) then
    //         oppPaymentImport.Installation_Initialize();
    //     if ConfirmMgt.GetResponseOrDefault('Möchten Sie OPP Zahlungsexport Einrichtungsdaten erstellen?', true) then
    //         oppPaymentExport.SetupPaymentExport();
    //     if ConfirmMgt.GetResponseOrDefault('Möchten Sie OPP Anlagen Einrichtungsdaten erstellen?', true) then
    //         OPPFATools.SetupFA();
    //     if ConfirmMgt.GetResponseOrDefault('Möchten Sie OPP Bilanz und Umsatzsteuer Einrichtungsdaten erstellen?', true) then
    //         OPPAnalysisTools.SetupAnalysis();
    //     UpgradeTag.SetUpgradeTag(UpgradeTagDefinitions.CreateOPPSetup());


    // end;

    // local procedure ActivateContinia()
    // var
    //     UpgradeTagDefinitions: Codeunit HISUpgradeTagDefinition;
    //     UpgradeTag: Codeunit "Upgrade Tag";
    //     ConfirmMgt: Codeunit "Confirm Management";
    //     ContiniaSetup: Page "CSC Solution Mgt. (Onprem)";
    // begin
    //     if UpgradeTag.HasUpgradeTag(UpgradeTagDefinitions.ActivateContinia()) then
    //         exit;
    //     if not ConfirmMgt.GetResponseOrDefault('Möchten Sie Continia Lösungen aktivieren?', false) then
    //         exit;
    //     ContiniaSetup.RunModal();
    //     UpgradeTag.SetUpgradeTag(UpgradeTagDefinitions.ActivateContinia());

    // end;

    // Manuell starten
    // local procedure UpdateaWFJobQueue()
    // var
    //     aWFSetup: Record "aWF - Workflow Setup";
    //     UpgradeTagDefinitions: Codeunit HISUpgradeTagDefinition;
    //     UpgradeTag: Codeunit "Upgrade Tag";
    //     ConfirmMgt: Codeunit "Confirm Management";
    // begin
    //     if UpgradeTag.HasUpgradeTag(UpgradeTagDefinitions.UpdateaWFJobQueue()) then
    //         exit;
    //     if not ConfirmMgt.GetResponseOrDefault('Möchten Sie die aWF Workflow Aufgabenwarteschlangenposten erzeugen?', false) then
    //         exit;
    //     aWFSetup.CreateCueSetup();
    //     UpgradeTag.SetUpgradeTag(UpgradeTagDefinitions.UpdateaWFJobQueue());

    // end;

    local procedure UpdateJobSetup()
    var
        JobsSetup: Record "Jobs Setup";
        UpgradeTagDefinitions: Codeunit HISUpgradeTagDefinition;
        UpgradeTag: Codeunit "Upgrade Tag";
    begin
        if UpgradeTag.HasUpgradeTag(UpgradeTagDefinitions.UpdateJobsSetup()) then
            exit;
        // TODO:  if COMPANYNAME IN [....]
        //if not ConfirmMgt.GetResponseOrDefault('Möchten Sie die Tempvision Integration in der Projekt Einrichtug aktivieren?,', false) then
        //    exit;
        if JobsSetup.GET() then begin
            JobsSetup.Validate("KVSPSATVIntegration Active", true);
            JobsSetup.Modify();
        end;

        UpgradeTag.SetUpgradeTag(UpgradeTagDefinitions.UpdateJobsSetup());


    end;

    // local procedure UpdateCompanyInformation()
    // var
    //     CompInf: Record "Company Information";
    //     ApplicationAreaMgmtFacade: Codeunit "Application Area Mgmt. Facade";
    //     UpgradeTagDefinitions: Codeunit HISUpgradeTagDefinition;
    //     UpgradeTag: Codeunit "Upgrade Tag";
    //     ConfirmMgt: Codeunit "Confirm Management";
    //     Experience: Text;
    // begin
    //     if UpgradeTag.HasUpgradeTag(UpgradeTagDefinitions.UpdateCompanyInformation()) then
    //         exit;
    //     if not ConfirmMgt.GetResponseOrDefault('Möchten Sie in den Firmendaten die Benutzererfahrung ändern?', false) then
    //         exit;
    //     if CompInf.Get() then begin
    //         ApplicationAreaMgmtFacade.GetExperienceTierCurrentCompany(Experience);
    //         ApplicationAreaMgmtFacade.LookupExperienceTier(Experience);

    //     end;
    //     UpgradeTag.SetUpgradeTag(UpgradeTagDefinitions.UpdateCompanyInformation());

    // end;

    local procedure UpdatePurchSetup()
    var
        PurchSetup: Record "Purchases & Payables Setup";
        UpgradeTagDefinitions: Codeunit HISUpgradeTagDefinition;
        UpgradeTag: Codeunit "Upgrade Tag";

    begin
        if UpgradeTag.HasUpgradeTag(UpgradeTagDefinitions.UpdatePurchSetup()) then
            exit;
        //  if not ConfirmMgt.GetResponseOrDefault('Erweiterte Preisfindung Einkauf aktivieren?', true) then
        //       exit;
        PurchSetup.GET();
        PurchSetup.VALIDATE(KVSKBAExtendedPriceCalculation, PurchSetup.KVSKBAExtendedPriceCalculation::"Ext. Price Calculation");
        PurchSetup.MODIFY(true);

        UpgradeTag.SetUpgradeTag(UpgradeTagDefinitions.UpdatePurchSetup());

    end;

    local procedure UpdateSalesSetup()
    var
        SalesSetup: Record "Sales & Receivables Setup";
        UpgradeTagDefinitions: Codeunit HISUpgradeTagDefinition;
        UpgradeTag: Codeunit "Upgrade Tag";

    begin
        if UpgradeTag.HasUpgradeTag(UpgradeTagDefinitions.UpdateSalesSetup()) then
            exit;
        //if not ConfirmMgt.GetResponseOrDefault('Erweiterte Preisfindung Verkauf aktivieren?', true) then
        //    exit;
        SalesSetup.GET();
        SalesSetup.VALIDATE(KVSKBAExtendedPriceCalculation, SalesSetup.KVSKBAExtendedPriceCalculation::"Ext. Price Calculation");
        SalesSetup.MODIFY(true);

        UpgradeTag.SetUpgradeTag(UpgradeTagDefinitions.UpdateSalesSetup());

    end;

    local procedure DeleteEmptyItemPurchasePrices();
    var
#pragma warning disable AL0432
        PurchPrice: Record "Purchase price";
        ExtPurchPrice: Record KVSKBAPurchasePrice;
        UpgradeTagDefinitions: Codeunit HISUpgradeTagDefinition;
        UpgradeTag: Codeunit "Upgrade Tag";

    begin
        if UpgradeTag.HasUpgradeTag(UpgradeTagDefinitions.DeleteEmptyItemPurchasePrices()) then
            exit;
        //      if ConfirmMgt.GetResponseOrDefault('Artikelpreise ohne Artikelnummer löschen?', true) then
        //          exit;
        PurchPrice.SETRANGE("Item No.", '');
        if not PurchPrice.IsEmpty then
            PurchPrice.DELETEALL();
        ExtPurchPrice.SetRange(Type, ExtPurchPrice.Type::Item);
        ExtPurchPrice.SetRange("Item No.", '');
        if not ExtPurchPrice.IsEmpty then
            ExtPurchPrice.DeleteAll();
        UpgradeTag.SetUpgradeTag(UpgradeTagDefinitions.DeleteEmptyItemPurchasePrices());


    end;

    // Kann nicht automatisiert erfolgen    
    // #pragma warning restore
    //     local procedure SetFeatureToNewPriceLogic();
    //     var
    //         FeatureDataUpdateStatus: Record "Feature Data Update Status";
    //         FeatureMgt: Codeunit "Feature Management Facade";
    //         UpgradeTagDefinitions: Codeunit HISUpgradeTagDefinition;
    //         UpgradeTag: Codeunit "Upgrade Tag";
    //         ConfirmMgt: Codeunit "Confirm Management";
    //     begin
    //         if UpgradeTag.HasUpgradeTag(UpgradeTagDefinitions.SetFeatureToNewPriceLogic()) then
    //             exit;
    //         // if ConfirmMgt.GetResponseOrDefault('Neues Feature Preisfindung aktivieren?', true) then
    //         //     exit;
    //         if FeatureDataUpdateStatus.GET('SalesPrices', CompanyName) then
    //             if FeatureDataUpdateStatus."Feature Status" in
    //               [FeatureDataUpdateStatus."Feature Status"::Incomplete,
    //                FeatureDataUpdateStatus."Feature Status"::Pending] then
    //                 FeatureMgt.Update(FeatureDataUpdateStatus);
    //         UpgradeTag.SetUpgradeTag(UpgradeTagDefinitions.SetFeatureToNewPriceLogic());

    //     end;

    // local procedure CheckNewPriceLists();
    // var
    //     PriceListHeader: Record "Price List Header";
    //     PriceListLine: Record "Price List Line";
    //     PriceListManagement: Codeunit "Price List Management";
    //     UpgradeTagDefinitions: Codeunit HISUpgradeTagDefinition;
    //     UpgradeTag: Codeunit "Upgrade Tag";
    //     ConfirmMgt: Codeunit "Confirm Management";
    //     CountAllVendors, CountAllCustomers, NoOfPriceListHeaders : Integer;
    // begin
    //     if UpgradeTag.HasUpgradeTag(UpgradeTagDefinitions.CheckNewPriceLists()) then
    //         exit;
    //     if ConfirmMgt.GetResponseOrDefault('Preise bereinigen und prüfen?', true) then
    //         exit;
    //     PriceListLine.SETRANGE("Source Type", PriceListLine."Source Type"::Vendor);
    //     PriceListLine.SETRANGE("Source No.", '');
    //     if not PriceListLine.IsEmpty then begin
    //         CountAllVendors := PriceListLine.Count();
    //         PriceListLine.MODIFYALL("Source Type", PriceListLine."Source Type"::"All Vendors");
    //     end;
    //     //Message('%1 Preislistenzeilen ohne Kreditor auf "Alle Kreditoren" umgestellt', CountAllVendors);

    //     PriceListLine.RESET();
    //     PriceListLine.SETRANGE("Source Type", PriceListLine."Source Type"::Customer);
    //     PriceListLine.SETRANGE("Source No.", '');
    //     if not PriceListLine.IsEmpty then begin
    //         CountAllCustomers := PriceListLine.Count();
    //         PriceListLine.MODIFYALL("Source Type", PriceListLine."Source Type"::"All Customers");
    //     end;
    //     //Message('%1 Preislistenzeilen ohne Debitor auf "Alle Debitoren" umgestellt', CountAllCustomers);

    //     if PriceListHeader.FindSet() then begin
    //         NoOfPriceListHeaders := PriceListHeader.Count();
    //         repeat
    //             PriceListManagement.ActivateDraftLines(PriceListHeader);
    //         until PriceListHeader.Next() = 0;
    //     end;
    //     //Message('Es wurden für %1 Preislistenköpfe die Preiszeilen aktiviert', NoOfPriceListHeaders);

    //     UpgradeTag.SetUpgradeTag(UpgradeTagDefinitions.CheckNewPriceLists());

    // end;

    // local procedure UpdateAdditions()

    // var
    //     UpgradeTagDefinitions: Codeunit HISUpgradeTagDefinition;
    //     UpgradeTag: Codeunit "Upgrade Tag";
    //     ConfirmMgt: Codeunit "Confirm Management";
    // begin
    //     if UpgradeTag.HasUpgradeTag(UpgradeTagDefinitions.UpdateAdditions()) then
    //         exit;
    //     if ConfirmMgt.GetResponseOrDefault('Möchten Sie die Zuschläge aktualisieren?', true) then
    //         exit;
    //     report.RunModal(Report::HISUpdateAddition, true, false);
    //     UpgradeTag.SetUpgradeTag(UpgradeTagDefinitions.UpdateAdditions());

    // end;


}

