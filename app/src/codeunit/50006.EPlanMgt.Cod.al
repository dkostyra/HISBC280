codeunit 50006 "HISEPlan Mgt"
{
    trigger OnRun()
    begin
        //CreateEplanItemXMLFile;
        //ImportEPlanItemXMLFile('');
        ImportEPlanItemBOMFile('');
    end;

    var
        ConfTemplHeader: Record "Config. Template Header";
        rEPlanBOM: Record "HISEPlan BOM Import";
        rEPlan: Record "HISEPlan Item Im-/Export";
        ConfTemplMgt: Codeunit "Config. Template Management";
        bLastMapWasFound: Boolean;
        GlobalTreat: Boolean;
        CurrGroupAmount: Decimal;
        f: Dialog;
        CurrAttrib: Integer;
        GlobalEntryNo: Integer;
        NextEplanNo: Integer;
        BOMCretedTxt: Label 'BOM %1 created.';
        BOMExportTxt: Label 'BOM %1 exported.';
        BOMImportTxt: Label 'BOM %1 imported.';
        ItemCreatedTxt: Label 'Item %1 created.';
        ItemExportTxt: Label 'Item %1 exported.';
        ItemImportTxt: Label 'Item %1 imported.';
        CurrBOMElementName: Text;
        CurrFileName: Text[250];
        CurrGroupName: Text[250];
        CurrMainName: Text[250];

    procedure BuildChangedEPlanItemXMLFile(pFileName: Text[250])
    var
        rEplanImEx: Record "HISEPlan Item Im-/Export";
        rLog: Record "HISEPlan Log";
        rItem: Record Item;
        rItemTrans: Record "Item Translation";
        rVendor: Record Vendor;
        ExportBeginDate: Date;
    begin
        rEplanImEx.SetRange(Direction, rEplanImEx.Direction::Export);
        rEplanImEx.DeleteAll();
        rEplanImEx.Reset();
        if rEplanImEx.FindLast() then
            NextEplanNo := rEplanImEx."Entry No." + 1
        else
            NextEplanNo := 1;

        rItem.Reset();
        rItem.SetFilter("HISEPlan No.", '<>%1', '');

        if rItem.FindSet() then
            repeat
                rLog.SetRange(Type, rLog.Type::ItemExport);
                if rLog.FindLast() then
                    ExportBeginDate := rLog."Log Date"
                else
                    ExportBeginDate := 0D;

                if rItem."Last Date Modified" >= ExportBeginDate then begin
                    rEplanImEx.Init();
                    rEplanImEx."Entry No." := NextEplanNo;
                    NextEplanNo += 1;
                    rEplanImEx."EPlan No." := rItem."HISEPlan No.";
                    rEplanImEx."Item No." := rItem."No.";
                    rEplanImEx."Vendor Item No." := rItem."Vendor Item No.";
                    rEplanImEx."EPlan Description" := rItem.Description;
                    rEplanImEx."Eplan Description 2" := rItem."Description 2";
                    rEplanImEx."Description 2" := rItem."Description 2";
                    rItemTrans.Reset();
                    rItemTrans.SetRange("Item No.", rItem."No.");
                    rItemTrans.SetRange("Language Code", 'ENU');
                    if rItemTrans.FindFirst() then begin
                        rEplanImEx."EPlan Description ENU" := rItemTrans.Description;
                        rEplanImEx."Eplan Description 2 ENU" := rItemTrans."Description 2";
                    end;
                    rEplanImEx."Vendor Short" := rItem."Vendor No.";
                    if rVendor.Get(rItem."Vendor No.") then
                        rEplanImEx.Vendor := rVendor.Name;
                    rEplanImEx."Unit of Measure" := rItem."Base Unit of Measure";
                    rEplanImEx.Blocked := rItem.Blocked;
                    rEplanImEx.Direction := rEplanImEx.Direction::Export;
                    rEplanImEx.Insert(true);
                end;
            until rItem.Next() = 0;
    end;

    procedure CheckBOM(CheckTreated: Boolean)
    begin
        rEPlanBOM.Reset();
        DeleteLog(1);
        rEPlanBOM.SetRange(Direction, rEPlan.Direction::Import);
        if GuiAllowed then
            f.Open('Import Prüfung ############################1#');
        if rEPlanBOM.FindSet(true) then
            repeat
                GlobalEntryNo := rEPlanBOM."Entry No.";
                if (not rEPlanBOM.Treated) or (CheckTreated) then begin
                    CheckBOMforLine(rEPlanBOM);
                    rEPlanBOM.Modify();
                    if GuiAllowed then
                        f.Update(1, rEPlanBOM.ErpNumber);
                end;
            until rEPlanBOM.Next() = 0;
        if GuiAllowed then
            f.Close();
    end;

    procedure CheckBOMforLine(var EPlanBOMImport: Record "HISEPlan BOM Import"): Decimal
    var
        Item: Record Item;
        Job: Record Job;
        KVSPSAJobBudgetLine: Record "KVSPSA Job Budget Line";
        KVSPSAJobPSPline: Record KVSPSAJobPSPLine;
        QtyAvail: Decimal;
        JobNotFoundTxt: Label 'Job %1 not found';
        WorkPackageNotFoundTxt: Label 'Work Package %1 of Job %2 not found';
        ItemNotFoundTxt: Label 'Item %1 (%2) was not found';
    begin
        DeleteBOMLineLog(EPlanBOMImport);
        EPlanBOMImport.SetRange(Direction, rEPlan.Direction::Import);
        GlobalEntryNo := EPlanBOMImport."Entry No.";
        if EPlanBOMImport.Treated then
            exit;

        if not Job.Get(EPlanBOMImport.ExternalMainName) then
            InsertLog(
                Enum::HISEPlanLogType::error,
                CopyStr('!' + EPlanBOMImport.ExternalMainName, 1, 250),
                CurrFileName,
                0,
                EPlanBOMImport.ExternalMainName,
                StrSubstNo(JobNotFoundTxt, EPlanBOMImport.ExternalMainName),
                true)
        else begin
#pragma warning disable AA0139        
            EPlanBOMImport."Work Package Mapped" := MapBOMImportValue(EPlanBOMImport."Work Package Code", EPlanBOMImport.FieldNo("Work Package Code"));
            EPlanBOMImport.Modify();
#pragma warning restore AA0139                
            KVSPSAJobPSPline.SetRange("Job No.", EPlanBOMImport.ExternalMainName);
            KVSPSAJobPSPline.SetRange(Type, KVSPSAJobPSPline.Type::"Work Package");
            KVSPSAJobPSPline.SetRange("No.", EPlanBOMImport."Work Package Mapped");
            if not KVSPSAJobPSPline.FindLast() then
                InsertLog(Enum::HISEPlanLogType::error, EPlanBOMImport.ExternalMainName, CurrFileName, 0, EPlanBOMImport.ExternalMainName,
                  StrSubstNo(WorkPackageNotFoundTxt, EPlanBOMImport."Work Package Mapped", EPlanBOMImport.ExternalMainName), true)
            else begin
                EPlanBOMImport."PSP RecordID" := KVSPSAJobPSPline.RecordId;
                if EPlanBOMImport.ErpNumber = '' then
                    InsertLog(Enum::HISEPlanLogType::error, EPlanBOMImport.ExternalMainName, CurrFileName, 0, EPlanBOMImport.ExternalMainName,
                      CopyStr(StrSubstNo(ItemNotFoundTxt, EPlanBOMImport.ErpNumber, EPlanBOMImport.PartNumber), 1, 250), true)
                else
                    if not Item.Get(EPlanBOMImport.ErpNumber) then
                        InsertLog(Enum::HISEPlanLogType::error, EPlanBOMImport.ExternalMainName, CurrFileName, 0, EPlanBOMImport.ExternalMainName,
                          CopyStr(StrSubstNo(ItemNotFoundTxt, EPlanBOMImport.ErpNumber, EPlanBOMImport.PartNumber), 1, 250), true)
                    else
                        EPlanBOMImport."Item Description" := Item.Description;
                QtyAvail := 0;
                KVSPSAJobBudgetLine.SetRange("Job No.", KVSPSAJobPSPline."Job No.");
                KVSPSAJobBudgetLine.SetRange("Job Budget Name", KVSPSAJobPSPline."Job Budget Name");
                KVSPSAJobBudgetLine.SetRange("Version No.", KVSPSAJobPSPline."Version No.");
                KVSPSAJobBudgetLine.SetRange("PSP Line No.", KVSPSAJobPSPline."Line No.");
                KVSPSAJobBudgetLine.SetRange(Type, KVSPSAJobBudgetLine.Type::Item);
                KVSPSAJobBudgetLine.SetRange("No.", EPlanBOMImport.ErpNumber);
                KVSPSAJobBudgetLine.SetRange("Variant Code", EPlanBOMImport."Variant Code");
                if KVSPSAJobBudgetLine.FindSet() then
                    repeat
                        KVSPSAJobBudgetLine.CalcFields(Quantity);
                        QtyAvail += KVSPSAJobBudgetLine.Quantity;
                    until KVSPSAJobBudgetLine.Next() = 0;
                EPlanBOMImport."Qty. Available" := QtyAvail;
                EPlanBOMImport."Total Group Quantity" := EPlanBOMImport.Amount * EPlanBOMImport."Group Amount";
                //pEplanBOM."Take Over Qty." := pEplanBOM.Amount - QtyAvail;
                EPlanBOMImport."Take Over Qty." := EPlanBOMImport."Total Group Quantity" - QtyAvail;
                if EPlanBOMImport."Take Over Qty." < 0 then
                    EPlanBOMImport."Take Over Qty." := 0;
                EPlanBOMImport.Modify();
                CheckBOMShipTo(EPlanBOMImport);
            end;
        end;
    end;

    procedure CheckItems()
    var
        rItem: Record Item;
        ImportCheckTxt: Label 'Checking Import ###########################1#';
    begin
        rEPlan.Reset();
        DeleteLog(0);
        rEPlan.SetRange(Direction, rEPlan.Direction::Import);
        if GuiAllowed then
            f.Open(ImportCheckTxt);
        if rEPlan.FindSet(true) then
            repeat
                CheckItemsForLine(rEPlan);
                if GuiAllowed then
                    f.Update(1, rItem."No.");
                rEPlan.Modify();
            until rEPlan.Next() = 0;
        if GuiAllowed then
            f.Close();
    end;

    procedure CheckItemsForLine(var pEplan: Record "HISEPlan Item Im-/Export")
    var
        rItem: Record Item;
        rManufacturer: Record Manufacturer;
        rUnitOfMeasure: Record "Unit of Measure";
        rVendor: Record Vendor;
        bCreateItem: Boolean;
        bUpdateItem: Boolean;
        CurrValue: Text[250];
        ItemNotFoundTxt: Label 'Item %1 (%2) was not found';
        ItemUoMNotFoundTxt: Label 'Unit of Measure %1 was not found';
        VendorNotFoundTxt: Label 'Vendor %1 not found';
        ManufacturerCreatedTxt: Label 'Manufacturer %1 was created';
        ItemNoNotMatchTxt: Label 'ERP Item No. %1 does not match';
        ItemDescr2ChangeTxt: Label 'Description 2 will be changed to %1';
        ItemUoMChangeTxt: Label 'Item Unit of Measure will be changed from %1 to %2';
    begin
        DeleteItemLineLog(pEplan);
        GlobalEntryNo := pEplan."Entry No.";
        if pEplan.Treated = false then begin
            bCreateItem := false;
            bUpdateItem := false;
            if pEplan."Item No." = '' then begin
                rItem.SetRange("HISEPlan No.", pEplan."EPlan No.");
                if not rItem.FindFirst() then
                    bCreateItem := true
                else
                    bUpdateItem := true;
            end else
                if not rItem.Get(pEplan."Item No.") then begin
                    InsertLog(Enum::HISEPlanLogType::error, rItem."No.", CurrFileName, 0, pEplan."EPlan No.",
                      CopyStr(StrSubstNo(ItemNotFoundTxt, rItem."No.", pEplan."EPlan No."), 1, 250), false);
                    bUpdateItem := false;
                    bCreateItem := false;
                end else
                    bUpdateItem := true;

            if bCreateItem then begin
                ConfTemplHeader.Get('A_EPLAN');
                CurrValue := MapImportValue(pEplan."Unit of Measure", pEplan.FieldNo("Unit of Measure"));
                if not rUnitOfMeasure.Get(CopyStr(UpperCase(CurrValue), 1, 10)) then
                    InsertLog(Enum::HISEPlanLogType::error, rItem."No.", CurrFileName, 0, pEplan."EPlan No.",
                      CopyStr(StrSubstNo(ItemUoMNotFoundTxt, CurrValue), 1, 250), false);
                CurrValue := MapImportValue(pEplan."Vendor Short", pEplan.FieldNo("Vendor Short"));
                CurrValue := CopyStr(CurrValue, 1, 10);
                if bLastMapWasFound then begin
                    if not rVendor.Get(CurrValue) then
                        InsertLog(
                            Enum::HISEPlanLogType::error, rItem."No.", CurrFileName, 0, pEplan."EPlan No.",
                            StrSubstNo(VendorNotFoundTxt, CurrValue), false)
                    else
                        if pEplan."Vendor Short" <> '' then begin
                            CurrValue := CopyStr(pEplan."Vendor Short", 1, 10);
                            if not rManufacturer.Get(CurrValue) then begin
                                rManufacturer.Init();
                                rManufacturer.Code := CopyStr(CurrValue, 1, 10);
                                rManufacturer.Name := CopyStr(pEplan.Vendor, 1, 50);
                                rManufacturer.Insert();
                                InsertLog(
                                    Enum::HISEPlanLogType::ItemImport, rItem."No.", CurrFileName, 0, pEplan."EPlan No.",
                                    StrSubstNo(ManufacturerCreatedTxt, CurrValue), false);
                            end;
                        end;
                end else
                    if not rVendor.Get(CurrValue) then
                        InsertLog(
                            Enum::HISEPlanLogType::error, rItem."No.", CurrFileName, 0, pEplan."EPlan No.",
                            StrSubstNo(VendorNotFoundTxt, CurrValue), false)
            end;
            if bUpdateItem then begin
                // update Item
                // Check Item no.
                if pEplan."Item No." <> '' then
                    if rItem."No." <> pEplan."Item No." then
                        InsertLog(Enum::HISEPlanLogType::error, rItem."No.", CurrFileName, 0, pEplan."EPlan No.",
                          CopyStr(StrSubstNo(ItemNoNotMatchTxt, pEplan."Item No."), 1, 250), false);
                // Check Description 2
                if ((rItem."Description 2" <> '') and (rItem."Description 2" <> CopyStr(pEplan."Description 2", 1, 50))) then
                    InsertLog(Enum::HISEPlanLogType::ItemImport, rItem."No.", CurrFileName, 0, pEplan."EPlan No.",
                      CopyStr(StrSubstNo(ItemDescr2ChangeTxt, CurrValue), 1, 250), false);

                // Check Base UOM
                CurrValue := MapImportValue(pEplan."Unit of Measure", pEplan.FieldNo("Unit of Measure"));
                if rItem."Base Unit of Measure" = '' then
                    if not rUnitOfMeasure.Get(CopyStr(UpperCase(CurrValue), 1, 10)) then
                        InsertLog(Enum::HISEPlanLogType::error, rItem."No.", CurrFileName, 0, pEplan."EPlan No.",
                          CopyStr(StrSubstNo(ItemUoMNotFoundTxt, CurrValue), 1, 250), false)
                    else
                        if CurrValue <> '' then
                            if (rItem."Base Unit of Measure" <> '') and (CurrValue <> rItem."Base Unit of Measure") then
                                InsertLog(Enum::HISEPlanLogType::ItemImport, rItem."No.", CurrFileName, 0, pEplan."EPlan No.",
                                  CopyStr(StrSubstNo(ItemUoMChangeTxt, rItem."Base Unit of Measure", CurrValue), 1, 250), false);

                // Check Vendor
                CurrValue := MapImportValue(pEplan."Vendor Short", pEplan.FieldNo("Vendor Short"));
                if rItem."Vendor No." = '' then
                    if bLastMapWasFound then
                        if not rVendor.Get(CurrValue) then
                            InsertLog(Enum::HISEPlanLogType::error, rItem."No.", CurrFileName, 0, pEplan."EPlan No.",
                              CopyStr(StrSubstNo(VendorNotFoundTxt, CurrValue), 1, 250), false);

                if pEplan."Vendor Short" <> '' then begin
                    CurrValue := CopyStr(pEplan."Vendor Short", 1, 10);
                    if not rManufacturer.Get(CurrValue) then begin
                        rManufacturer.Init();
                        rManufacturer.Code := CopyStr(CurrValue, 1, 10);
                        rManufacturer.Name := CopyStr(MapImportValue(pEplan.Vendor, pEplan.FieldNo(Vendor)), 1, 50);
                        rManufacturer.Insert();
                        InsertLog(Enum::HISEPlanLogType::ItemImport, rItem."No.", CurrFileName, 0, pEplan."EPlan No.",
                          CopyStr(StrSubstNo(ManufacturerCreatedTxt, CurrValue), 1, 250), false);
                    end;
                end;

                pEplan."Item No." := rItem."No.";
            end;
        end;
    end;

    procedure CreateBOM()
    var
        JobBudgetEntryLoc: Record "KVSPSA Job Budget Entry";
        rBudgetLine: Record "KVSPSA Job Budget Line";
        rPSPLine: Record KVSPSAJobPSPLine;
        RecRef: RecordRef;
        bCreateItem: Boolean;
        bUpdateItem: Boolean;
        qty: Decimal;
        NextLineNo: Integer;
        NextNoLoc: Integer;
        ImportProcessingTxt: Label 'Processing Import ###############################1#';
        JobBudgetUpdateTxt: Label 'Job Budget To-Do No. %1 updated';
        PSPLineNotFoundTxt: Label 'PSP-Line of Job %1 with Work Package %2 was not found';
    begin
        DeleteLog(1);
        rEPlanBOM.Reset();
        rEPlanBOM.SetRange(Treated, false);
        rEPlanBOM.SetRange(Direction, rEPlan.Direction::Import);
        if GuiAllowed then
            f.Open(ImportProcessingTxt);
        if rEPlanBOM.FindSet(true) then
            repeat
                GlobalTreat := true;
                GlobalEntryNo := rEPlanBOM."Entry No.";
                rEPlan.CalcFields("No. of Errors");

                if (rEPlanBOM.Treated = false) and (rEPlanBOM."No. of Errors" = 0) then
                    if RecRef.Get(rEPlanBOM."PSP RecordID") then begin
                        rPSPLine.SetPosition(RecRef.GetPosition());
                        bCreateItem := false;
                        bUpdateItem := false;
                        rBudgetLine.Reset();
                        rBudgetLine.SetRange("Job No.", rPSPLine."Job No.");
                        rBudgetLine.SetRange("Job Budget Name", rPSPLine."Job Budget Name");
                        rBudgetLine.SetRange("Version No.", rPSPLine."Version No.");
                        rBudgetLine.SetRange("PSP Line No.", rPSPLine."Line No.");
                        rBudgetLine.SetRange(Type, rBudgetLine.Type::Item);
                        rBudgetLine.SetRange("No.", rEPlanBOM.ErpNumber);
                        rBudgetLine.SetRange("Variant Code", rEPlanBOM."Variant Code");
                        rBudgetLine.SetRange("HISShip-to Customer No.", rEPlanBOM."Ship-to Customer No.");
                        rBudgetLine.SetRange("HISShip-to Customer Address", rEPlanBOM."Ship-to Customer Address");
                        rBudgetLine.SetRange("HISShip-to Vendor No.", rEPlanBOM."Ship-to Vendor No.");
                        rBudgetLine.SetRange("HISShip-to Vendor Address", rEPlanBOM."Ship-to Vendor Address");
                        rBudgetLine.SetRange("HISShip-to Job Address", rEPlanBOM."Ship-to Job Address");
                        if not rBudgetLine.FindLast() then
                            bCreateItem := true
                        else
                            bUpdateItem := true;

                        if bUpdateItem then
                            if (rBudgetLine."HISShip-to Customer No." <> rEPlanBOM."Ship-to Customer No.") or
                               (rBudgetLine."HISShip-to Customer Address" <> rEPlanBOM."Ship-to Customer Address") or
                               (rBudgetLine."HISShip-to Vendor No." <> rEPlanBOM."Ship-to Vendor No.") or
                               (rBudgetLine."HISShip-to Vendor Address" <> rEPlanBOM."Ship-to Vendor Address") or
                               (rBudgetLine."HISShip-to Job Address" <> rEPlanBOM."Ship-to Job Address") or
                               (rBudgetLine."Variant Code" <> rEPlanBOM."Variant Code")
                              then begin
                                bUpdateItem := false;
                                bCreateItem := true;
                            end;

                        if bUpdateItem then begin
                            JobBudgetEntryLoc.Reset();
                            Clear(JobBudgetEntryLoc);

                            JobBudgetEntryLoc.SetRange("Job No.", rBudgetLine."Job No.");
                            JobBudgetEntryLoc.SetRange("Job Budget Name", rBudgetLine."Job Budget Name");
                            JobBudgetEntryLoc.SetRange("Version No.", rBudgetLine."Version No.");
                            JobBudgetEntryLoc.SetRange("PSP Line No.", rBudgetLine."PSP Line No.");
                            JobBudgetEntryLoc.SetRange(Type, rBudgetLine.Type::Item);
                            JobBudgetEntryLoc.SetRange("No.", rEPlanBOM.ErpNumber);
                            JobBudgetEntryLoc.SetRange("Variant Code", rEPlanBOM."Variant Code");
                            qty := 0;
                            if JobBudgetEntryLoc.FindSet() then
                                repeat
                                    qty += JobBudgetEntryLoc."Quantity (Base)";
                                until JobBudgetEntryLoc.Next() = 0
                            else
                                qty := 0;

                            if (rEPlanBOM."Take Over Qty." <> qty) and (rEPlanBOM."Take Over Qty." > 0) then begin
                                JobBudgetEntryLoc.Reset();
                                Clear(JobBudgetEntryLoc);
                                if JobBudgetEntryLoc.Find('+') then
                                    NextNoLoc := JobBudgetEntryLoc."Entry No." + 1
                                else
                                    NextNoLoc := 1;

                                JobBudgetEntryLoc.Init();
                                JobBudgetEntryLoc."Entry No." := NextNoLoc;
                                JobBudgetEntryLoc."Job No." := rBudgetLine."Job No.";
                                JobBudgetEntryLoc."Job Budget Name" := rBudgetLine."Job Budget Name";
                                JobBudgetEntryLoc."Version No." := rBudgetLine."Version No.";
                                JobBudgetEntryLoc."PSP Line No." := rBudgetLine."PSP Line No.";
                                JobBudgetEntryLoc."Line No." := rBudgetLine."Line No.";
                                JobBudgetEntryLoc."PSP Status" := rBudgetLine.PSPLineStatus;
                                JobBudgetEntryLoc.Type := JobBudgetEntryLoc.Type::Item;
                                JobBudgetEntryLoc."No." := CopyStr(rEPlanBOM.ErpNumber, 1, 20);
                                JobBudgetEntryLoc."Variant Code" := rEPlanBOM."Variant Code";
                                JobBudgetEntryLoc.Date := WorkDate();
                                JobBudgetEntryLoc.Validate(Quantity, rEPlanBOM."Take Over Qty.");
                                JobBudgetEntryLoc.Insert(true);
                                rBudgetLine.SetRecFilter();
                                rBudgetLine.FindLast();
                                rBudgetLine.Validate("Progress %");
                                rBudgetLine.Modify();
                            end;
                        end;

                        if bCreateItem then begin
                            rBudgetLine.Reset();
                            rBudgetLine.SetRange("Job No.", rPSPLine."Job No.");
                            rBudgetLine.SetRange("Job Budget Name", rPSPLine."Job Budget Name");
                            rBudgetLine.SetRange("Version No.", rPSPLine."Version No.");
                            rBudgetLine.SetRange("PSP Line No.", rPSPLine."Line No.");
                            if rBudgetLine.FindLast() then
                                NextLineNo := rBudgetLine."Line No." + 10000
                            else
                                NextLineNo := 10000;
                            rBudgetLine.Init();
                            rBudgetLine.Validate("Job No.", rPSPLine."Job No.");
                            rBudgetLine.Validate("Job Budget Name", rPSPLine."Job Budget Name");
                            rBudgetLine.Validate("Version No.", rPSPLine."Version No.");
                            rBudgetLine.Validate("Line No.", NextLineNo);
                            rBudgetLine.Validate("PSP Line No.", rPSPLine."Line No.");
                            rBudgetLine."HISEPlan Import" := true;
                            rBudgetLine.Insert(true);
                            rBudgetLine.Validate(Type, rBudgetLine.Type::Item);
                            rBudgetLine.Validate("No.", rEPlanBOM.ErpNumber);
                            if rEPlanBOM."Variant Code" <> '' then
                                rBudgetLine.Validate("Variant Code", rEPlanBOM."Variant Code");
                            if rEPlanBOM."Starting Date" = 0D then
                                rBudgetLine.Validate("Starting Date", rPSPLine."Starting Date")
                            else
                                rBudgetLine.Validate("Starting Date", rEPlanBOM."Starting Date");
                            rBudgetLine."HISShip-to Customer No." := rEPlanBOM."Ship-to Customer No.";
                            rBudgetLine."HISShip-to Customer Address" := rEPlanBOM."Ship-to Customer Address";
                            rBudgetLine."HISShip-to Vendor No." := rEPlanBOM."Ship-to Vendor No.";
                            rBudgetLine."HISShip-to Vendor Address" := rEPlanBOM."Ship-to Vendor Address";
                            rBudgetLine."HISShip-to Job Address" := rEPlanBOM."Ship-to Job Address";
                            if rEplanBom."Requested Receipt Date" <> 0D then
                                rBudgetLine.Validate("HISRequested Receipt Date", rEplanBom."Requested Receipt Date");
                            rBudgetLine.Modify(true);

                            JobBudgetEntryLoc.Reset();
                            Clear(JobBudgetEntryLoc);

                            if JobBudgetEntryLoc.Find('+') then
                                NextNoLoc := JobBudgetEntryLoc."Entry No." + 1
                            else
                                NextNoLoc := 1;

                            JobBudgetEntryLoc.Init();
                            JobBudgetEntryLoc."Entry No." := NextNoLoc;
                            JobBudgetEntryLoc."Job No." := rBudgetLine."Job No.";
                            JobBudgetEntryLoc."Job Budget Name" := rBudgetLine."Job Budget Name";
                            JobBudgetEntryLoc."Version No." := rBudgetLine."Version No.";
                            JobBudgetEntryLoc."PSP Line No." := rBudgetLine."PSP Line No.";
                            JobBudgetEntryLoc."Line No." := rBudgetLine."Line No.";
                            JobBudgetEntryLoc."PSP Status" := rBudgetLine.PSPLineStatus;
                            JobBudgetEntryLoc.Date := WorkDate();
                            JobBudgetEntryLoc.Type := JobBudgetEntryLoc.Type::Item;
                            JobBudgetEntryLoc."No." := CopyStr(rEPlanBOM.ErpNumber, 1, 20);
                            JobBudgetEntryLoc."Variant Code" := rEPlanBOM."Variant Code";
                            JobBudgetEntryLoc.Validate(Quantity, rEPlanBOM."Take Over Qty.");
                            JobBudgetEntryLoc.Insert(true);
                            rBudgetLine.SetRecFilter();
                            rBudgetLine.FindLast();
                            rBudgetLine.Validate("Progress %");
                            rBudgetLine.Modify();
                        end;
                        rEPlanBOM.Treated := true;
                        rEPlanBOM.Modify();
                        InsertLog(Enum::HISEPlanLogType::BOMModified, rEPlanBOM.ExternalMainName, CopyStr(CurrFileName, 1, 250), 0, rEPlanBOM.ExternalMainName, StrSubstNo(JobBudgetUpdateTxt, rBudgetLine."To-Do No."), true);
                    end else
                        InsertLog(Enum::HISEPlanLogType::error, rEPlanBOM.ExternalMainName, CurrFileName, 0, rEPlanBOM.ExternalMainName,
                            CopyStr(StrSubstNo(PSPLineNotFoundTxt, rEPlanBOM.ExternalMainName, rEPlanBOM."Work Package Code"), 1, 250), true);
            until rEPlanBOM.Next() = 0;
        if GuiAllowed then
            f.Close();
    end;

    procedure CreateEplanItemXMLFile()
    begin
        BuildEPlanItemXMLFile();
    end;

    procedure CreateItems()
    var
        rItem: Record Item;
        rUnitOfMeasure: Record "Unit of Measure";
        rVendor: Record Vendor;
        RecRef: RecordRef;
        bCreateItem: Boolean;
        bUpdateItem: Boolean;
        CurrValue: Text[250];
        ItemNotFoundTxt: Label 'Item %1 (%2) was not found';
        ItemUoMNotFoundTxt: Label 'Unit of Measure %1 was not found';
        VendorNotFoundTxt: Label 'Vendor %1 not found';
        ImportProcessingTxt: Label 'Processing Import #############################1#';
    begin
        DeleteLog(0);
        rEPlan.Reset();
        rEPlan.SetRange(Treated, false);
        rEPlan.SetRange(Direction, rEPlan.Direction::Import);
        if GuiAllowed then
            f.Open(ImportProcessingTxt);
        if rEPlan.FindSet(true) then
            repeat
                GlobalTreat := true;
                GlobalEntryNo := rEPlan."Entry No.";
                rEPlan.CalcFields("No. of Errors");
                if (rEPlan.Treated = false) then begin
                    bCreateItem := false;
                    bUpdateItem := false;
                    if rEPlan."Item No." = '' then begin
                        rItem.SetRange("HISEPlan No.", rEPlan."EPlan No.");
                        if not rItem.FindFirst() then
                            bCreateItem := true
                        else
                            bUpdateItem := true;
                    end else
                        if not rItem.Get(rEPlan."Item No.") then begin
                            InsertLog(Enum::HISEPlanLogType::error, rItem."No.", CurrFileName, 0, rEPlan."EPlan No.",
                              CopyStr(StrSubstNo(ItemNotFoundTxt, rItem."No.", rEPlan."EPlan No."), 1, 250), false);
                            bUpdateItem := false;
                            bCreateItem := false;
                        end else
                            bUpdateItem := true;

                    if bCreateItem then begin
                        ConfTemplHeader.Get('A_EPLAN');
                        rItem.Init();
                        rItem."No." := '';
                        rItem.Insert(true);
                        rItem."HISEPlan No." := CopyStr(rEPlan."EPlan No.", 1, MaxStrLen(rItem."HISEPlan No."));
                        rItem.Description := CopyStr(rEPlan."EPlan Description", 1, 50);
                        rItem."Description 2" := CopyStr(rEPlan."Eplan Description 2", 1, 50);
                        rItem."Manufacturer Code" := CopyStr(rEPlan."Vendor Short", 1, MaxStrLen(rItem."Manufacturer Code"));
                        rItem."HISEPlan Manufacturer Item No." := CopyStr(rEPlan."Vendor Item No.", 1, MaxStrLen(rItem."HISEPlan Manufacturer Item No."));
                        // UOM
                        CurrValue := UpperCase(MapImportValue(rEPlan."Unit of Measure", rEPlan.FieldNo("Unit of Measure")));
                        if not rUnitOfMeasure.Get(CopyStr(CurrValue, 1, 10)) then begin
                            if not rEPlan."Ignore Error" then
                                InsertLog(Enum::HISEPlanLogType::error, rItem."No.", CurrFileName, 0, rEPlan."EPlan No.",
                                  CopyStr(StrSubstNo(ItemUoMNotFoundTxt, CurrValue), 1, 250), false)
                        end else
                            rItem.Validate("Base Unit of Measure", CurrValue);
                        // Vendor
                        CurrValue := MapImportValue(rEPlan."Vendor Short", rEPlan.FieldNo("Vendor Short"));
                        if bLastMapWasFound then
                            if not rVendor.Get(CurrValue) then begin
                                if not rEPlan."Ignore Error" then
                                    InsertLog(Enum::HISEPlanLogType::error, rItem."No.", CurrFileName, 0, rEPlan."EPlan No.",
                                      CopyStr(StrSubstNo(VendorNotFoundTxt, CurrValue), 1, 250), false)
                            end else
                                rItem.Validate("Vendor No.", CurrValue);

                        rItem.Validate("Vendor Item No.", CopyStr(rEPlan."Vendor Item No.", 1, MaxStrLen(rItem."Vendor Item No.")));
                        rItem.Blocked := rEPlan.Blocked;
                        rItem.Modify(true);
                        ImportItemTranslation(rItem."No.", Copystr(rEPlan."EPlan Description ENU", 1, 80), copystr(rEPlan."Eplan Description 2 ENU", 1, 80));
                        RecRef.Get(rItem.RecordId);
                        ConfTemplMgt.UpdateRecord(ConfTemplHeader, RecRef);
                        RecRef.Modify();
                        rEPlan."Item No." := rItem."No.";
                        rEPlan.Treated := GlobalTreat;
                        rEPlan.Modify();
                        if GlobalTreat then
                            InsertLog(Enum::HISEPlanLogType::ItemCreated, rItem."No.", CopyStr(CurrFileName, 1, 250), 0, rEPlan."EPlan No.", 'Artikel in ERP eingefügt', false)
                        else
                            InsertLog(Enum::HISEPlanLogType::ItemCreated, rItem."No.", CopyStr(CurrFileName, 1, 250), 0, rEPlan."EPlan No.", 'Artikel mit Fehlern in ERP eingefügt', false);
                    end;
                    if bUpdateItem then begin
                        // update Item
                        if rItem.Description = '' then
                            rItem.Description := CopyStr(rEPlan."EPlan Description", 1, 50);
                        rItem."Description 2" := CopyStr(rEPlan."Eplan Description 2", 1, 50);
                        rItem."Manufacturer Code" := copystr(rEPlan."Vendor Short", 1, 10);
                        rItem."HISEPlan Manufacturer Item No." := CopyStr(rEPlan."Vendor Item No.", 1, MaxStrLen(rItem."HISEPlan Manufacturer Item No."));
                        if rItem."HISEPlan No." = '' then
                            rItem."HISEPlan No." := CopyStr(rEPlan."EPlan No.", 1, MaxStrLen(rItem."HISEPlan No."));

                        // UOM
                        CurrValue := UpperCase(MapImportValue(rEPlan."Unit of Measure", rEPlan.FieldNo("Unit of Measure")));
                        if rItem."Base Unit of Measure" = '' then
                            if not rUnitOfMeasure.Get(CopyStr(CurrValue, 1, 10)) then begin
                                if not rEPlan."Ignore Error" then
                                    InsertLog(Enum::HISEPlanLogType::error, rItem."No.", CurrFileName, 0, rEPlan."EPlan No.",
                                      CopyStr(StrSubstNo(ItemUoMNotFoundTxt, CurrValue), 1, 250), false)
                            end else
                                rItem.Validate("Base Unit of Measure", CopyStr(CurrValue, 1, 10));
                        // Vendor
                        CurrValue := MapImportValue(rEPlan."Vendor Short", rEPlan.FieldNo("Vendor Short"));
                        if rItem."Vendor No." = '' then
                            if bLastMapWasFound then
                                if not rVendor.Get(CurrValue) then begin
                                    if not rEPlan."Ignore Error" then
                                        InsertLog(Enum::HISEPlanLogType::error, rItem."No.", CurrFileName, 0, rEPlan."EPlan No.",
                                          CopyStr(StrSubstNo(VendorNotFoundTxt, CurrValue), 1, 250), false)
                                end else
                                    rItem.Validate("Vendor No.", CopyStr(CurrValue, 1, 20));

                        if (rItem."Vendor Item No." = '') and (rItem."Vendor No." <> '') and (rItem."Vendor No." = CurrValue) then
                            if rEPlan."Vendor Item No." <> '' then
                                rItem.Validate("Vendor Item No.", CopyStr(rEPlan."Vendor Item No.", 1, MaxStrLen(rItem."Vendor Item No.")));

                        if GlobalTreat then
                            rItem.Modify(true);
                        ImportItemTranslation(rItem."No.", copystr(rEPlan."EPlan Description ENU", 1, 80), copystr(rEPlan."Eplan Description 2 ENU", 1, 80));
                        rEPlan."Item No." := rItem."No.";
                        rEPlan.Treated := GlobalTreat;
                        rEPlan.Modify();
                        if GlobalTreat then
                            InsertLog(Enum::HISEPlanLogType::ItemModified, rItem."No.", CopyStr(CurrFileName, 1, 250), 0, rEPlan."EPlan No.", 'Artikel in ERP aktualisiert', false)
                        else
                            InsertLog(Enum::HISEPlanLogType::ItemModified, rItem."No.", CopyStr(CurrFileName, 1, 250), 0, rEPlan."EPlan No.", 'Artikel in ERP nicht vollständig aktualisiert', false);
                    end;
                end;
                if GuiAllowed then
                    f.Update(1, rItem."No.");
            until rEPlan.Next() = 0;
        if GuiAllowed then
            f.Close();
    end;

    procedure ImportEPlanItemBOMFile(pFilename: Text[250])
    var
        InStream: InStream;
        XMLDoc: XmlDocument;
        e: XmlElement;
        Root: XmlElement;
        Node: XmlNode;
        Records: XmlNodeList;
    begin
        rEPlanBOM.SetRange(rEPlanBOM.Direction, rEPlanBOM.Direction::Import);
        rEPlanBOM.SetRange(Treated, true);
        if rEPlanBOM.FindSet() then
            rEPlanBOM.DeleteAll();
        rEPlanBOM.SetRange(Treated, false);
        if rEPlanBOM.FindSet() then
            if not Confirm('Es sind unbehandelte Importdaten vorhanden. Möchten Sie diese beibehalten?', true) then
                rEPlanBOM.DeleteAll();
        Commit();
        rEPlanBOM.Reset();
        if rEPlanBOM.FindLast() then
            NextEplanNo := rEPlanBOM."Entry No."
        else
            NextEplanNo := 0;
#pragma warning disable AA0139
        if UploadIntoStream('Upload XML Document', '', '', pFilename, InStream) then
#pragma warning restore
            if XmlDocument.ReadFrom(InStream, XMLDoc) then begin
                XMLDoc.GetRoot(Root);
                Records := Root.GetChildElements();
                foreach Node in Records do begin
                    e := Node.AsXmlElement();
                    ReadBOMChildNode(Node);
                end;
            end;

        InsertLog(Enum::HISEPlanLogType::BOMImport, '', CopyStr(CurrFileName, 1, 250), 0, rEPlanBOM.ExternalMainName, 'BOM eingelesen.', true);

    end;

    procedure ImportEPlanItemXMLFile(pFilename: Text[250])
    var
        InStream: InStream;
        XMLDoc: XmlDocument;
        e: XmlElement;
        Root: XmlElement;
        Node: XmlNode;
        Records: XmlNodeList;
    begin
        rEPlan.SetRange(rEPlan.Direction, rEPlan.Direction::Import);
        rEPlan.SetRange(Treated, true);
        rEPlan.DeleteAll();
        rEPlan.SetRange(Treated, false);
        if rEPlan.FindSet() then
            if not Confirm('Es sind unbehandelte Importdaten vorhanden. Möchten Sie diese beibehalten?', true) then
                rEPlan.DeleteAll();
        Commit();
        rEPlan.Reset();
        if rEPlan.FindLast() then
            NextEplanNo := rEPlan."Entry No."
        else
            NextEplanNo := 0;
#pragma warning disable AA0139
        if UploadIntoStream('Upload XML Document', '', '', pFilename, InStream) then
#pragma warning restore        
            if XmlDocument.ReadFrom(InStream, XMLDoc) then begin
                XMLDoc.GetRoot(Root);
                Records := Root.GetChildElements('Part');
                foreach Node in Records do begin
                    e := Node.AsXmlElement();
                    ReadChildNode(Node);
                    //ReadXMLData(Node);
                end;
                CheckItems();
            end else
                error('Cannot parse XML')


    end;

    procedure WriteEplanXmlFile(pFilename: Text[250])
    var
        rEplanImEx: Record "HISEPlan Item Im-/Export";
        TmpBlob: Codeunit "Temp Blob";
        InS: InStream;
        OutS: OutStream;
        WriteTxt: Text;
        XMLDec: XmlDeclaration;
        XMLDoc: XmlDocument;
        ChildNode: XmlElement;
        ParentNode: XmlElement;
        RootNode: XmlElement;
        XMLTxt: XmlText;
    begin
        rEplanImEx.Reset();
        rEplanImEx.SetRange(Direction, rEplanImEx.Direction::Export);
        rEplanImEx.SetRange(Treated, false);
        if rEplanImEx.FindSet() then begin
            CurrFileName := pFilename;
            XMLDoc := XmlDocument.Create();
            XMLDec := XmlDeclaration.Create('1.0', 'UTF-16', 'yes');
            XMLDoc.SetDeclaration(XMLDec);
            RootNode := XmlElement.Create('Parts');
            XMLDoc.Add(RootNode);
            repeat
                ChildNode := XmlElement.Create('Part');
                RootNode.Add(ChildNode);
                ParentNode := ChildNode;
                ChildNode := XmlElement.Create('Properties');
                ParentNode.Add(ChildNode);
                ParentNode := ChildNode;

                ChildNode := XmlElement.Create('PartProperty');
                ChildNode.SetAttribute('PropertyIndex', '1');
                XMLTxt := XmlText.Create(MapExportValue(rEplanImEx."EPlan No.", rEplanImEx.FieldNo("EPlan No.")));
                ChildNode.Add(XMLTxt);
                ParentNode.Add(ChildNode);

                ChildNode := XmlElement.Create('PartProperty');
                ChildNode.SetAttribute('PropertyIndex', '2');
                XMLTxt := XmlText.Create(MapExportValue(rEplanImEx."Item No.", rEplanImEx.FieldNo("Item No.")));
                ChildNode.Add(XMLTxt);
                ParentNode.Add(ChildNode);
                ChildNode := XmlElement.Create('PartProperty');
                ChildNode.SetAttribute('PropertyIndex', '13');
                if rEplanImEx.Blocked then
                    XMLTxt := XmlText.Create('1')
                else
                    XMLTxt := XmlText.Create('0');
                ChildNode.Add(XMLTxt);
                ParentNode.Add(ChildNode);

                InsertLog(Enum::HISEPlanLogType::ItemExport, rEplanImEx."Item No.", CopyStr(CurrFileName, 1, 250), 0, rEplanImEx."EPlan No.", '', false);
                rEplanImEx.Treated := true;
                rEplanImEx.Modify();
            until rEplanImEx.Next() = 0;

            TmpBlob.CreateInStream(InS);
            TmpBlob.CreateOutStream(OutS);
            XMLDoc.WriteTo(OutS);
            OutS.WriteText(WriteTxt);
            InS.ReadText(WriteTxt);
#pragma warning disable AA0139
            DownloadFromStream(InS, '', '', '', pFilename);
#pragma warning restore
        end;
    end;

    local procedure BuildEPlanItemXMLFile()
    var
        //xmlWriter: DotNet XmlTextWriter;
        //EncodingText: DotNet Encoding;
        rEplanImEx: Record "HISEPlan Item Im-/Export";
        rItem: Record Item;
        rItemTrans: Record "Item Translation";
        rVendor: Record Vendor;
    begin
        rEplanImEx.SetRange(Direction, rEplanImEx.Direction::Export);
        rEplanImEx.DeleteAll();
        rEplanImEx.Reset();
        if rEplanImEx.FindLast() then
            NextEplanNo := rEplanImEx."Entry No." + 1
        else
            NextEplanNo := 1;

        rItem.Reset();
        rItem.SetFilter("HISEPlan No.", '<>%1', '');

        if rItem.FindSet() then
            repeat
                rEplanImEx.Init();
                rEplanImEx."Entry No." := NextEplanNo;
                NextEplanNo += 1;
                rEplanImEx."EPlan No." := rItem."HISEPlan No.";
                rEplanImEx."Item No." := rItem."No.";
                rEplanImEx."Vendor Item No." := rItem."Vendor Item No.";
                rEplanImEx."EPlan Description" := rItem.Description;
                rEplanImEx."Eplan Description 2" := rItem."Description 2";
                rEplanImEx."Description 2" := rItem."Description 2";
                rItemTrans.Reset();
                rItemTrans.SetRange("Item No.", rItem."No.");
                rItemTrans.SetRange("Language Code", 'ENU');
                if rItemTrans.FindFirst() then begin
                    rEplanImEx."EPlan Description ENU" := rItemTrans.Description;
                    rEplanImEx."Eplan Description 2 ENU" := rItemTrans."Description 2";
                end;
                rEplanImEx."Vendor Short" := rItem."Vendor No.";
                if rVendor.Get(rItem."Vendor No.") then
                    rEplanImEx.Vendor := rVendor.Name;
                rEplanImEx."Unit of Measure" := rItem."Base Unit of Measure";
                rEplanImEx.Blocked := rItem.Blocked;
                rEplanImEx.Direction := rEplanImEx.Direction::Export;
                rEplanImEx.Insert(true);
            until rItem.Next() = 0;
    end;

    local procedure CheckBOMShipTo(var pEPlanBOM: Record "HISEPlan BOM Import")
    var
        rBudgetLine: Record "KVSPSA Job Budget Line";
        rPSPLine: Record KVSPSAJobPSPLine;
        RecRef: RecordRef;
    begin
        if RecRef.Get(pEPlanBOM."PSP RecordID") then
            rPSPLine.SetPosition(RecRef.GetPosition())
        else
            exit;
        rBudgetLine.SetRange("Job No.", rPSPLine."Job No.");
        rBudgetLine.SetRange("Job Budget Name", rPSPLine."Job Budget Name");
        rBudgetLine.SetRange("Version No.", rPSPLine."Version No.");
        rBudgetLine.SetRange("PSP Line No.", rPSPLine."Line No.");
        rBudgetLine.SetRange(Type, rBudgetLine.Type::Item);
        rBudgetLine.SetRange("No.", pEPlanBOM.ErpNumber);
        rBudgetLine.SetRange("Variant Code", pEPlanBOM."Variant Code");
        rBudgetLine.SetRange("HISShip-to Customer No.", pEPlanBOM."Ship-to Customer No.");
        rBudgetLine.SetRange("HISShip-to Customer Address", pEPlanBOM."Ship-to Customer Address");
        rBudgetLine.SetRange("HISShip-to Vendor No.", pEPlanBOM."Ship-to Vendor No.");
        rBudgetLine.SetRange("HISShip-to Vendor Address", pEPlanBOM."Ship-to Vendor Address");
        rBudgetLine.SetRange("HISShip-to Job Address", pEPlanBOM."Ship-to Job Address");
        if rBudgetLine.IsEmpty then
            pEPlanBOM."Matching Budget Line found" := false
        else
            pEPlanBOM."Matching Budget Line found" := true;
    end;

    local procedure DeleteBOMLineLog(pEPlanBOM: Record "HISEPlan BOM Import")
    var
        rLog: Record "HISEPlan Log";
    begin
        rLog.SetRange(Type, rLog.Type::BOMImport);
        rLog.SetRange("Import Entry No.", pEPlanBOM."Entry No.");
        rLog.SetRange(Type, rLog.Type::Error);
        rLog.DeleteAll();
    end;

    local procedure DeleteItemLineLog(var pEplan: Record "HISEPlan Item Im-/Export")
    var
        rLog: Record "HISEPlan Log";
    begin
        rLog.SetRange(Type, rLog.Type::ItemImport);
        rLog.SetRange("Import Entry No.", pEplan."Entry No.");
        rLog.SetRange(Type, rLog.Type::Error);
        rLog.DeleteAll();
    end;

    local procedure DeleteLog(pType: Option Item,BOM)
    var
        rLog: Record "HISEPlan Log";
    begin
        if pType = pType::BOM then begin
            rLog.SetFilter(Type, '%1|%2', rLog.Type::BOMImport, rLog.Type::Error);
            rLog.SetFilter("BOM No.", '<>%1', '');
        end else
            rLog.SetFilter(Type, '%1|%2', rLog.Type::ItemImport, rLog.Type::Error);
        //rLog.SETFILTER("Item No.",'<>%1','');
        rLog.DeleteAll();
    end;

    local procedure ImportItemTranslation(pItemNo: Code[20]; pDescr1: Text[80]; pDescr2: Text[80])
    var
        rItemTrans: Record "Item Translation";
    begin
        rItemTrans.SetRange("Item No.", pItemNo);
        rItemTrans.SetRange("Language Code", 'ENU');
        if not rItemTrans.FindFirst() then begin
            rItemTrans.Init();
            rItemTrans."Item No." := pItemNo;
            rItemTrans."Language Code" := 'ENU';
            rItemTrans.Description := CopyStr(pDescr1, 1, 50);
            rItemTrans."Description 2" := CopyStr(pDescr2, 1, 50);
            rItemTrans.Insert();
        end;
    end;

    local procedure InsertLog(EplanType: enum HISEPlanLogType; "pNo.": Text[250]; pFilename: Text; pBOMFactor: Decimal; pEPlanNo: Text[250]; pDescription: Text; IsBOM: Boolean)
    var
        rLog: Record "HISEPlan Log";
    begin
        rLog.Init();
        rLog.Type := EplanType;
        rLog."EPlan No." := CopyStr(pEPlanNo, 1, 100);
        rLog."BOM Factor" := pBOMFactor;
#pragma warning disable AA0139
        rLog.Filename := pFilename;
#pragma warning restore AA0139        
        rLog.Description := CopyStr(pDescription, 1, MaxStrLen(rLog.Description));
        rLog."Import Entry No." := GlobalEntryNo;
        case EplanType of
            Enum::HISEPlanLogType::ItemImport:
                begin
                    rLog."Item No." := copystr("pNo.", 1, 20);
                    if pDescription = '' then
                        rLog.Description := StrSubstNo(ItemImportTxt, "pNo.");
                end;
            Enum::HISEPlanLogType::ItemExport:
                begin
                    rLog."Item No." := copystr("pNo.", 1, 20);
                    if pDescription = '' then
                        rLog.Description := StrSubstNo(ItemExportTxt, "pNo.");
                end;
            Enum::HISEPlanLogType::BOMImport:
                begin
                    rLog."BOM No." := "pNo.";
                    if pDescription = '' then
                        rLog.Description := StrSubstNo(BOMImportTxt, "pNo.");
                end;
            Enum::HISEPlanLogType::BOMExport:
                begin
                    rLog."BOM No." := "pNo.";
                    if pDescription = '' then
                        rLog.Description := StrSubstNo(BOMExportTxt, "pNo.");
                end;
            Enum::HISEPlanLogType::ItemCreated:
                begin
                    rLog."Item No." := copystr("pNo.", 1, 20);
                    if pDescription = '' then
                        rLog.Description := StrSubstNo(ItemCreatedTxt, "pNo.");
                end;
            Enum::HISEPlanLogType::BOMCreated:
                begin
                    rLog."BOM No." := "pNo.";
                    if pDescription = '' then
                        rLog.Description := StrSubstNo(BOMCretedTxt, "pNo.");
                end;
            Enum::HISEPlanLogType::ItemModified:
                begin
                    rLog."Item No." := copystr("pNo.", 1, 20);
                    if pDescription = '' then
                        rLog.Description := StrSubstNo(ItemCreatedTxt, "pNo.");
                end;
            Enum::HISEPlanLogType::BOMmodified:
                begin
                    rLog."BOM No." := "pNo.";
                    if pDescription = '' then
                        rLog.Description := StrSubstNo(BOMCretedTxt, "pNo.");
                end;
            Enum::HISEPlanLogType::Error:
                begin
                    if IsBOM then
                        rLog."BOM No." := "pNo."
                    else
                        rLog."Item No." := copystr("pNo.", 1, 20);
                    rLog."EPlan No." := copystr(pEPlanNo, 1, 100);
                    rLog.Description := copystr(pDescription, 1, 250);
                    GlobalTreat := false;
                end;
        end;
        rLog.Insert(true);
    end;

    local procedure MapBOMImportValue(SourceValue: Text[250]; Index: Integer) DestinationValue: Text[250]
    var
        EPlanMap: Record "HISEPlan Mapping";
    begin
        bLastMapWasFound := false;
        EPlanMap.SetRange(Type, EPlanMap.Type::BOM);
        EPlanMap.SetRange("Field Index", Index);
        EPlanMap.SetRange("Field Value", UpperCase(SourceValue));
        if EPlanMap.FindFirst() then begin
            DestinationValue := EPlanMap."New Field Value";
            bLastMapWasFound := true;
        end else
            DestinationValue := SourceValue;
    end;

    local procedure MapExportValue(SourceValue: Text[250]; Index: Integer) DestinationValue: Text[250]
    var
        EPlanMap: Record "HISEPlan Mapping";
    begin
        EPlanMap.SetRange(Type, EPlanMap.Type::Item);
        EPlanMap.SetRange("Field Index", Index);
        EPlanMap.SetRange("New Field Value", SourceValue);
        if EPlanMap.FindFirst() then
            DestinationValue := EPlanMap."Field Value"
        else
            DestinationValue := SourceValue;
    end;

    local procedure MapImportValue(SourceValue: Text[250]; Index: Integer) DestinationValue: Text[250]
    var
        EPlanMap: Record "HISEPlan Mapping";
    begin
        bLastMapWasFound := false;
        EPlanMap.SetRange(Type, EPlanMap.Type::Item);
        EPlanMap.SetRange("Field Index", Index);
        EPlanMap.SetRange("Field Value", UpperCase(SourceValue));
        if EPlanMap.FindFirst() then begin
            DestinationValue := EPlanMap."New Field Value";
            bLastMapWasFound := true;
        end else
            DestinationValue := SourceValue;
    end;

    local procedure ReadBOMChildNode(CurrXMLNode: XmlNode)
    var
        CurrBOMAttrib: XmlAttribute;
        XMLAttrib: XmlAttribute;
        TempXMLAttribList: XmlAttributeCollection;
        e: XmlElement;
        CurrXMLNode1: XmlNode;
        XMLNode1: XmlNode;
        TempXMLNodeList: XmlNodeList;
        CurrAttribName: Text;
        XmlValue: Text;
    begin
        CurrXMLNode1 := CurrXMLNode;
        if CurrXMLNode1.IsXmlElement then begin
            e := CurrXMLNode1.AsXmlElement();
            CurrBOMElementName := e.Name;
            if CurrBOMElementName = 'Part' then begin
                NextEplanNo += 1;
                rEPlanBOM.Init();
                rEPlanBOM."Entry No." := NextEplanNo;
                rEPlanBOM.Direction := Enum::HISEplanDirection::Import;
                rEPlanBOM.Treated := false;
                rEPlanBOM.ExternalMainName := CurrMainName;
                rEPlanBOM.ExternalGroupName := CurrGroupName;
                rEPlanBOM."Group Amount" := CurrGroupAmount;
                rEPlanBOM."Starting Date" := WorkDate();
                rEPlanBOM."Ship-to Job Address" := true;
                rEPlanBOM.Insert(true);
                GlobalEntryNo := rEPlanBOM."Entry No.";
            end;

            TempXMLAttribList := e.Attributes();
            if TempXMLAttribList.Count <> 0 then
                foreach XMLAttrib in TempXMLAttribList do begin
                    XMLNode1 := XMLAttrib.AsXmlNode();
                    ReadBOMChildNode(XMLNode1);
                end;
            TempXMLNodeList := e.GetChildNodes();
            if TempXMLNodeList.Count <> 0 then
                foreach XMLNode1 in TempXMLNodeList do
                    ReadBOMChildNode(XMLNode1);
        end;
        if CurrXMLNode1.IsXmlAttribute then begin
            CurrBOMAttrib := CurrXMLNode1.AsXmlAttribute();
            CurrAttribName := CurrBOMAttrib.Name;
            XmlValue := CurrBOMAttrib.Value;
#pragma warning disable AA0139
            if XmlValue <> '' then
                //CurrAttribName := CurrXMLNode1.AsXmlText(); //Name;
                //case Format(CurrAttribName) of
                case CurrAttribName of
                    'PartNumber':
                        begin
#pragma warning disable AA0139
                            rEPlanBOM.PartNumber := XMLValue; //CurrXMLNode1.AsXmlElement().InnerText; //Value;
                            rEPlanBOM.Modify();
                        end;
                    'ErpNumber':
                        begin
                            rEPlanBOM.ErpNumber := XMLValue; // CurrXMLNode1.AsXmlElement().InnerText; //Value;
                            rEPlanBOM.Modify();
                        end;
                    'Amount':
                        begin
                            Evaluate(rEPlanBOM.Amount, XMLValue); //CurrXMLNode1.AsXmlElement().InnerText); //Value);
                            rEPlanBOM.Modify();
                        end;
                    'Length':
                        begin
                            Evaluate(rEPlanBOM.Length, XMLValue); //CurrXMLNode1.AsXmlElement().InnerText);
                            rEPlanBOM.Modify();
                        end;
                    'DeviceName':
                        begin
                            rEPlanBOM.DeviceName := XMLValue; //CurrXMLNode1.AsXmlElement().InnerText;
                            rEPlanBOM.Modify();
                        end;
                    'EplanPropertyDescriptor':
                        begin
                            rEPlanBOM.EplanPropDescr := XMLValue; //CurrXMLNode1.AsXmlElement().InnerText;
                            rEPlanBOM.Modify();
                        end;
                    'UserPropertyName':
                        begin
                            rEPlanBOM.UserPropName := XMLValue; //CurrXMLNode1.AsXmlElement().InnerText;
                            rEPlanBOM.Modify();
                        end;
                    'PropertyType':
                        begin
                            rEPlanBOM.PropertyType := XMLValue; //CurrXMLNode1.AsXmlElement().InnerText;
                            rEPlanBOM.Modify();
                        end;
                    'EplanPropertyValue':
                        begin
                            if rEPlanBOM.EplanPropDescr = '22026' then begin
                                rEPlanBOM."Function Group" := XMLValue; //CurrXMLNode1.AsXmlElement().InnerText;
                                if rEPlanBOM.ExternalGroupName <> rEPlanBOM."Function Group" then
                                    rEPlanBOM."Work Package Code" := StrSubstNo('%1-%2', rEPlanBOM.ExternalGroupName, rEPlanBOM."Function Group")
                                else
                                    rEPlanBOM."Work Package Code" := rEPlanBOM."Function Group";
                            end else
                                Evaluate(rEPlanBOM.Discontinued, XMLValue); //CurrXMLNode1.AsXmlElement().InnerText);
                            rEPlanBOM.Modify();
                        end;
                    'value':
                        begin
                            if CurrBOMElementName = 'ExternalMainName' then
                                CurrMainName := XMLValue; //CurrXMLNode1.AsXmlElement().InnerText;
                            if CurrBOMElementName = 'ExternalGroupName' then
                                CurrGroupName := XMLValue; //CurrXMLNode1.AsXmlElement().InnerText;
#pragma warning restore AA0139
                        end;
                    'amount':
                        begin
                            Evaluate(CurrGroupAmount, XMLValue); //CurrXMLNode1.AsXmlElement().InnerText);
                            rEPlanBOM.SetRange(ExternalMainName, CurrMainName);
                            rEPlanBOM.SetRange(ExternalGroupName, CurrGroupName);
                            if rEPlanBOM.FindSet(true) then
                                rEPlanBOM.ModifyAll("Group Amount", CurrGroupAmount);
                            rEPlanBOM.Reset();
                        end;
                end; //CASE
        end;
    end;

    local procedure ReadChildNode(CurrXMLNode: XmlNode)
    var
        CurrElementName: Text[50];
        XMLAttrib: XmlAttribute;
        TempXMLAttribList: XmlAttributeCollection;
        e: XmlElement;
        CurrXMLNode1: XmlNode;
        XMLNode1: XmlNode;
        TempXMLNodeList: XmlNodeList;
        XmlText: XmlText;
        XmlValue: Text;
    begin
        CurrXMLNode1 := CurrXMLNode;
        if CurrXMLNode1.IsXmlElement then begin
            e := CurrXMLNode.AsXmlElement();
            CurrElementName := copystr(e.Name, 1, 50);
            if CurrElementName = 'Properties' then begin
                NextEplanNo += 1;
                rEPlan.Init();
                rEPlan."Entry No." := NextEplanNo;
                rEPlan.Direction := rEPlan.Direction::Import;
                rEPlan.Treated := false;
                rEPlan.Insert(true);
                GlobalEntryNo := rEPlan."Entry No.";
            end;

            TempXMLAttribList := e.Attributes();
            if TempXMLAttribList.Count <> 0 then
                foreach XMLAttrib in TempXMLAttribList do begin
                    XMLNode1 := XMLAttrib.AsXmlNode();
                    ReadChildNode(XMLNode1);
                end;
            TempXMLNodeList := e.GetChildNodes();
            if TempXMLNodeList.Count <> 0 then
                foreach XMLNode1 in TempXMLNodeList do
                    ReadChildNode(XMLNode1);
        end;
        if CurrXMLNode1.IsXmlAttribute then
            Evaluate(CurrAttrib, CurrXMLNode1.AsXmlAttribute().Value);
        if CurrXMLNode1.IsXmlText then begin
            XmlText := CurrXMLNode1.AsXmlText();
            XmlValue := XMLText.Value;
#pragma warning disable AA0139
            if XmlValue <> '' then
                case CurrAttrib of
                    1:
                        if rEPlan."EPlan No." = '' then begin
                            rEPlan."EPlan No." := XmlValue;
                            rEPlan.Modify();
                        end;
                    2:
                        if rEPlan."Item No." = '' then begin
                            rEPlan."Item No." := XmlValue;
                            rEPlan.Modify();
                        end;
                    3:
                        if rEPlan."Vendor Item No." = '' then begin
                            rEPlan."Vendor Item No." := XmlValue;
                            rEPlan.Modify();
                        end;
                    4:
                        if rEPlan."Description 2" = '' then begin
                            rEPlan."Description 2" := XmlValue;
                            rEPlan.Modify();
                        end;
                    5:
                        if rEPlan."Vendor Short" = '' then begin
                            rEPlan."Vendor Short" := XmlValue;
                            rEPlan.Modify();
                        end;
                    6:
                        if rEPlan.Vendor = '' then begin
                            rEPlan.Vendor := XmlValue;
                            rEPlan.Modify();

                        end;

                    7:
                        if rEPlan."EPlan Description" = '' then begin
                            rEPlan."EPlan Description" := XmlValue;
                            rEPlan.Modify();
                        end;
                    8:
                        if rEPlan."EPlan Description ENU" = '' then begin
                            rEPlan."EPlan Description ENU" := XmlValue;
                            rEPlan.Modify();
                        end;
                    9:
                        if rEPlan."Eplan Description 2" = '' then begin
                            rEPlan."Eplan Description 2" := XmlValue;
                            rEPlan.Modify();
                        end;
                    10:
                        if rEPlan."Eplan Description 2 ENU" = '' then begin
                            rEPlan."Eplan Description 2 ENU" := XmlValue;
                            rEPlan.Modify();
                        end;
                    11:
                        if rEPlan."Spare Part" = '' then begin
                            rEPlan."Spare Part" := XmlValue;
                            rEPlan.Modify();
                        end;
                    12:
                        if rEPlan."Unit of Measure" = '' then begin
                            rEPlan."Unit of Measure" := XmlValue;
                            rEPlan.Modify();
                        end;
#pragma warning restore AA0139
                    13:

                        if XmlValue = '0' then begin
                            rEPlan.Blocked := false;
                            rEPlan.Modify();
                        end else
                            if XmlValue = '1' then begin
                                rEPlan.Blocked := true;
                                rEPlan.Modify();
                            end;

                end; //CASE
        end;
    end;


}
