codeunit 50113 HISDMSStorageMgt
{
    #region Events
    [EventSubscriber(ObjectType::Codeunit, Codeunit::KVSDMSDocumentStorageProcessor, OnCalcDataSourceValueForFunctionElse, '', false, false)]
    local procedure CalcOwnFunctionsOnCalcDataSourceValueForFunctionElse(var result: Text; sourceRec: Variant; dataSourceFunction: Enum KVSDMSDataSourceFunctions)
    var
        TypeHelper: Codeunit "Type Helper";
        SourceRecord: RecordRef;
    begin
        TypeHelper.CopyRecVariantToRecRef(sourceRec, SourceRecord);
        case SourceRecord.Number of
            Database::"HISGuarantee Statement":
                case dataSourceFunction of
                    dataSourceFunction::KVSGuaranteeCustomerNo:
                        GetCustomerNo(SourceRecord, result);
                    dataSourceFunction::KVSGuaranteeCustomerName:
                        GetCustomerName(SourceRecord, result);
                    dataSourceFunction::KVSGuaranteeVendorNo:
                        GetVendorNo(SourceRecord, result);
                    dataSourceFunction::KVSGuaranteeVendorName:
                        GetVendorName(SourceRecord, result);
                    dataSourceFunction::KVSGuaranteeAdvancePlaningNo:
                        GetGuaranteeAdvancePlaningNo(SourceRecord, result);
                    else
                        exit;
                end;
            Database::"CRK Account":
                case dataSourceFunction of
                    dataSourceFunction::KVSCRKVendorName:
                        GetVendorFromCRKAccount(SourceRecord, result, true);
                    dataSourceFunction::KVSCRKVendorNo:
                        GetVendorFromCRKAccount(SourceRecord, result, false);
                    else
                        exit;
                end;
            Database::"CRK Part Account":
                case dataSourceFunction of
                    dataSourceFunction::KVSCRKVendorName:
                        GetVendorFromCRKPartAccount(SourceRecord, result, true);
                    dataSourceFunction::KVSCRKVendorNo:
                        GetVendorFromCRKPartAccount(SourceRecord, result, false);
                    else
                        exit;
                end;
            Database::"CRK Posted Account":
                case dataSourceFunction of
                    dataSourceFunction::KVSCRKVendorName:
                        GetVendorFromPostedCRKAccount(SourceRecord, result, true);
                    dataSourceFunction::KVSCRKVendorNo:
                        GetVendorFromPostedCRKAccount(SourceRecord, result, false);
                    else
                        exit;
                end;
            Database::"CRK Posted Part Account":
                case dataSourceFunction of
                    dataSourceFunction::KVSCRKVendorName:
                        GetVendorFromPostedCRKPartAccount(SourceRecord, result, true);
                    dataSourceFunction::KVSCRKVendorNo:
                        GetVendorFromPostedCRKPartAccount(SourceRecord, result, false);
                    else
                        exit;
                end;
            Database::"KVSADVAdvance Planning Entry":
                case dataSourceFunction of
                    dataSourceFunction::KVSGetAdvPlanNoForJobAndExtNo:
                        AddAdvPlaceHolderToValue(result, SourceRecord);
                    else
                        exit;
                end;
            Database::"Time Sheet Line":
                case dataSourceFunction of
                    dataSourceFunction::KVSTimeSheetWeek:
                        GetWeekFromTimeSheetLine(SourceRecord, result);
                    dataSourceFunction::KVSTimeSheetResourceName:
                        GetResourceNameFromTimeSheetLine(SourceRecord, result);
                    else
                        exit;
                end;
            Database::"Sales Header", Database::"Purchase Header", Database::"Purchase Header Archive",
                Database::"Sales Shipment Header", Database::"Sales Invoice Header", Database::"Sales Cr.Memo Header",
                Database::"Purch. Rcpt. Header", Database::"Purch. Inv. Header", Database::"Purch. Cr. Memo Hdr.",
                Database::"Return Shipment Header", Database::"Return Receipt Header":
                begin
                    if not (dataSourceFunction = dataSourceFunction::KVSGetTransaction) then
                        exit;

                    GetTransaction(SourceRecord, result);
                end;
            else
                exit;
        end;
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::KVSDMSDocumentStorageProcessor, OnCheckDataSourceFunctionAllowedForTableElse, '', false, false)]
    local procedure CheckAddedDataSourceFunctionsOnCheckDataSourceFunctionAllowedForTableElse(var isAllowed: Boolean; tableId: Integer; dataSourceFunction: Enum KVSDMSDataSourceFunctions)
    begin
        case dataSourceFunction of
            dataSourceFunction::KVSGuaranteeCustomerNo, dataSourceFunction::KVSGuaranteeCustomerName,
                dataSourceFunction::KVSGuaranteeVendorNo, dataSourceFunction::KVSGuaranteeVendorName,
                dataSourceFunction::KVSGuaranteeAdvancePlaningNo:
                isAllowed := tableId = Database::"HISGuarantee Statement";
            dataSourceFunction::KVSCRKVendorNo, dataSourceFunction::KVSCRKVendorName:
                isAllowed := tableId in [Database::"CRK Account", Database::"CRK Part Account", Database::"CRK Posted Account",
                        Database::"CRK Posted Part Account"];
            dataSourceFunction::KVSTimeSheetWeek, dataSourceFunction::KVSTimeSheetResourceName:
                isAllowed := tableId = Database::"Time Sheet Line";
            dataSourceFunction::KVSGetTransaction:
                isAllowed := tableId in [Database::"Sales Header", Database::"Purchase Header", Database::"Purchase Header Archive",
                    Database::"Sales Shipment Header", Database::"Sales Invoice Header", Database::"Sales Cr.Memo Header",
                    Database::"Purch. Rcpt. Header", Database::"Purch. Inv. Header", Database::"Purch. Cr. Memo Hdr.",
                    Database::"Return Shipment Header", Database::"Return Receipt Header"];
        end;
    end;

    #endregion
    #region Functions
    local procedure GetWeekFromTimeSheetLine(var SourceTable: RecordRef; var Result: Text)
    var
        TimeSheetLine: Record "Time Sheet Line";
    begin
        SourceTable.SetTable(TimeSheetLine);
        if TimeSheetLine."Time Sheet Starting Date" = 0D then
            exit;

        Result := FORMAT(TimeSheetLine."Time Sheet Starting Date", 0, '<Week>')
    end;

    local procedure GetResourceNameFromTimeSheetLine(var SourceTable: RecordRef; var Result: Text)
    var
        TimeSheetLine: Record "Time Sheet Line";
        Resource: Record Resource;
    begin
        SourceTable.SetTable(TimeSheetLine);
        TimeSheetLine.CalcFields("KVSPSAResource No.");
        if not Resource.Get(TimeSheetLine."KVSPSAResource No.") then
            exit;

        Result := Resource.Name;
    end;

    local procedure GetAdvPlanEntriesForJobAndCustRefNo(var SourceTable: RecordRef; var Tags: Dictionary of [Text, Text]);
    var
        RelatedAdvancePlanningEntry: Record "KVSADVAdvance Planning Entry";
        AdvancePlanningEntry: Record "KVSADVAdvance Planning Entry";
        AdvPlanTag: Record KVSDMSArchivingTagCode;
        Result: Text;
    begin
        GetDocStorageSetup();
        SourceTable.SetTable(AdvancePlanningEntry);
        RelatedAdvancePlanningEntry.SetRange("Advance Chain Entry No.", AdvancePlanningEntry."Advance Chain Entry No.");
        RelatedAdvancePlanningEntry.SetRange("HISCustomer Reference No.", AdvancePlanningEntry."HISCustomer Reference No.");
        if not RelatedAdvancePlanningEntry.FindSet() then
            exit;
        repeat
            AddValueToResult(Result, Format(RelatedAdvancePlanningEntry."Entry No."));
        until RelatedAdvancePlanningEntry.Next() = 0;

        AdvPlanTag.Get(DocStorageSetup."HISKVSTag for Advance No");
        Tags.Set(AdvPlanTag."DMS Field Code", Result);
    end;

    local procedure GetCustomerNo(var SourceTable: RecordRef; var Result: Text)
    var
        GuaranteeStatement: Record "HISGuarantee Statement";
    begin
        SourceTable.SetTable(GuaranteeStatement);
        if GuaranteeStatement.Type = GuaranteeStatement.Type::Customer then
            Result := GuaranteeStatement."Cust. Vend. No."
        else
            Result := '';
    end;

    local procedure GetCustomerName(var SourceTable: RecordRef; var Result: Text)
    var
        GuaranteeStatement: Record "HISGuarantee Statement";
    begin
        SourceTable.SetTable(GuaranteeStatement);
        if GuaranteeStatement.Type = GuaranteeStatement.Type::Customer then
            Result := GuaranteeStatement."Cust. Vend. Name"
        else
            Result := '';
    end;

    local procedure GetVendorNo(var SourceTable: RecordRef; var Result: Text)
    var
        GuaranteeStatement: Record "HISGuarantee Statement";
    begin
        SourceTable.SetTable(GuaranteeStatement);
        if GuaranteeStatement.Type = GuaranteeStatement.Type::Vendor then
            Result := GuaranteeStatement."Cust. Vend. No."
        else
            Result := '';
    end;

    local procedure GetVendorName(var SourceTable: RecordRef; var Result: Text)
    var
        GuaranteeStatement: Record "HISGuarantee Statement";
    begin
        SourceTable.SetTable(GuaranteeStatement);
        if GuaranteeStatement.Type = GuaranteeStatement.Type::Vendor then
            Result := GuaranteeStatement."Cust. Vend. Name"
        else
            Result := '';
    end;


    local procedure GetGuaranteeAdvancePlaningNo(var SourceTable: RecordRef; var Result: Text)
    var
        GuaranteeStatement: Record "HISGuarantee Statement";
        AdvancePlanningEntry: Record "KVSADVAdvance Planning Entry";
    begin
        SourceTable.SetTable(GuaranteeStatement);
        AdvancePlanningEntry.SetRange("HISGuarantee Statement No.", GuaranteeStatement."No.");
        if not AdvancePlanningEntry.FindSet() then
            exit;
        repeat
            if Result <> '' then
                Result += GetMultiValueSeperator();
            Result += Format(AdvancePlanningEntry."Entry No.");
        until AdvancePlanningEntry.Next() = 0;
    end;

    local procedure GetVendorFromCRKAccount(var SourceTable: RecordRef; var Result: Text; isName: Boolean)
    var
        CRKAccount: Record "CRK Account";
    begin
        SourceTable.SetTable(CRKAccount);
        Result := GetVendorFromCRKEmployee(CRKAccount."Employee-No.", isName);
    end;

    local procedure GetVendorFromCRKPartAccount(var SourceTable: RecordRef; var Result: Text; isName: Boolean)
    var
        CRKPartAccount: Record "CRK Part Account";
    begin
        SourceTable.SetTable(CRKPartAccount);
        Result := GetVendorFromCRKEmployee(CRKPartAccount."Employee No.", isName);
    end;

    local procedure GetVendorFromPostedCRKAccount(var SourceTable: RecordRef; var Result: Text; isName: Boolean)
    var
        CRKPostedAccount: Record "CRK Posted Account";
    begin
        SourceTable.SetTable(CRKPostedAccount);
        Result := GetVendorFromCRKEmployee(CRKPostedAccount."Employee-No.", isName);
    end;

    local procedure GetVendorFromPostedCRKPartAccount(var SourceTable: RecordRef; var Result: Text; isName: Boolean)
    var
        CRKPostedPartAccount: Record "CRK Posted Part Account";
    begin
        SourceTable.SetTable(CRKPostedPartAccount);
        Result := GetVendorFromCRKEmployee(CRKPostedPartAccount."Employee No.", isName);
    end;

    local procedure GetVendorFromCRKEmployee(EmployeeNo: Code[20]; IsNameNeeded: Boolean): Text
    var
        CRKEmployee: Record "CRK Employee";
        Vendor: Record Vendor;
    begin
        if not CRKEmployee.Get(EmployeeNo) then
            exit;

        if not IsNameNeeded then
            exit(CRKEmployee."Vendor No.");

        if not Vendor.Get(CRKEmployee."Vendor No.") then
            exit;

        exit(Vendor.Name);
    end;

    local procedure AddAdvPlaceHolderToValue(var Result: Text; var SourceTable: RecordRef)
    var
        AdvPlanningEntry: Record "KVSADVAdvance Planning Entry";
    begin
        SourceTable.SetTable(AdvPlanningEntry);
        GetDocStorageSetup();
        Result := Format(AdvPlanningEntry."Advance Chain Entry No.") + DocStorageSetup."Multivalue Separator" + Format(AdvPlanningEntry."Entry No.");
    end;

    local procedure UpdateTagsToReplace(var Tags: Dictionary of [Text, Text])
    var
        AdvPlaningEntry: Record "KVSADVAdvance Planning Entry";
        AdvEntryNoTag: Record KVSDMSArchivingTagCode;
        DocumentTypeTag: Record KVSDMSArchivingTagCode;
        SourceRecord: RecordRef;
        TagValue: Text;
    begin
        GetDocStorageSetup();
        DocStorageSetup.TestField("HIS Sel. List Ent. Contr.");
        DocStorageSetup.TestField("HISKVSTag for Document Type");
        DocStorageSetup.TestField("HIS Doc. Type Selection List");
        DocStorageSetup.TestField("HISKVSTag for Advance No");
        if not GetSourceRecord(Tags, SourceRecord) then begin
            Tags.Remove(DocStorageSetup."HISKVSTag for Advance No");
            exit;
        end;

        DocumentTypeTag.Get(DocStorageSetup."HISKVSTag for Document Type");
        if Tags.ContainsKey(DocumentTypeTag."DMS Field Code") then begin
            TagValue := Tags.Get(DocumentTypeTag."DMS Field Code");
            DocStorageSetup.CalcFields("HIS Sel. List Ent. Contr. Name");
            if (TagValue = DocStorageSetup."HIS Sel. List Ent. Contr. Name") then begin
                GetAdvPlanEntriesForJobAndCustRefNo(SourceRecord, Tags);
                exit;
            end;
        end;

        SourceRecord.SetTable(AdvPlaningEntry);
        AdvEntryNoTag.Get(DocStorageSetup."HISKVSTag for Advance No");
        Tags.Set(AdvEntryNoTag."DMS Field Code", Format(AdvPlaningEntry."Entry No."));
    end;

    local procedure GetSourceRecord(Tags: Dictionary of [Text, Text]; var SourceRecord: RecordRef): Boolean
    var
        AdvPlanningEntry: Record "KVSADVAdvance Planning Entry";
        AdvPlanTag: Record KVSDMSArchivingTagCode;
        PlaceHolderValueList: List of [Text];
        PlaceHolderValue: Text;
        ChainNo: Text;
        EntryNo: Text;
    begin
        AdvPlanTag.Get(DocStorageSetup."HISKVSTag for Advance No");
        if not Tags.ContainsKey(AdvPlanTag."DMS Field Code") then
            exit(false);

        PlaceHolderValue := Tags.Get(AdvPlanTag."DMS Field Code");
        PlaceHolderValueList := PlaceHolderValue.Split(DocStorageSetup."Multivalue Separator");

        if not PlaceHolderValueList.Get(1, ChainNo) then
            exit(false);

        if not PlaceHolderValueList.Get(2, EntryNo) then
            exit(false);

        if not AdvPlanningEntry.Get(ChainNo, EntryNo) then
            exit(false);

        SourceRecord.GetTable(AdvPlanningEntry);
        exit(true);
    end;
    #endregion
    #region GetTransaction

    var
        DocStorageSetup: Record KVSDMSDocumentStorageSetup;
        GlobalDocumentStorageProcessor: Codeunit KVSDMSDocumentStorageProcessor;
        ResultList: List of [Text];
        InitializedStorageSetup: Boolean;

    local procedure GetTransaction(var SourceTable: RecordRef; var Result: Text)
    begin
        case SourceTable.Number of
            Database::"Sales Header":
                GetTransactionsFromSalesHeader(SourceTable, Result);
            Database::"Purchase Header":
                GetTransactionsFromPurchaseHeader(SourceTable, Result);
            Database::"Purchase Header Archive":
                GetTransactionsFromPurchaseArchive(SourceTable, Result);
            Database::"Sales Shipment Header":
                GetTransactionsFromSalesShipment(SourceTable, Result);
            Database::"Sales Invoice Header":
                GetTransactionsFromSalesInvoice(SourceTable, Result);
            Database::"Sales Cr.Memo Header":
                GetTransactionsFromSalesCrMemo(SourceTable, Result);
            Database::"Purch. Rcpt. Header":
                GetTransactionsFromPurchaseRcpt(SourceTable, Result);
            Database::"Purch. Inv. Header":
                GetTransactionsFromPurchaseInvoice(SourceTable, Result);
            Database::"Purch. Cr. Memo Hdr.":
                GetTransactionsFromPurchaseCrMemoHeader(SourceTable, Result);
            Database::"Return Shipment Header":
                GetTransactionsFromReturnShipmentHeader(SourceTable, Result);
            Database::"Return Receipt Header":
                GetTransactionsFromReturnRcptHeader(SourceTable, Result);

        end;
    end;

    local procedure GetTransactionsFromReturnRcptHeader(var SourceTable: RecordRef; var Result: Text)
    var
        ReturnRcptHeader: Record "Return Shipment Header";
        ReturnRcptLine: Record "Return Shipment Line";
    begin
        Clear(ResultList);
        SourceTable.SetTable(ReturnRcptHeader);
        if ReturnRcptHeader."No." <> '' then
            AddValueToResult(Result, ReturnRcptHeader."No.");

        if ReturnRcptHeader."Return Order No." <> '' then
            AddValueToResult(Result, ReturnRcptHeader."Return Order No.");

        ReturnRcptLine.SetRange("Document No.", ReturnRcptHeader."No.");
        if not ReturnRcptLine.FindSet() then
            exit;

        repeat
            if ReturnRcptLine."Return Order No." <> '' then
                AddValueToResult(Result, ReturnRcptLine."Return Order No.");

            if ReturnRcptLine."Blanket Order No." <> '' then
                AddValueToResult(Result, ReturnRcptLine."Blanket Order No.");
        until ReturnRcptLine.Next() = 0;
    end;

    local procedure GetTransactionsFromReturnShipmentHeader(var SourceTable: RecordRef; var Result: Text)
    var
        ReturnShipmentHeader: Record "Return Shipment Header";
        ReturnShipmentLine: Record "Return Shipment Line";
    begin
        Clear(ResultList);
        SourceTable.SetTable(ReturnShipmentHeader);
        if ReturnShipmentHeader."No." <> '' then
            AddValueToResult(Result, ReturnShipmentHeader."No.");

        if ReturnShipmentHeader."Return Order No." <> '' then
            AddValueToResult(Result, ReturnShipmentHeader."Return Order No.");

        ReturnShipmentLine.SetRange("Document No.", ReturnShipmentHeader."No.");
        if not ReturnShipmentLine.FindSet() then
            exit;

        repeat
            if ReturnShipmentLine."Return Order No." <> '' then
                AddValueToResult(Result, ReturnShipmentLine."Return Order No.");

            if ReturnShipmentLine."Blanket Order No." <> '' then
                AddValueToResult(Result, ReturnShipmentLine."Blanket Order No.");
        until ReturnShipmentLine.Next() = 0;
    end;

    local procedure GetTransactionsFromPurchaseCrMemoHeader(var SourceTable: RecordRef; var Result: Text)
    var
        PurchCrMemoHeader: Record "Purch. Cr. Memo Hdr.";
        PurchCrMemoLine: Record "Purch. Cr. Memo Line";
    begin
        Clear(ResultList);
        SourceTable.SetTable(PurchCrMemoHeader);
        if PurchCrMemoHeader."No." <> '' then
            AddValueToResult(Result, PurchCrMemoHeader."No.");
        if PurchCrMemoHeader."Return Order No." <> '' then
            AddValueToResult(Result, PurchCrMemoHeader."Return Order No.");
        if PurchCrMemoHeader."Pre-Assigned No." <> '' then
            AddValueToResult(Result, PurchCrMemoHeader."Pre-Assigned No.");
        PurchCrMemoLine.SetRange("Document No.", PurchCrMemoHeader."No.");
        if not PurchCrMemoLine.FindSet() then
            exit;
        repeat
            if PurchCrMemoLine."Order No." <> '' then
                AddValueToResult(Result, PurchCrMemoLine."Order No.");
            if PurchCrMemoLine."Return Shipment No." <> '' then
                AddValueToResult(Result, PurchCrMemoLine."Return Shipment No.");
            if PurchCrMemoLine."Blanket Order No." <> '' then
                AddValueToResult(Result, PurchCrMemoLine."Blanket Order No.");
        until PurchCrMemoLine.Next() = 0;
    end;

    local procedure GetTransactionsFromPurchaseInvoice(var SourceTable: RecordRef; var Result: Text)
    var
        PurchInvHeader: Record "Purch. Inv. Header";
        PurchInvLine: Record "Purch. Inv. Line";
    begin
        Clear(ResultList);
        SourceTable.SetTable(PurchInvHeader);
        if PurchInvHeader."No." <> '' then
            AddValueToResult(Result, PurchInvHeader."No.");

        if PurchInvHeader."Quote No." <> '' then
            AddValueToResult(Result, PurchInvHeader."Quote No.");

        if PurchInvHeader."Order No." <> '' then
            AddValueToResult(Result, PurchInvHeader."Order No.");

        if PurchInvHeader."Pre-Assigned No." <> '' then
            AddValueToResult(Result, PurchInvHeader."Pre-Assigned No.");

        PurchInvLine.SetRange("Document No.", PurchInvHeader."No.");
        if not PurchInvLine.FindSet() then
            exit;

        repeat
            if PurchInvLine."Order No." <> '' then
                AddValueToResult(Result, PurchInvLine."Order No.");

            if PurchInvLine."Receipt No." <> '' then
                AddValueToResult(Result, PurchInvLine."Receipt No.");

            if PurchInvLine."Blanket Order No." <> '' then
                AddValueToResult(Result, PurchInvLine."Blanket Order No.");
        until PurchInvLine.Next() = 0;
    end;

    local procedure GetTransactionsFromPurchaseRcpt(var SourceTable: RecordRef; var Result: Text)
    var
        PurchRcptHeader: Record "Purch. Rcpt. Header";
        PurchRcptLine: Record "Purch. Rcpt. Line";
    begin
        Clear(ResultList);
        SourceTable.SetTable(PurchRcptHeader);
        if PurchRcptHeader."No." <> '' then
            AddValueToResult(Result, PurchRcptHeader."No.");

        if PurchRcptHeader."Quote No." <> '' then
            AddValueToResult(Result, PurchRcptHeader."Quote No.");

        if PurchRcptHeader."Order No." <> '' then
            AddValueToResult(Result, PurchRcptHeader."Order No.");

        PurchRcptLine.SetRange("Document No.", PurchRcptHeader."No.");
        if not PurchRcptLine.FindSet() then
            exit;

        repeat
            if PurchRcptLine."Order No." <> '' then
                AddValueToResult(Result, PurchRcptLine."Order No.");

            if PurchRcptLine."Sales Order No." <> '' then
                AddValueToResult(Result, PurchRcptLine."Sales Order No.");

            if PurchRcptLine."Blanket Order No." <> '' then
                AddValueToResult(Result, PurchRcptLine."Blanket Order No.");
        until PurchRcptLine.Next() = 0;
    end;

    local procedure GetTransactionsFromSalesCrMemo(var SourceTable: RecordRef; var Result: Text)
    var
        SalesCrMemoHeader: Record "Sales Cr.Memo Header";
        SalesCrMemoLine: Record "Sales Cr.Memo Line";
    begin
        Clear(ResultList);
        SourceTable.SetTable(SalesCrMemoHeader);
        if SalesCrMemoHeader."No." <> '' then
            AddValueToResult(Result, SalesCrMemoHeader."No.");

        if SalesCrMemoHeader."Pre-Assigned No." <> '' then
            AddValueToResult(Result, SalesCrMemoHeader."Pre-Assigned No.");

        if SalesCrMemoHeader."Return Order No." <> '' then
            AddValueToResult(Result, SalesCrMemoHeader."Return Order No.");

        SalesCrMemoLine.SetRange("Document No.", SalesCrMemoHeader."No.");
        if not SalesCrMemoLine.FindSet() then
            exit;

        repeat
            if SalesCrMemoLine."Order No." <> '' then
                AddValueToResult(Result, SalesCrMemoLine."Order No.");

            if SalesCrMemoLine."Return Receipt No." <> '' then
                AddValueToResult(Result, SalesCrMemoLine."Return Receipt No.");

            if SalesCrMemoLine."Blanket Order No." <> '' then
                AddValueToResult(Result, SalesCrMemoLine."Blanket Order No.");
        until SalesCrMemoLine.Next() = 0;
    end;

    local procedure GetTransactionsFromSalesInvoice(var SourceTable: RecordRef; var Result: Text)
    var
        SalesInvoiceHeader: Record "Sales Invoice Header";
        SalesInvoiceLine: Record "Sales Invoice Line";
    begin
        Clear(ResultList);
        SourceTable.SetTable(SalesInvoiceHeader);
        if SalesInvoiceHeader."No." <> '' then
            AddValueToResult(Result, SalesInvoiceHeader."No.");

        if SalesInvoiceHeader."Quote No." <> '' then
            AddValueToResult(Result, SalesInvoiceHeader."Quote No.");

        if SalesInvoiceHeader."Order No." <> '' then
            AddValueToResult(Result, SalesInvoiceHeader."Order No.");

        if SalesInvoiceHeader."Pre-Assigned No." <> '' then
            AddValueToResult(Result, SalesInvoiceHeader."Pre-Assigned No.");

        SalesInvoiceLine.SetRange("Document No.", SalesInvoiceHeader."No.");
        if not SalesInvoiceLine.FindSet() then
            exit;

        repeat
            if SalesInvoiceLine."Order No." <> '' then
                AddValueToResult(Result, SalesInvoiceLine."Order No.");

            if SalesInvoiceLine."Shipment No." <> '' then
                AddValueToResult(Result, SalesInvoiceLine."Shipment No.");

            if SalesInvoiceLine."Blanket Order No." <> '' then
                AddValueToResult(Result, SalesInvoiceLine."Blanket Order No.");

            if SalesInvoiceLine."Job No." <> '' then
                AddValueToResult(Result, SalesInvoiceLine."Job No.");
        until SalesInvoiceLine.Next() = 0;
    end;

    local procedure GetTransactionsFromSalesShipment(var SourceTable: RecordRef; var Result: Text)
    var
        SalesShipmentHeader: Record "Sales Shipment Header";
        SalesShipmentLine: Record "Sales Shipment Line";
    begin
        Clear(ResultList);
        SourceTable.SetTable(SalesShipmentHeader);
        if SalesShipmentHeader."No." <> '' then
            AddValueToResult(Result, SalesShipmentHeader."No.");

        if SalesShipmentHeader."Quote No." <> '' then
            AddValueToResult(Result, SalesShipmentHeader."Quote No.");

        if SalesShipmentHeader."Order No." <> '' then
            AddValueToResult(Result, SalesShipmentHeader."Order No.");

        SalesShipmentLine.SetRange("Document No.", SalesShipmentHeader."No.");
        if not SalesShipmentLine.FindSet() then
            exit;

        repeat
            if SalesShipmentLine."Order No." <> '' then
                AddValueToResult(Result, SalesShipmentLine."Order No.");

            if SalesShipmentLine."Purchase Order No." <> '' then
                AddValueToResult(Result, SalesShipmentLine."Purchase Order No.");

            if SalesShipmentLine."Blanket Order No." <> '' then
                AddValueToResult(Result, SalesShipmentLine."Blanket Order No.");
        until SalesShipmentLine.Next() = 0;
    end;

    local procedure GetTransactionsFromSalesHeader(var SourceTable: RecordRef; var Result: Text)
    var
        SalesHeader: Record "Sales Header";
        SalesLine: Record "Sales Line";
    begin
        Clear(ResultList);
        SourceTable.SetTable(SalesHeader);
        if SalesHeader."No." <> '' then
            AddValueToResult(Result, SalesHeader."No.");

        if SalesHeader."Quote No." <> '' then
            AddValueToResult(Result, SalesHeader."Quote No.");

        if SalesHeader."Return Receipt No." <> '' then
            AddValueToResult(Result, SalesHeader."Return Receipt No.");

        SalesLine.SetRange("Document Type", SalesHeader."Document Type");
        SalesLine.SetRange("Document No.", SalesHeader."No.");
        if not SalesLine.FindSet() then
            exit;

        repeat
            if SalesLine."Shipment No." <> '' then
                AddValueToResult(Result, SalesLine."Shipment No.");

            if SalesLine."Purchase Order No." <> '' then
                AddValueToResult(Result, SalesLine."Purchase Order No.");

            if SalesLine."Blanket Order No." <> '' then
                AddValueToResult(Result, SalesLine."Blanket Order No.");

            if SalesLine."Return Receipt No." <> '' then
                AddValueToResult(Result, SalesLine."Return Receipt No.");
        until SalesLine.Next() = 0;
    end;

    local procedure GetTransactionsFromPurchaseHeader(var SourceTable: RecordRef; var Result: Text)
    var
        PurchaseHeader: Record "Purchase Header";
        PurchaseLine: Record "Purchase Line";
        GuaranteeStatment: Record "HISGuarantee Statement";
        PurchRcptLine: Record "Purch. Rcpt. Line";
        PurchInvLine: Record "Purch. Inv. Line";
    begin
        Clear(ResultList);
        SourceTable.SetTable(PurchaseHeader);
        if PurchaseHeader."No." <> '' then begin
            AddValueToResult(Result, PurchaseHeader."No.");
            GuaranteeStatment.SetRange("Order No.", PurchaseHeader."No.");
            if GuaranteeStatment.FindSet() then
                repeat
                    AddValueToResult(Result, GuaranteeStatment."No.");
                until GuaranteeStatment.Next() = 0;
        end;

        if PurchaseHeader."Quote No." <> '' then
            AddValueToResult(Result, PurchaseHeader."Quote No.");

        if PurchaseHeader."Return Shipment No." <> '' then
            AddValueToResult(Result, PurchaseHeader."Return Shipment No.");

        if PurchaseHeader."Last Posting No." <> '' then
            AddValueToResult(Result, PurchaseHeader."Last Posting No.");

        PurchInvLine.SetRange("Order No.", PurchaseHeader."No.");
        PurchInvLine.SetRange("Buy-from Vendor No.", PurchaseHeader."Buy-from Vendor No.");
        if PurchInvLine.FindSet() then
            repeat
                AddValueToResult(Result, PurchInvLine."Document No.");
            until PurchInvLine.Next() = 0;

        PurchRcptLine.SetRange("Order No.", PurchaseHeader."No.");
        PurchRcptLine.SetRange("Buy-from Vendor No.", PurchaseHeader."Buy-from Vendor No.");
        if PurchRcptLine.FindSet() then
            repeat
                AddValueToResult(Result, PurchRcptLine."Document No.");
            until PurchRcptLine.Next() = 0;

        PurchaseLine.SetRange("Document Type", PurchaseHeader."Document Type");
        PurchaseLine.SetRange("Document No.", PurchaseHeader."No.");
        if not PurchaseLine.FindSet() then
            exit;

        repeat
            if PurchaseLine."Receipt No." <> '' then
                AddValueToResult(Result, PurchaseLine."Receipt No.");

            if PurchaseLine."Return Shipment No." <> '' then
                AddValueToResult(Result, PurchaseLine."Return Shipment No.");

            if PurchaseLine."Sales Order No." <> '' then
                AddValueToResult(Result, PurchaseLine."Sales Order No.");

            if PurchaseLine."Blanket Order No." <> '' then
                AddValueToResult(Result, PurchaseLine."Blanket Order No.");

            if PurchaseLine."Order No." <> '' then
                AddValueToResult(Result, PurchaseLine."Order No.");
        until PurchaseLine.Next() = 0;
    end;

    local procedure GetTransactionsFromPurchaseArchive(var SourceTable: RecordRef; var Result: Text)
    var
        PurchaseHeaderArchive: Record "Purchase Header Archive";
        PurchaseLineArchive: Record "Purchase Line Archive";
        GuaranteeStatment: Record "HISGuarantee Statement";
        PurchRcptLine: Record "Purch. Rcpt. Line";
        PurchInvLine: Record "Purch. Inv. Line";
    begin
        Clear(ResultList);
        SourceTable.SetTable(PurchaseHeaderArchive);
        if PurchaseHeaderArchive."No." <> '' then begin
            AddValueToResult(Result, PurchaseHeaderArchive."No.");
            GuaranteeStatment.SetRange("Order No.", PurchaseHeaderArchive."No.");
            if GuaranteeStatment.FindSet() then
                repeat
                    AddValueToResult(Result, GuaranteeStatment."No.");
                until GuaranteeStatment.Next() = 0;
        end;
        if PurchaseHeaderArchive."Purchase Quote No." <> '' then
            AddValueToResult(Result, PurchaseHeaderArchive."Purchase Quote No.");

        if PurchaseHeaderArchive."Return Shipment No." <> '' then
            AddValueToResult(Result, PurchaseHeaderArchive."Return Shipment No.");

        if PurchaseHeaderArchive."Last Posting No." <> '' then
            AddValueToResult(Result, PurchaseHeaderArchive."Last Posting No.");

        PurchInvLine.SetRange("Order No.", PurchaseHeaderArchive."No.");
        PurchInvLine.SetRange("Buy-from Vendor No.", PurchaseHeaderArchive."Buy-from Vendor No.");
        if PurchInvLine.FindSet() then
            repeat
                AddValueToResult(Result, PurchInvLine."Document No.");
            until PurchInvLine.Next() = 0;

        PurchRcptLine.SetRange("Order No.", PurchaseHeaderArchive."No.");
        PurchRcptLine.SetRange("Buy-from Vendor No.", PurchaseHeaderArchive."Buy-from Vendor No.");
        if PurchRcptLine.FindSet() then
            repeat
                AddValueToResult(Result, PurchRcptLine."Document No.");
            until PurchRcptLine.Next() = 0;

        PurchaseLineArchive.SetRange("Document Type", PurchaseHeaderArchive."Document Type");
        PurchaseLineArchive.SetRange("Document No.", PurchaseHeaderArchive."No.");
        if not PurchaseLineArchive.FindSet() then
            exit;

        repeat
            if PurchaseLineArchive."Receipt No." <> '' then
                AddValueToResult(Result, PurchaseLineArchive."Receipt No.");

            if PurchaseLineArchive."Return Shipment No." <> '' then
                AddValueToResult(Result, PurchaseLineArchive."Return Shipment No.");

            if PurchaseLineArchive."Sales Order No." <> '' then
                AddValueToResult(Result, PurchaseLineArchive."Sales Order No.");

            if PurchaseLineArchive."Blanket Order No." <> '' then
                AddValueToResult(Result, PurchaseLineArchive."Blanket Order No.");
        until PurchaseLineArchive.Next() = 0;
    end;

    local procedure AddValueToResult(var Result: Text; NewValue: Text)
    begin
        if ResultList.Contains(NewValue) then
            exit;

        if Result <> '' then
            Result += GetMultiValueSeperator();

        Result += NewValue;
        ResultList.Add(NewValue);
    end;

    local procedure GetMultiValueSeperator(): Text;
    begin
        GetDocStorageSetup();
        exit(DocStorageSetup."Multivalue Separator");
    end;

    local procedure GetDocStorageSetup()
    begin
        if not InitializedStorageSetup then begin
            DocStorageSetup.Get();
            DocStorageSetup.TestField("Multivalue Separator");
            InitializedStorageSetup := true;
        end;
    end;

    local procedure UpdateTagsForAdvancePlanningEntry(Rec: Record "KVSADVAdvance Planning Entry")
    var
        SearchDefinition: Record KVSDMSDocSearchDefinition;
        StorageDefintion: Record KVSDMSStorageDefinition;
        RecRef: RecordRef;
    begin
        RecRef.GetTable(Rec);
        GetDocStorageSetup();
        FindStorageDefinitionForAdvancePlaningEntry(StorageDefintion);
        FindSearchDefinitionForAdvancePlaningEntry(SearchDefinition);
        GlobalDocumentStorageProcessor.UpdateTagsForAllFilesRelatedToRecord(RecRef, StorageDefintion, SearchDefinition, true);
    end;

    local procedure FindSearchDefinitionForAdvancePlaningEntry(var SearchDefinition: Record KVSDMSDocSearchDefinition)
    begin
        DocStorageSetup.TestField("HISSearch Def. Adv. Contr.");
        SearchDefinition.Get(DocStorageSetup."HISSearch Def. Adv. Contr.");
    end;

    local procedure FindStorageDefinitionForAdvancePlaningEntry(var StorageDefinition: Record KVSDMSStorageDefinition)
    begin
        DocStorageSetup.TestField("HISStorage Def. Adv. Contr.");
        StorageDefinition.Get(DocStorageSetup."HISStorage Def. Adv. Contr.");
    end;
    #endregion

    #region Subscriber
    [EventSubscriber(ObjectType::Table, Database::"KVSADVAdvance Planning Entry", OnAfterInsertEvent, '', false, false)]
    local procedure UpdateDMSTagsForAdvPlanningEntryOnAfterInsert(var Rec: Record "KVSADVAdvance Planning Entry")
    begin
        UpdateTagsForAdvancePlanningEntry(Rec);
    end;

    [EventSubscriber(ObjectType::Table, Database::"KVSADVAdvance Planning Entry", OnAfterDeleteEvent, '', false, false)]
    local procedure UpdateDMSTagsForAdvPlanningEntryOnAfterDelete(var Rec: Record "KVSADVAdvance Planning Entry")
    begin
        UpdateTagsForAdvancePlanningEntry(Rec);
    end;

    [EventSubscriber(ObjectType::Table, Database::"KVSADVAdvance Planning Entry", OnAfterModifyEvent, '', false, false)]
    local procedure UpdateDMSTagsForAdvPlanningEntryOnAfterModify(var Rec: Record "KVSADVAdvance Planning Entry"; var xRec: Record "KVSADVAdvance Planning Entry")
    begin
        if Rec."HISCustomer Reference No." = xRec."HISCustomer Reference No." then
            exit;

        UpdateTagsForAdvancePlanningEntry(xRec);
        UpdateTagsForAdvancePlanningEntry(Rec);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::KVSDMSDocumentStorageProcessor, 'OnAfterShowEditManuallyTagsForFile', '', true, false)]
    local procedure UpdateTagsToReplaceDocumentStorageProcessorOnAfterShowEditManuallyTagsForFile(var Tags: Dictionary of [Text, Text])
    begin
        UpdateTagsToReplace(Tags);
    end;
    #endregion
}