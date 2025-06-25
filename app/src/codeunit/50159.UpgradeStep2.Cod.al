codeunit 50159 HISUpgradeStep2

{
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
            //MigTag.InsertTag('Firmendaten Benutzuererfahrung auf Premium setzen', 'UpdateCompanyInformation', false);
            MigTag.InsertTag('Benutzerrechte Access Control Updaten', 'UpdateAccessControl', true);
            MigTag.InsertTag('Funktionsverwaltung neue Preisfindung aktivieren und Daten migrieren', 'SetFeatureToNewPriceLogic', false);
            MigTag.InsertTag('Neue Preislisten prüfen', 'CheckNewPriceLists', false);
            MigTag.InsertTag('Anzahlungszeilen Typ Verkauf in Zahlungsplan kopieren', 'MovePrepaymentLines', false);
            MigTag.InsertTag('OPPlus aktivieren', 'ActivateContinia', false);
            MigTag.InsertTag('OPPLus Lizenzinformationen Aktionen Module einrichten', 'CreateOPPSetup', false);
            MigTag.InsertTag('Handyman Setup initialisieren', 'InitHandymanSetup', false);
            MigTag.InsertTag('Aufgabenwarteschlangenposten für TempVision', 'CreateJobQueueForTempvision', false);
            MigTag.InsertTag('Aufgabenwarteschlangenposten für aWF', 'UpdateaWFJobQueue', false);
            MigTag.InsertTag('Zuschläge aus EP herausrechnen und aktualisieren', 'UpdateAdditions', false);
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
                    case MigTag.FunctionCall of
                        // - Firmendaten Benutzuererfahrung auf Premium setzen	
                        /*
                        'UpdateCompanyInformation':
                            begin
                                UpdateCompanyInformation();
                                MigTag.UpdateTag(MigTag.FunctionCall, 'Done');
                                Commit();
                            end;
                        */
                        // Benutzerrechte Access Control Updaten
                        'UpdateAccessControl':
                            begin
                                UpdateAccessControl();
                                MigTag.UpdateTag(MigTag.FunctionCall, 'Done');
                                Commit();

                            end;
                        // - Funktionsverwaltung neue Preisfindung aktivieren und Daten migrieren
                        'SetFeatureToNewPriceLogic':
                            begin
                                SetFeatureToNewPriceLogic();
                                MigTag.UpdateTag(MigTag.FunctionCall, 'Done');
                                Commit();

                            end;
                        // - Neue Preislisten prüfen
                        'CheckNewPriceLists':
                            begin
                                CheckNewPriceLists();
                                MigTag.UpdateTag(MigTag.FunctionCall, 'Done');
                                Commit();

                            end;
                        // Anzahlungszeilen Typ Verkauf in Zahlungsplan kopieren
                        'MovePrepaymentLines':
                            begin
                                MovePrepaymentLines();
                                MigTag.UpdateTag(MigTag.FunctionCall, 'Done');
                                Commit();
                            end;
                        // - OPPlus aktivieren
                        'ActivateContinia':
                            begin
                                ActivateContinia();
                                MigTag.UpdateTag(MigTag.FunctionCall, 'Done');
                                Commit();

                            end;
                        // - OPPLus Lizenzinformationen Aktionen Module einrichten
                        'CreateOPPSetup':
                            begin
                                CreateOPPSetup();
                                MigTag.UpdateTag(MigTag.FunctionCall, 'Done');
                                Commit();

                            end;
                        // Handyman Setup initialisieren
                        'InitHandymanSetup':
                            begin
                                InitHandymanSetup();
                                MigTag.UpdateTag(MigTag.FunctionCall, 'Done');
                                Commit();

                            end;
                        // - Aufgabenwarteschlangenposten für TempVision
                        'CreateJobQueueForTempvision':
                            begin
                                CreateJobQueueForTempvision();
                                MigTag.UpdateTag(MigTag.FunctionCall, 'Done');
                                Commit();

                            end;
                        // - Aufgabenwarteschlangenposten für aWF
                        'UpdateaWFJobQueue':
                            begin
                                UpdateaWFJobQueue();
                                MigTag.UpdateTag(MigTag.FunctionCall, 'Done');
                                Commit();

                            end;
                        // - Zuschläge aus EP herausrechnen und aktualisieren
                        'UpdateAdditions':
                            begin
                                UpdateAdditions();
                                MigTag.UpdateTag(MigTag.FunctionCall, 'Done');
                                Commit();

                            end;

                    end; //case

                until MigTag.Next() = 0;


        end;

        if GuiAllowed then
            Message('Skript beendet');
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

        if not MyAccessControl.Get(AccessControl."User Security ID", AccessControl."Role ID", AccessControl."Company Name", PermissionSetLookupRecord.Scope, PermissionSetLookupRecord."App ID") then
            AccessControl.Rename(AccessControl."User Security ID", AccessControl."Role ID", AccessControl."Company Name", PermissionSetLookupRecord.Scope, PermissionSetLookupRecord."App ID");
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
            if not Codeunit.Run(Codeunit::"Addition Correction") then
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

    /*
    local procedure UpdateCompanyInformation()
    var
        TempAppAreaSetup: Record "Application Area Setup" temporary;
        CompInf: Record "Company Information";
        ApplicationAreaMgmtFacade: Codeunit "Application Area Mgmt. Facade";
        ConfirmMgt: Codeunit "Confirm Management";
        Experience: Text;
    begin
        if not ConfirmMgt.GetResponseOrDefault('Möchten Sie in den Firmendaten die Benutzererfahrung ändern?', false) then
            exit;
            //ApplicationAreaMgmtFacade.GetExperienceTierCurrentCompany(Experience);
            //ApplicationAreaMgmtFacade.LookupExperienceTier(Experience);
            if not ApplicationAreaMgmtFacade.IsPremiumExperienceEnabled() then begin
                ApplicationAreaMgmtFacade.GetPremiumExperienceAppAreas(TempAppAreaSetup);
                if TempAppAreaSetup.FindFirst() then
                    if ConfirmMgt.GetResponseOrDefault(StrSubstNo('%1?',TempAppAreaSetup.))
                ApplicationAreaMgmtFacade.SaveExperienceTierCurrentCompany('Premium');
            end;
    end;
*/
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
