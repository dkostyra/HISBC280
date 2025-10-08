codeunit 50030 "HISUpgrade Step1"
{
    /*
    // Vor Migration im Altsystem
    // - ggf. Artikelpreise löschen ohne Artikelnummer mit Typ Artikel
    {
        Subtype = Upgrade;
        trigger OnUpgradePerDatabase()
        var
            MyModuleInfo: ModuleInfo;
        begin
            NavApp.GetCurrentModuleInfo(MyModuleInfo);

            if MyModuleInfo.DataVersion >= Version.Create(25, 5, 1, 0) then;
            //UpdateAccessControl();
            //InstallUpgradeMgt.PerDBSetReportExtLayoutAsStandardLayout();
        end;
        */
    /*  // Verlagert in Step2
        local procedure UpdateAccessControl()
        var
            AccessControl: Record "Access Control";
            UpgradeTagDefinitions: Codeunit HISUpgradeTagDefinition;
            UpgradeTag: Codeunit "Upgrade Tag";
        begin
            if UpgradeTag.HasUpgradeTag(UpgradeTagDefinitions.GetUpdateAccesscontrol()) then
                exit;

            if AccessControl.FindSet() then
                repeat
                    ValidateRoleid(AccessControl);
                until AccessControl.Next() = 0;

            UpgradeTag.SetDatabaseUpgradeTag(UpgradeTagDefinitions.GetUpdateAccesscontrol());
        end;

        local procedure ValidateRoleid(AccessControl: Record "Access Control")
        var
            PermissionSetLookupRecord: Record "Aggregate Permission Set";
            MyAccessControl: Record "Access Control";
        begin
            PermissionSetLookupRecord.SetRange("Role ID", AccessControl."Role ID");
            if not PermissionSetLookupRecord.FindFirst() then
                exit;

            if PermissionSetLookupRecord.Count > 1 then
                exit;

            //AccessControl.Scope := PermissionSetLookupRecord.Scope;
            //AccessControl."App ID" := PermissionSetLookupRecord."App ID";
            //AccessControl.Modify();
            if not MyAccessControl.Get(AccessControl."User Security ID", AccessControl."Role ID", AccessControl."Company Name", PermissionSetLookupRecord.Scope, PermissionSetLookupRecord."App ID") then
                AccessControl.Rename(AccessControl."User Security ID", AccessControl."Role ID", AccessControl."Company Name", PermissionSetLookupRecord.Scope, PermissionSetLookupRecord."App ID");
        end;
    */
    /*
    trigger OnUpgradePerCompany()
    begin

        // Nach migration

        // - Einkauf Einrichtung Preisfundung auf Erweitert
        //    UpdatePurchSetup();

        // - Verkauf Einrichtung Preisfundung auf Erweitert
        //    UpdateSalesSetup();

        // - Artikelpreise löschen ohne Artikelnummer mit Typ Artikel
        //    DeleteEmptyItemPurchasePrices();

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
        //    UpdateJobSetup();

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
        //    UpdateGLAccountSetup();
        //    UpdateReportSelections();

        // Projektkarte AZ Plannebene PROJEKT (nicht PSP)
        //    UpdateJobs();
        // Status "Verloren" auf Abgeschlossen setzen und Verloren-Haken setzen.
        //    UpdateJobStatusLost();


        // Aufgabenwarteschlange SAPAbsence mit Codeunit 60000
        //    UpdateJobQueue();
        // HR Feldprüfung initialisieren
        //    InitHRFieldsettingSetup();
        // Replace Obsolete Fields In aWF
        //    ReplaceObsoleteFieldsInaWF();
        // Zerberus Allow Status Pending --> TRUE
        //    AllowZerberusStatusPendingInSAPSetup();
        // MWST Zeitraum kontrollieren DEAKTIVIERT
        //    DeactivateVATPeriodControlInGLSetup();

        // Remove Allow VAT Date from VATSetup
        //    RemoveAllowVATDateFromVATSetup();
        //    RemoveAllowVATDateFromUserSetup();

        // Init Handyman Setup

        //InitHandymanSetup();

        // Delete obsolete CU from DC Template
        //    DeleteObsolteteCUFromDCTemplate();
        // Replace obsolete Field KVSPSACreated at
        //    ReplaceObsoleteCreatedOnInaWF();
        // Obsoletes Feld KVSKBAInternal ersetzen durch HISInternal
        //    SetHISInternalFromKVSKBAInternalForContact();
        // Create Job Queue Entries for TempVision
        //CreateJobQueueForTempvision();
        //    ReplaceObsoleteFieldsinaWFTemplate();
        // KVSKBAMandatoryCheckField remove Obsolete Field "KVSPSAShip-to Contact No."
        //    ReplaceObsoleteFieldInMandatoryCheckField();
        // AdjustSTatusOfJobPSPLineTemplate: Set Status to open, when Header Status is Order
        //    AdjustSTatusOfJobPSPLineTemplate();
        // Replaces obsolete Field in Mandatory Fields for Job "KVSKBAPayment Terms Code"
        //    ReplaceObsoleteFieldInMandCheckFieldPayTerm();
        // ENDE

        //    if GuiAllowed then
        //        Message('Skript beendet');
    end;

    local procedure AdjustStatusOfJobPSPLineTemplate()
    var
        JobTemplateHeader: Record "KVSPSAJob Template";
        JobTemplateLine: Record "KVSPSA Job PSP Line Template";
        UpgradeTagDefinitions: Codeunit HISUpgradeTagDefinition;
        UpgradeTag: Codeunit "Upgrade Tag";
    begin
        if UpgradeTag.HasUpgradeTag((UpgradeTagDefinitions.AdjustStatusOfJobPSPLineTemplate())) then
            exit;
        JobTemplateHeader.SetRange(Status, JobTemplateHeader.Status::Open);
        if JobTemplateHeader.FindSet() then
            repeat
                JobTemplateLine.SetRange("Template No.", JobTemplateHeader.Code);
                JobTemplateLine.SetFilter(PSPStatus, '<>%1', JobTemplateLine.PSPStatus::Open);
                if not JobTemplateLine.IsEmpty then
                    JobTemplateLine.ModifyAll(PSPStatus, JobTemplateLine.PSPStatus::Open);
            until JobTemplateHeader.Next() = 0;

        UpgradeTag.SetUpgradeTag(UpgradeTagDefinitions.AdjustStatusOfJobPSPLineTemplate());
    end;

    local procedure ReplaceObsoleteFieldInMandatoryCheckField();
    var
        MandCheckField: Record KVSKBAMandatoryCheckField;
        Job: Record Job;
        UpgradeTagDefinitions: Codeunit HISUpgradeTagDefinition;
        UpgradeTag: Codeunit "Upgrade Tag";

    begin
        if UpgradeTag.HasUpgradeTag(UpgradeTagDefinitions.ReplaceObsoleteFieldInMandatoryCheckField()) then
            exit;

        MandCheckField.SetRange("Table No.", Database::Job);
        MandCheckField.SetRange("Field No.", Job.FieldNo("KVSPSAShip-to Contact"));
        if MandCheckField.IsEmpty then
            exit;
        MandCheckField.DeleteAll();
        UpgradeTag.SetUpgradeTag(UpgradeTagDefinitions.ReplaceObsoleteFieldInMandatoryCheckField());
    end;

    local procedure ReplaceObsoleteFieldInMandCheckFieldPayTerm();
    var
        MandCheckField: Record KVSKBAMandatoryCheckField;
        Job: Record Job;
        UpgradeTagDefinitions: Codeunit HISUpgradeTagDefinition;
        UpgradeTag: Codeunit "Upgrade Tag";

    begin
        if UpgradeTag.HasUpgradeTag(UpgradeTagDefinitions.ReplaceObsoleteFieldInMandCheckFieldPayTerm()) then
            exit;

        MandCheckField.SetRange("Table No.", Database::Job);
        MandCheckField.SetRange("Field No.", 5026075);
        if MandCheckField.FindSet(true) then
            repeat
                MandCheckField.Rename(MandCheckField."Table No.", Job.FieldNo("Payment Terms Code"), MandCheckField."Condition Field No.", MandCheckField.Condition);
            until MandCheckField.Next() = 0;


        UpgradeTag.SetUpgradeTag(UpgradeTagDefinitions.ReplaceObsoleteFieldInMandCheckFieldPayTerm());
    end;

    local procedure ReplaceObsoleteFieldsinaWFTemplate()
    var
        aWFTemplate: Record "aWF - Workflow Template";
        UpgradeTagDefinitions: Codeunit HISUpgradeTagDefinition;
        UpgradeTag: Codeunit "Upgrade Tag";
        ToDoTemplateDataTransfer: DataTransfer;
    begin
        if UpgradeTag.HasUpgradeTag(UpgradeTagDefinitions.ReplaceObsoleteFieldsinaWFTemplate()) then
            exit;

        ToDoTemplateDataTransfer.SetTables(Database::"aWF - Workflow Template", Database::"aWF - Workflow Template");
        ToDoTemplateDataTransfer.AddSourceFilter(aWFTemplate.FieldNo("Editing Form ID"), '6085706');
        ToDoTemplateDataTransfer.AddConstantValue(51, aWFTemplate.FieldNo("Editing Form ID"));
        ToDoTemplateDataTransfer.CopyFields();

        Clear(ToDoTemplateDataTransfer);
        ToDoTemplateDataTransfer.SetTables(Database::"aWF - Workflow Template", Database::"aWF - Workflow Template");
        ToDoTemplateDataTransfer.AddSourceFilter(aWFTemplate.FieldNo("Editing Form ID"), '6085707');
        ToDoTemplateDataTransfer.AddConstantValue(52, aWFTemplate.FieldNo("Editing Form ID"));
        ToDoTemplateDataTransfer.CopyFields();

        UpgradeTag.SetUpgradeTag(UpgradeTagDefinitions.ReplaceObsoleteFieldsinaWFTemplate());
    end;
*/
    /*    local procedure CreateJobQueueForTempvision()
        var
            JobQueueEntry: Record "Job Queue Entry";
            UpgradeTagDefinitions: Codeunit HISUpgradeTagDefinition;
            UpgradeTag: Codeunit "Upgrade Tag";
        begin
            if UpgradeTag.HasUpgradeTag(UpgradeTagDefinitions.CreateJobQueueForTempvision()) then
                exit;
            if CompanyName in ['Hörmann Automationsservice',
                               'Hörmann Energy Solutions',
                               'Hörmann Kommunikation Netze',
                               'Hörmann Logistik',
                               'Hörmann Logistik Systeme AT',
                               'Hörmann Warnsysteme'] then begin
                JobQueueEntry.ScheduleJobQueueEntryForLater(70000, CurrentDateTime, 'TEMPVISION', 'IMPORT');
                JobQueueEntry.ScheduleJobQueueEntryForLater(70000, CurrentDateTime, 'TEMPVISION', 'EXPORT');
                JobQueueEntry.ScheduleJobQueueEntryForLater(70001, CurrentDateTime, 'TEMPVISION', '');
                JobQueueEntry.ScheduleJobQueueEntryForLater(70004, CurrentDateTime, 'TEMPVISION', '');
                JobQueueEntry.ScheduleJobQueueEntryForLater(60000, CurrentDateTime, 'TEMPVISION', '');
            end;
            UpgradeTag.SetUpgradeTag(UpgradeTagDefinitions.CreateJobQueueForTempvision());
        end;
    */
    /*  
      local procedure SetHISInternalFromKVSKBAInternalForContact()
      var
          Cont: Record Contact;
          UpgradeTagDefinitions: Codeunit HISUpgradeTagDefinition;
          UpgradeTag: Codeunit "Upgrade Tag";
      begin
          if UpgradeTag.HasUpgradeTag(UpgradeTagDefinitions.SetHISInternalFromKVSKBAInternalForContact()) then
              exit;

          if Cont.FindSet(true) then
              repeat
                  Cont.HISInternal := Cont."KVSKBA Internal";
                  Cont.Modify();
              until Cont.Next() = 0;

          UpgradeTag.SetUpgradeTag(UpgradeTagDefinitions.SetHISInternalFromKVSKBAInternalForContact());
      end;

      local procedure ReplaceObsoleteCreatedOnInaWF()
      var
          aWFTableCoditionLine: Record "aWF - Table Condition Line";
          Purchheader: Record "Purchase Header";
          UpgradeTagDefinitions: Codeunit HISUpgradeTagDefinition;
          UpgradeTag: Codeunit "Upgrade Tag";
          ToDoTemplateDataTransfer: DataTransfer;
      begin
          if UpgradeTag.HasUpgradeTag(UpgradeTagDefinitions.ReplaceObsoleteCreatedOnInaWF()) then
              exit;

          ToDoTemplateDataTransfer.SetTables(Database::"aWF - Table Condition Line", Database::"aWF - Table Condition Line");
          ToDoTemplateDataTransfer.AddSourceFilter(aWFTableCoditionLine.FieldNo("Table ID"), '%1', Database::"Purchase Header");
          ToDoTemplateDataTransfer.AddSourceFilter(aWFTableCoditionLine.FieldNo("Field ID"), '%1', Purchheader.FieldNo("KVSPSACreated On"));
          ToDoTemplateDataTransfer.AddConstantValue(Purchheader.FieldNo(SystemCreatedAt), aWFTableCoditionLine.FieldNo("Field ID"));
          ToDoTemplateDataTransfer.CopyFields();

          UpgradeTag.SetUpgradeTag(UpgradeTagDefinitions.ReplaceObsoleteCreatedOnInaWF());
      end;

      local procedure DeleteObsolteteCUFromDCTemplate();
      var
          DCTemplate: Record "CDC Template";
          UpgradeTagDefinitions: Codeunit HISUpgradeTagDefinition;
          UpgradeTag: Codeunit "Upgrade Tag";
      begin
          if UpgradeTag.HasUpgradeTag(UpgradeTagDefinitions.DeleteObsolteteCUFromDCTemplate()) then
              exit;
          DCTemplate.SetRange("Codeunit ID: After Step 1", 50002);
          DCTemplate.ModifyAll("Codeunit ID: After Step 1", 0);
          UpgradeTag.SetUpgradeTag(UpgradeTagDefinitions.DeleteObsolteteCUFromDCTemplate());
      end;

      local procedure RemoveAllowVATDateFromVATSetup()
      var
          VATSetup: Record "VAT Setup";
          UpgradeTagDefinitions: Codeunit HISUpgradeTagDefinition;
          UpgradeTag: Codeunit "Upgrade Tag";
      begin
          if UpgradeTag.HasUpgradeTag(UpgradeTagDefinitions.RemoveAllowVATDateFromVATSetup()) then
              exit;
          if not VATSetup.Get() then
              exit;
          if VATSetup."Allow VAT Date From" <> 0D then
              VATSetup."Allow VAT Date From" := 0D;
          if VATSetup."Allow VAT Date To" <> 0D then
              VATSetup."Allow VAT Date To" := 0D;
          VATSetup.Modify();

          UpgradeTag.SetUpgradeTag(UpgradeTagDefinitions.RemoveAllowVATDateFromVATSetup());
      end;

      local procedure RemoveAllowVATDateFromUserSetup()
      var
          UserSetup: Record "User Setup";
          UpgradeTagDefinitions: Codeunit HISUpgradeTagDefinition;
          UpgradeTag: Codeunit "Upgrade Tag";
      begin
          if UpgradeTag.HasUpgradeTag(UpgradeTagDefinitions.RemoveAllowVATDateFromUserSetup()) then
              exit;

          UserSetup.ModifyAll("Allow VAT Date From", 0D);
          UserSetup.ModifyAll("Allow VAT Date To", 0D);

          UpgradeTag.SetUpgradeTag(UpgradeTagDefinitions.RemoveAllowVATDateFromUserSetup());
      end;

      local procedure DeactivateVATPeriodControlInGLSetup()

      var
          GLSetup: Record "General Ledger Setup";
          UpgradeTagDefinitions: Codeunit HISUpgradeTagDefinition;
          UpgradeTag: Codeunit "Upgrade Tag";
      begin
          if UpgradeTag.HasUpgradeTag(UpgradeTagDefinitions.DeactivateVATPeriodControlInGLSetup()) then
              exit;
          if not GLSetup.Get() then
              exit;
          if GLSetup."Control VAT Period" <> GLSetup."Control VAT Period"::Disabled then begin
              GLSetup."Control VAT Period" := GLSetup."Control VAT Period"::Disabled;
              GLSetup.Modify();
          end;
          UpgradeTag.SetUpgradeTag(UpgradeTagDefinitions.DeactivateVATPeriodControlInGLSetup());
      end;

      local procedure AllowZerberusStatusPendingInSAPSetup();
      var
          SAPSetup: Record "HISSAP Interface Setup";
          UpgradeTagDefinitions: Codeunit HISUpgradeTagDefinition;
          UpgradeTag: Codeunit "Upgrade Tag";
      begin
          if UpgradeTag.HasUpgradeTag(UpgradeTagDefinitions.AllowZerberusStatusPendingInSAPSetup()) then
              exit;

          if not SAPSetup.Get() then
              exit;
          SAPSetup."Allow using Pending Status" := true;
          SAPSetup.Modify();
          UpgradeTag.SetUpgradeTag(UpgradeTagDefinitions.AllowZerberusStatusPendingInSAPSetup());
      end;

      // local procedure InitHandymanSetup()
      // var
      //     HandySetup: Record "GSG Handyman Add-in Settings";
      //     UpgradeTagDefinitions: Codeunit HISUpgradeTagDefinition;
      //     UpgradeTag: Codeunit "Upgrade Tag";
      // begin
      //     if UpgradeTag.HasUpgradeTag(UpgradeTagDefinitions.InitHandymanSetup()) then
      //         exit;
      //     if HandySetup.Get() then begin
      //         UpgradeTag.SetUpgradeTag(UpgradeTagDefinitions.InitHandymanSetup());
      //         exit;
      //     end;
      //     HandySetup.Init();
      //     HandySetup.Insert(true);
      //     UpgradeTag.SetUpgradeTag(UpgradeTagDefinitions.InitHandymanSetup());
      // end;

      local procedure ReplaceObsoleteFieldsInaWF()
      var
          aWFToDoTemplate: Record "aWF - To-do Template";
          Purchheader: Record "Purchase Header";
          UpgradeTagDefinitions: Codeunit HISUpgradeTagDefinition;
          UpgradeTag: Codeunit "Upgrade Tag";
          ToDoTemplateDataTransfer: DataTransfer;
      begin
          if UpgradeTag.HasUpgradeTag(UpgradeTagDefinitions.ReplaceObsoleteFieldsInaWF()) then
              exit;

          ToDoTemplateDataTransfer.SetTables(Database::"aWF - To-do Template", Database::"aWF - To-do Template");
          ToDoTemplateDataTransfer.AddSourceFilter(aWFToDoTemplate.FieldNo("Employee Table ID"), '%1', Database::"Purchase Header");
          ToDoTemplateDataTransfer.AddSourceFilter(aWFToDoTemplate.FieldNo("Employee Field ID"), '%1', Purchheader.FieldNo("KVSPSACreated By"));
          //ToDoTemplateDataTransfer.AddFieldValue(Purchheader.FieldNo(SystemCreatedBy), aWFToDoTemplate.FieldNo("Employee Field ID"));
          ToDoTemplateDataTransfer.AddConstantValue(Purchheader.FieldNo("Assigned User ID"), aWFToDoTemplate.FieldNo("Employee Field ID"));
          ToDoTemplateDataTransfer.CopyFields();

          UpgradeTag.SetUpgradeTag(UpgradeTagDefinitions.ReplaceObsoleteFieldsInaWF());
      end;

      local procedure InitHRFieldsettingSetup()
      var
          HRFieldSettingSetup: Record KVSPSAHRFieldsettingSetup;
          UpgradeTagDefinitions: Codeunit HISUpgradeTagDefinition;
          UpgradeTag: Codeunit "Upgrade Tag";
      begin
          if UpgradeTag.HasUpgradeTag(UpgradeTagDefinitions.InitHRFieldSettingSetup()) then
              exit;
          if not HRFieldSettingSetup.Get() then begin
              HRFieldSettingSetup.Init();
              HRFieldSettingSetup.Insert();
          end;
          UpgradeTag.SetUpgradeTag(UpgradeTagDefinitions.InitHRFieldSettingSetup());
      end;

      local procedure UpdateJobQueue()
      var
          JobQueueEntry: Record "Job Queue Entry";
          UpgradeTagDefinitions: Codeunit HISUpgradeTagDefinition;
          UpgradeTag: Codeunit "Upgrade Tag";
      begin
          if UpgradeTag.HasUpgradeTag(UpgradeTagDefinitions.UpdateJobQueue()) then
              exit;
          JobQueueEntry.SetRange("Object Type to Run", JobQueueEntry."Object Type to Run"::Codeunit);
          JobQueueEntry.SetRange("Object ID to Run", 5056499);
          if JobQueueEntry.FindFirst() then begin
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

          PlanningJob.SetTables(Database::Job, Database::Job);
          PlanningJob.AddSourceFilter(Job.FieldNo("KVSPSAAdv./Paym. Planing Level"), '<>%1', Job."KVSPSAADVAdv.Planning Level"::Job);
          PlanningJob.AddConstantValue(Job."KVSPSAADVAdv.Planning Level"::Job, Job.FieldNo("KVSPSAADVAdv.Planning Level"));
          //PlanningJob.AddConstantValue(job.fieldno("KVSPSAADVAdv.Planning Level"), Job."KVSPSAADVAdv.Planning Level"::Job);
          PlanningJob.CopyFields();
          UpgradeTag.SetUpgradeTag(UpgradeTagDefinitions.UpdateJobs());
      end;

      local procedure UpdateJobStatusLost(): Code[250];
      var
          Job: Record Job;
          UpgradeTagDefinitions: Codeunit HISUpgradeTagDefinition;
          UpgradeTag: Codeunit "Upgrade Tag";
          PlanningJob: DataTransfer;
      begin
          if UpgradeTag.HasUpgradeTag(UpgradeTagDefinitions.UpdateJobStatusLost()) then
              exit;

          PlanningJob.SetTables(Database::Job, Database::Job);
          PlanningJob.AddSourceFilter(Job.FieldNo(Status), '%1', 8);
          PlanningJob.AddConstantValue(Job.Status::Completed, Job.FieldNo(Status));
          PlanningJob.AddConstantValue(true, Job.FieldNo(HISLost));
          PlanningJob.CopyFields();

          UpgradeTag.SetUpgradeTag(UpgradeTagDefinitions.UpdateJobStatusLost());
      end;

      local procedure UpdateReportSelections(): Code[250]
      var

          UpgradeTagDefinitions: Codeunit HISUpgradeTagDefinition;
          UpgradeTag: Codeunit "Upgrade Tag";
          ReportUsage: Enum Microsoft.Foundation.Reporting."Report Selection Usage";

      begin
          if UpgradeTag.HasUpgradeTag(UpgradeTagDefinitions.UpdateReportSelections()) then
              exit;

          UpdateReportSelection(ReportUsage::"VAT Statement", Report::"VAT Statement");
          UpdateReportSelection(ReportUsage::"VAT Statement Schedule", Report::"VAT Statement Schedule");
          UpdateReportSelection(ReportUsage::"Sales VAT Acc. Proof", Report::"G/L - VAT Reconciliation");
          UpdateReportSelection(ReportUsage::Reminder, Report::KVSKBAReminder);
          UpdateReportSelection(ReportUsage::"OPP-Advice", Report::"OPP Payment Advice");
          UpdateReportSelection(ReportUsage::"OPP-Mandate", Report::"OPP SEPA DD Mandate");
          UpdateReportSelection(ReportUsage::"OPP-BalAck_Cust", Report::"OPP Cust Balance Acknowledgt.");
          UpdateReportSelection(ReportUsage::"OPP-BalAck_Vend", Report::"OPP Vend Balance Acknowledgt.");

          UpdateReportSelection(ReportUsage::KVSPSAPostedJobShipment, Report::"KVSPSAPosted Job - Shipment");
          UpdateReportSelection(ReportUsage::KVSPSAJobShipment, Report::"KVSPSAUnposted Job - Shipment");
          UpdateReportSelection(ReportUsage::KVSPSAJobVendorShipment, Report::"KVSPSAUnposted Job - Shipment");
          UpdateReportSelection(ReportUsage::KVSPSAPostedJobVendorShipment, Report::"KVSPSAPosted Job - Shipment");

          UpdateReportSelection(ReportUsage::"S.Quote", Report::KVSKBASalesQuote);
          UpdateReportSelection(ReportUsage::"S.Order", Report::KVSKBAOrderConfirmation);
          UpdateReportSelection(ReportUsage::"S.Invoice", Report::KVSKBASalesInvoice);
          UpdateReportSelection(ReportUsage::"S.Cr.Memo", Report::KVSKBASalesCreditMemo);
          UpdateReportSelection(ReportUsage::"KVSADVS.Adv.Invoice", Report::KVSKBASalesInvoice);
          UpdateReportSelection(ReportUsage::"KVSADVS.Adv.Cl.Cr.Memo", Report::KVSKBASalesInvoice);
          UpdateReportSelection(ReportUsage::"S.Invoice Draft", Report::KVSKBASalesDraftInvoice);
          UpdateReportSelection(ReportUsage::"S.Shipment", Report::KVSKBASalesShipment);
          UpdateReportSelection(ReportUsage::"S.Blanket", Report::KVSKBABlanketSalesOrder);
          UpdateReportSelection(ReportUsage::"S.Arch.Quote", Report::KVSKBAArchivedSalesQuote);
          UpdateReportSelection(ReportUsage::"S.Arch.Order", Report::KVSKBAArchivedSalesOrder);
          UpdateReportSelection(ReportUsage::"S.Return", Report::KVSKBASalesReturnOrderConf);
          UpdateReportSelection(ReportUsage::"S.Ret.Rcpt.", Report::KVSKBASalesReturnReceipt);
          UpdateReportSelection(ReportUsage::"Pro Forma S. Invoice", Report::KVSKBASalesProformainvoice);
          UpdateReportSelection(ReportUsage::"S.Invoice Draft", Report::KVSKBASalesDraftInvoice);
          UpdateReportSelection(ReportUsage::"KVSADVS.Adv.Cr.Memo", Report::KVSKBASalesCreditMemo);

          UpdateReportSelection(ReportUsage::Reminder, Report::KVSKBAReminder);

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

          UpdateReportSelection(ReportUsage::"Prod.Order", Report::"Prod. Order - Job Card");
          UpdateReportSelection(ReportUsage::M1, Report::"Prod. Order - Job Card");
          UpdateReportSelection(ReportUsage::M2, Report::"Prod. Order - Mat. Requisition");
          UpdateReportSelection(ReportUsage::M3, Report::"Prod. Order - Shortage List");

          UpdateReportSelection(ReportUsage::Inv1, Report::KVSKBATransferOrder);
          UpdateReportSelection(ReportUsage::Inv2, Report::KVSKBATransferShipment);
          UpdateReportSelection(ReportUsage::"Phys.Invt.Order", Report::KVSKBATransferOrder);
          UpdateReportSelection(ReportUsage::"Phys.Invt.Rec.", Report::HISHWSUnpPhysInvtRecording);

          // DACH
          UpdateReportSelectionDACH(9, Report::"VAT Statement Germany");
          UpdateReportSelectionDACH(10, Report::"G/L - VAT Reconciliation");
          UpdateReportSelectionDACH(11, Report::"VAT Statement Schedule");

          UpgradeTag.SetUpgradeTag(UpgradeTagDefinitions.UpdateReportSelections());
      end;

      local procedure UpdateReportSelection(ReportUsage: Enum Microsoft.Foundation.Reporting."Report Selection Usage"; ReportID: Integer)
      var
          ReportSelection: Record "Report Selections";
      begin
          // Updates only the first report.
          ReportSelection.SetRange(Usage, ReportUsage);
          if ReportSelection.FindFirst() then begin
              ReportSelection.Validate("Report ID", ReportID);
              ReportSelection.Modify();
          end;
      end;

      local procedure UpdateReportSelectionDACH(ReportUsage: Option; ReportID: Integer)
      var
          ReportSelectionDACH: Record "DACH Report Selections";
      begin
          // Updates only the first report.
          ReportSelectionDACH.SetRange(Usage, ReportUsage);
          if ReportSelectionDACH.FindFirst() then begin
              ReportSelectionDACH.Validate("Report ID", ReportID);
              ReportSelectionDACH.Modify();
          end;
      end;

      local procedure UpdateGLAccountSetup()
      var
          GLSetup: Record "General Ledger Setup";
          UpgradeTagDefinitions: Codeunit HISUpgradeTagDefinition;
          UpgradeTag: Codeunit "Upgrade Tag";
      begin
          if UpgradeTag.HasUpgradeTag(UpgradeTagDefinitions.UpdateGLAccountSetup()) then
              exit;
          GLSetup.Get();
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
          if JobsSetup.Get() then begin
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
          PurchSetup.Get();
          PurchSetup.Validate(KVSKBAExtendedPriceCalculation, PurchSetup.KVSKBAExtendedPriceCalculation::"Ext. Price Calculation");
          PurchSetup.Modify(true);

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
          SalesSetup.Get();
          SalesSetup.Validate(KVSKBAExtendedPriceCalculation, SalesSetup.KVSKBAExtendedPriceCalculation::"Ext. Price Calculation");
          SalesSetup.Modify(true);

          UpgradeTag.SetUpgradeTag(UpgradeTagDefinitions.UpdateSalesSetup());
      end;

      local procedure DeleteEmptyItemPurchasePrices();
      var
  #pragma warning disable AL0432 // OldPriceLogic
          PurchPrice: Record "Purchase Price";
          ExtPurchPrice: Record KVSKBAPurchasePrice;
          UpgradeTagDefinitions: Codeunit HISUpgradeTagDefinition;
          UpgradeTag: Codeunit "Upgrade Tag";

      begin
          if UpgradeTag.HasUpgradeTag(UpgradeTagDefinitions.DeleteEmptyItemPurchasePrices()) then
              exit;
          //      if ConfirmMgt.GetResponseOrDefault('Artikelpreise ohne Artikelnummer löschen?', true) then
          //          exit;
          PurchPrice.SetRange("Item No.", '');
          if not PurchPrice.IsEmpty then
              PurchPrice.DeleteAll();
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
      */
}
