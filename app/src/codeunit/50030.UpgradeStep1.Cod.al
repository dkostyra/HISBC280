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
        SetFeatureToNewPriceLogic();

        // - Preise ohne Kreitor müssen auf "Alle Kreditoren" umgestellt werden
        // - Preise ohne Debitor müssen auf "Alle Debitoren" umgestellt werden
        // - Die Preislisteköpfe müssen über Funktion geprüft werden.
        CheckNewPriceLists();

        // - Zuschlagsberechnung
        UpdateAdditions();

        // - Firmendaten Benutzuererfahrung auf Premium setzen.
        UpdateCompanyInformation();

        // - Mandantensprzifische Tempvision Integration anschalten in Projekt Einrichtung
        // besser bei Migration durch Herrn Engel
        UpdateJobSetup();

        // - Aufgabenwarteschlangenposten für aWF
        // Workflow Einirchtung Funktion Aufgabenwarteschlangenposten initialisieren
        UpdateaWFJobQueue();

        // - OPPlus aktivieren 
        // Continia Lösungsverwaltung Lösung OPPlus aktivieren
        // Mandant Art Produktiv checken
        ActivateContinia();

        // - OPPLus Lizenzinformationen Aktionen Module einrichten
        // Zlg. Import Einrichtungsdaten erstellen überall wo es geht
        CreateOPPSetup();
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
        // ENDE
        Message('Skript beendet');
    end;

    local procedure UpdateJobs(): Code[250];
    var
        Job: Record Job;
        UpgradeTagDefinitions: Codeunit HISUpgradeTagDefinition;
        UpgradeTag: Codeunit "Upgrade Tag";
    begin
        if UpgradeTag.HasUpgradeTag(UpgradeTagDefinitions.UpdateJobs()) then
            exit;
        Job.SetFilter("KVSPSAADVAdv.Planning Level", '<>%1', Job."KVSPSAADVAdv.Planning Level"::Job);
        IF Job.FindSet(true) then
            Job.ModifyAll("KVSPSAADVAdv.Planning Level", Job."KVSPSAADVAdv.Planning Level"::Job);

    end;

    local procedure UpdateReportSelections(): Code[250]
    var

        UpgradeTagDefinitions: Codeunit HISUpgradeTagDefinition;
        UpgradeTag: Codeunit "Upgrade Tag";
        ReportUsage: Enum Microsoft.Foundation.Reporting."Report Selection Usage";
    begin
        if UpgradeTag.HasUpgradeTag(UpgradeTagDefinitions.UpdateReportSelections()) then
            exit;
        UpdateReportSelection(ReportUsage::KVSPSAPostedJobShipment, 5026248);
        UpdateReportSelection(ReportUsage::KVSPSAJobShipment, 5026249);
        UpdateReportSelection(ReportUsage::"S.Quote", 5048921);
        UpdateReportSelection(ReportUsage::"S.Order", 5048922);
        UpdateReportSelection(ReportUsage::"S.Invoice", 5048924);
        UpdateReportSelection(ReportUsage::"KVSADVS.Adv.Invoice", 5048924);
        UpdateReportSelection(ReportUsage::"KVSADVS.Adv.Cl.Cr.Memo", 5048924);
        UpdateReportSelection(ReportUsage::"S.Shipment", 5048926);
        UpdateReportSelection(ReportUsage::"S.Blanket", 5048927);
        UpdateReportSelection(ReportUsage::"S.Arch.Quote", 5048928);
        UpdateReportSelection(ReportUsage::"S.Arch.Order", 5048929);
        UpdateReportSelection(ReportUsage::"S.Return", 5048931);
        UpdateReportSelection(ReportUsage::"P.Quote", 5048932);
        UpdateReportSelection(ReportUsage::"P.Order", 5048933);
        UpdateReportSelection(ReportUsage::"P.Invoice", 5048935);
        UpdateReportSelection(ReportUsage::"P.Cr.Memo", 5048936);
        UpdateReportSelection(ReportUsage::"P.Receipt", 5048937);
        UpdateReportSelection(ReportUsage::"P.Blanket", 5048938);
        UpdateReportSelection(ReportUsage::"P.Arch.Quote", 5048939);
        UpdateReportSelection(ReportUsage::"P.Arch.Order", 5048940);
        UpdateReportSelection(ReportUsage::"P.Ret.Shpt.", 5048941);
        UpdateReportSelection(ReportUsage::"P.Return", 5048942);
        UpdateReportSelection(ReportUsage::"SM.Quote", 5048945);
        UpdateReportSelection(ReportUsage::"SM.Order", 5048946);
        UpdateReportSelection(ReportUsage::"SM.Invoice", 5048947);
        UpdateReportSelection(ReportUsage::"SM.Credit Memo", 5048948);
        UpdateReportSelection(ReportUsage::"SM.Shipment", 5048949);
        UpdateReportSelection(ReportUsage::"SM.Contract Quote", 5048951);
        UpdateReportSelection(ReportUsage::"SM.Contract", 5048952);
        UpdateReportSelection(ReportUsage::"Phys.Invt.Order", 5048954);
        //UpdateReportSelection(ReportUsage::"Phys.Invt.Rec.",

    end;

    local procedure UpdateReportSelection(ReportUsage: Enum Microsoft.Foundation.Reporting."Report Selection Usage"; ReportID: integer)
    var
        ReportSelection: Record "Report Selections";
    begin
        ReportSelection.setrange(Usage, ReportUsage);
        IF ReportSelection.FindFirst() then begin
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
        if not confirm('Möchten Sie das Feld "Verwendung MwSt Datum" in der Finanzbucheinrichtung auf "deaktiviert" setzen?') then
            exit;
        GLSetup.GET();
        if GLSetup."VAT Reporting Date Usage" <> GLSetup."VAT Reporting Date Usage"::Disabled then begin
            GLSetup."VAT Reporting Date Usage" := GLSetup."VAT Reporting Date Usage"::Disabled;
            GLSetup.Modify();
            Message('Feld %1 in Tabelle %2 wurde auf %3 gesetzt', GLSetup.FieldCaption("VAT Reporting Date Usage"), GLSetup.Tablecaption, GLSetup."VAT Reporting Date Usage")
        end else
            Message('%1 ist bereits deaktiviert', GLSetup.FieldCaption("VAT Reporting Date Usage"));

    end;

    // local procedure CreateSMTPMailConfig()
    // var
    //     SMTPAccount: Record "SMTP Account";
    // begin
    //     SMTPAccount.SetRange("Email Address", 'noreply@hoermann-gruppe.com');
    //     if SMTPAccount.IsEmpty then begin
    //         SMTPAccount.Init();
    //         MailAccount.Connector := ;
    //         SMTPAccount.VALIDATE("Email Address", 'noreply@hoermann-gruppe.com');
    //         SMTPAccount.Name := 'Anonymous';
    //         SMTPAccount.
    //         MailAccount.Insert(true);

    //     end;
    // end;

    local procedure CreateOPPSetup()
    var
        oppPaymentImport: Codeunit "OPP Pmt. Import Tools";
        oppPaymentExport: Codeunit "OPP Pmt. Export Tools";
        OPPFATools: Codeunit "OPP FA Tools";
        OPPAnalysisTools: Codeunit "OPP Analysis Tools";
        UpgradeTagDefinitions: Codeunit HISUpgradeTagDefinition;
        UpgradeTag: Codeunit "Upgrade Tag";
    begin
        if UpgradeTag.HasUpgradeTag(UpgradeTagDefinitions.CreateOPPSetup()) then
            exit;
        if Confirm('Möchten Sie OPP Zahlungsimport Einrichtungsdaten erstellen?', false) then
            oppPaymentImport.Installation_Initialize();
        if Confirm('Möchten Sie OPP Zahlungsexport Einrichtungsdaten erstellen?', false) then
            oppPaymentExport.SetupPaymentExport();
        if Confirm('Möchten Sie OPP Anlagen Einrichtungsdaten erstellen?', false) then
            OPPFATools.SetupFA();
        if Confirm('Möchten Sie OPP Bilanz und Umsatzsteuer Einrichtungsdaten erstellen?', false) then
            OPPAnalysisTools.SetupAnalysis();
    end;

    local procedure ActivateContinia()
    var
        UpgradeTagDefinitions: Codeunit HISUpgradeTagDefinition;
        UpgradeTag: Codeunit "Upgrade Tag";
        ContiniaSetup: Page "CSC Solution Mgt. (Onprem)";
    begin
        if UpgradeTag.HasUpgradeTag(UpgradeTagDefinitions.ActivateContinia()) then
            exit;
        if not Confirm('Möchten Sie Continia Lösungen aktivieren?', false) then
            exit;
        ContiniaSetup.RunModal();
    end;

    local procedure UpdateaWFJobQueue()
    var
        aWFSetup: Record "aWF - Workflow Setup";
        UpgradeTagDefinitions: Codeunit HISUpgradeTagDefinition;
        UpgradeTag: Codeunit "Upgrade Tag";
    begin
        if UpgradeTag.HasUpgradeTag(UpgradeTagDefinitions.UpdateaWFJobQueue()) then
            exit;
        if not Confirm('Möchten Sie die aWF Workflow Aufgabenwarteschlangenposten erzeugen?', false) then
            exit;
        aWFSetup.CreateCueSetup();
    end;

    local procedure UpdateJobSetup()
    var
        JobsSetup: Record "Jobs Setup";
        UpgradeTagDefinitions: Codeunit HISUpgradeTagDefinition;
        UpgradeTag: Codeunit "Upgrade Tag";
    begin
        if UpgradeTag.HasUpgradeTag(UpgradeTagDefinitions.UpdateJobsSetup()) then
            exit;
        if not confirm('Möchten Sie die Tempvision Integration in der Projekt Einrichtug aktivieren?,', false) then
            exit;
        if JobsSetup.GET() then begin
            JobsSetup.Validate("KVSPSATVIntegration Active", true);
            JobsSetup.Modify();
            Commit();
            Message('Tempvision Integration aktiviert');
        end;

    end;

    local procedure UpdateCompanyInformation()
    var
        CompInf: Record "Company Information";
        ApplicationAreaMgmtFacade: Codeunit "Application Area Mgmt. Facade";
        UpgradeTagDefinitions: Codeunit HISUpgradeTagDefinition;
        UpgradeTag: Codeunit "Upgrade Tag";
        Experience: Text;
    begin
        if UpgradeTag.HasUpgradeTag(UpgradeTagDefinitions.UpdateCompanyInformation()) then
            exit;
        if not Confirm('Möchten Sie in den Firmendaten die Benutzererfahrung ändern?', false) then
            exit;
        if CompInf.Get() then begin
            ApplicationAreaMgmtFacade.GetExperienceTierCurrentCompany(Experience);
            ApplicationAreaMgmtFacade.LookupExperienceTier(Experience);
        end;
    end;

    local procedure UpdatePurchSetup()
    var
        PurchSetup: Record "Purchases & Payables Setup";
        UpgradeTagDefinitions: Codeunit HISUpgradeTagDefinition;
        UpgradeTag: Codeunit "Upgrade Tag";
    begin
        if UpgradeTag.HasUpgradeTag(UpgradeTagDefinitions.UpdatePurchSetup()) then
            exit;
        if not confirm('Erweiterte Preisfindung Einkauf aktivieren?', false) then
            exit;
        PurchSetup.GET();
        PurchSetup.VALIDATE(KVSKBAExtendedPriceCalculation, PurchSetup.KVSKBAExtendedPriceCalculation::"Ext. Price Calculation");
        PurchSetup.MODIFY(true);
        Commit();
        Message('Erweiterte Preisfindung Einkauf aktiviert');
    end;

    local procedure UpdateSalesSetup()
    var
        SalesSetup: Record "Sales & Receivables Setup";
        UpgradeTagDefinitions: Codeunit HISUpgradeTagDefinition;
        UpgradeTag: Codeunit "Upgrade Tag";
    begin
        if UpgradeTag.HasUpgradeTag(UpgradeTagDefinitions.UpdateSalesSetup()) then
            exit;
        if not confirm('Erweiterte Preisfindung Verkauf aktivieren?') then
            exit;
        SalesSetup.GET();
        SalesSetup.VALIDATE(KVSKBAExtendedPriceCalculation, SalesSetup.KVSKBAExtendedPriceCalculation::"Ext. Price Calculation");
        SalesSetup.MODIFY(true);
        Commit();
        Message('Erweiteret Preisfindung Verkauf aktiviert');
    end;

    local procedure DeleteEmptyItemPurchasePrices();
    var
#pragma warning disable AL0432
        PurchPrice: Record "Purchase price";
        ExtPurchPrice: Record KVSKBAPurchasePrice;
        UpgradeTagDefinitions: Codeunit HISUpgradeTagDefinition;
        UpgradeTag: Codeunit "Upgrade Tag";
        CountPurchPrice: Integer;
        CountExtPurchPrice: Integer;
    begin
        if UpgradeTag.HasUpgradeTag(UpgradeTagDefinitions.DeleteEmptyItemPurchasePrices()) then
            exit;
        if not confirm('Artikelpreise ohne Artikelnummer löschen?') then
            exit;
        PurchPrice.SETRANGE("Item No.", '');
        if not PurchPrice.IsEmpty then begin
            CountPurchPrice := PurchPrice.Count();
            PurchPrice.DELETEALL();
        end;
        ExtPurchPrice.SetRange(Type, ExtPurchPrice.Type::Item);
        ExtPurchPrice.SetRange("Item No.", '');
        if not ExtPurchPrice.IsEmpty then begin
            CountExtPurchPrice := ExtPurchPrice.Count();
            ExtPurchPrice.DeleteAll();
        end;
        Commit();
        Message('Artikelpreise (%1) und erw. Artikelpreise (%2) ohne Artikelnummer gelöscht', CountPurchPrice, CountExtPurchPrice);
    end;
#pragma warning restore
    local procedure SetFeatureToNewPriceLogic();
    var
        FeatureDataUpdateStatus: Record "Feature Data Update Status";
        FeatureMgt: Codeunit "Feature Management Facade";
        UpgradeTagDefinitions: Codeunit HISUpgradeTagDefinition;
        UpgradeTag: Codeunit "Upgrade Tag";
    begin
        if UpgradeTag.HasUpgradeTag(UpgradeTagDefinitions.SetFeatureToNewPriceLogic()) then
            exit;
        if not confirm('Neues Feature Preisfindung aktivieren?') then
            exit;
        if FeatureDataUpdateStatus.GET('SalesPrices') then
            if FeatureDataUpdateStatus."Feature Status" in
              [FeatureDataUpdateStatus."Feature Status"::Incomplete,
               FeatureDataUpdateStatus."Feature Status"::Pending] then begin
                FeatureMgt.Update(FeatureDataUpdateStatus);
                Commit();
                Message('Feature Preisfindung aktiviert');
            end;
    end;

    local procedure CheckNewPriceLists();
    var
        PriceListHeader: Record "Price List Header";
        PriceListLine: Record "Price List Line";
        PriceListManagement: Codeunit "Price List Management";
        UpgradeTagDefinitions: Codeunit HISUpgradeTagDefinition;
        UpgradeTag: Codeunit "Upgrade Tag";
        CountAllVendors, CountAllCustomers, NoOfPriceListHeaders : Integer;
    begin
        if UpgradeTag.HasUpgradeTag(UpgradeTagDefinitions.CheckNewPriceLists()) then
            exit;
        if not confirm('Preise bereinigen und prüfen?') then
            exit;
        PriceListLine.SETRANGE("Source Type", PriceListLine."Source Type"::Vendor);
        PriceListLine.SETRANGE("Source No.", '');
        if not PriceListLine.IsEmpty then begin
            CountAllVendors := PriceListLine.Count();
            PriceListLine.MODIFYALL("Source Type", PriceListLine."Source Type"::"All Vendors");
        end;
        Message('%1 Preislistenzeilen ohne Kreditor auf "Alle Kreditoren" umgestellt', CountAllVendors);

        PriceListLine.RESET();
        PriceListLine.SETRANGE("Source Type", PriceListLine."Source Type"::Customer);
        PriceListLine.SETRANGE("Source No.", '');
        if not PriceListLine.IsEmpty then begin
            CountAllCustomers := PriceListLine.Count();
            PriceListLine.MODIFYALL("Source Type", PriceListLine."Source Type"::"All Customers");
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

    local procedure UpdateAdditions()

    var
        UpgradeTagDefinitions: Codeunit HISUpgradeTagDefinition;
        UpgradeTag: Codeunit "Upgrade Tag";
    begin
        if UpgradeTag.HasUpgradeTag(UpgradeTagDefinitions.UpdateAdditions()) then
            exit;
        if not Confirm('Möchten Sie die Zuschläge aktualisieren?') then
            exit;
        report.RunModal(50500, true, false);
    end;
}

