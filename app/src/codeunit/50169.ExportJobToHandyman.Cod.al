codeunit 50169 "HISExport Job To Handyman"
{
    procedure CheckAndExportToHandyman(var JobPSPLine: Record KVSPSAJobPSPLine; Job: Record Job)
    var
        OrderStatus: Integer;
        LoginId: Text;
        ApiAccessToken: Text;
        HttpStatusCode: Integer;
        ErrTxt: Text;
        UpdateConfirmLbl: Label 'An active order for project %1 already exists in Handyman. Do you want to update it?';
        NewOrderConfirmLbl: Label 'A completed order for project %1 already exists in Handyman. Do you want to create a new order?';
        ErrorCreatingTokenLbl: Label 'Failed to create Handyman API token:\HTTP status code: %1\Error: %2';
    begin
        if not HandymanSetup.Get() then
            exit;
        if not HandymanSetup.HISCheckExistingOrders then begin
            ExportToHandyman(JobPSPLine, Job);
            exit;
        end;

        // Create API token before querying orders
        LoginId := Format(CreateGuid());
        if not HMAPIMgmtCu.CreateAccessToken(ApiAccessToken, HttpStatusCode, ErrTxt, LoginId) then
            Error(ErrorCreatingTokenLbl, HttpStatusCode, ErrTxt);

        OrderStatus := CheckHandymanOrderExists(Job."No.", Job."Sell-to Customer No.", JobPSPLine."HISInstallation Site");

        // Release token after query - ExportToHandyman will create its own token
        HMAPIMgmtCu.ReleaseAccessToken(ApiAccessToken, HttpStatusCode, ErrTxt);

        case OrderStatus of
            1:  // Active order exists -> ask user to confirm update
                if not Confirm(UpdateConfirmLbl, false, Job."No.") then
                    exit;
            2:  // Completed order exists -> ask user to confirm new order
                if not Confirm(NewOrderConfirmLbl, false, Job."No.") then
                    exit;
        // 0: no order exists -> proceed without confirmation
        end;

        ExportToHandyman(JobPSPLine, Job);
    end;

    local procedure CheckHandymanOrderExists(JobNo: Code[20]; CustomerNo: Code[20]; InstallationSite: Code[10]): Integer
    // Returns: 0 = no order found, 1 = active order found, 2 = completed order found
    begin
        if GetHandymanOrdersForJob(JobNo, CustomerNo, InstallationSite, 1).Count > 0 then
            exit(1);
        if GetHandymanOrdersForJob(JobNo, CustomerNo, InstallationSite, 2).Count > 0 then
            exit(2);
        exit(0);
    end;

    local procedure GetHandymanOrdersForJob(JobNo: Code[20]; CustomerNo: Code[20]; InstallationSite: Code[10]; Status: Integer): JsonArray
    var
        GSGOrderAPIHandler: Codeunit "GSG Orders API Handler";
        GSGCustAPIHandler: Codeunit "GSG Cust/Supplier API Handler";
        APIParamDebugInput: Page "HISAPIParamDebugInput";
        XMLDebugPreview: Page "HISXMLDebugPreview";
        AllOrders: JsonArray;
        AllOrdersJson: Text;
        AllCustomers: JsonArray;
        FilteredOrders: JsonArray;
        OrderToken: JsonToken;
        OrderObject: JsonObject;
        HeadToken: JsonToken;
        HeadObject: JsonObject;
        MainOrderToken: JsonToken;
        CustToken: JsonToken;
        CustObject: JsonObject;
        HSIdToken: JsonToken;
        HandymanCustomerId: Integer;
        Param: Text;
        CustParam: Text;
        // TODO: Verify if installationId must be numeric - HISInstallation Site in BC is Code[10] (text)
        // For initial testing, installationId is omitted to isolate potential type mismatch issues
        // TODO: Re-add &installationId=%3 once confirmed that the value format is correct
        ParamLbl: Label 'status=%1&customerId=%2', locked = true;
        CustParamLbl: Label 'externalID=%1', locked = true;
    begin
        CustParam := StrSubstNo(CustParamLbl, CustomerNo);
        AllCustomers := GSGCustAPIHandler.GetCustomersJsonArray(CustParam);

        if AllCustomers.Count = 0 then
            Error('No Handyman customer found for Customer No. %1', CustomerNo);
        AllCustomers.Get(0, CustToken);
        CustObject := CustToken.AsObject();
        if not CustObject.Get('HSId', HSIdToken) then
            Error('No Handyman Customer ID found for Customer No. %1', CustomerNo);
        HandymanCustomerId := HSIdToken.AsValue().AsInteger();
        if HandymanSetup.xmlDebugMode then
            Message('Handyman Customer ID for Customer %1: %2', CustomerNo, HandymanCustomerId);

        Param := StrSubstNo(ParamLbl, Format(Status), Format(HandymanCustomerId));
        if HandymanSetup.xmlDebugMode then begin
            APIParamDebugInput.SetParam(Param);
            APIParamDebugInput.LookupMode(true);
            if APIParamDebugInput.RunModal() = Action::LookupOK then
                Param := APIParamDebugInput.GetParam()
            else
                Error('');
        end;
        AllOrders := GSGOrderAPIHandler.GetAllOrdersJsonArray(Param);

        if HandymanSetup.xmlDebugMode then begin
            AllOrders.WriteTo(AllOrdersJson);
            XMLDebugPreview.SetXMLContent(AllOrdersJson);
            XMLDebugPreview.LookupMode(true);
            XMLDebugPreview.RunModal();
        end;

        foreach OrderToken in AllOrders do begin
            OrderObject := OrderToken.AsObject();
            if OrderObject.Get('OrderHead', HeadToken) then begin
                HeadObject := HeadToken.AsObject();
                if HeadObject.Get('MainOrder', MainOrderToken) then
                    if MainOrderToken.AsValue().AsText() = JobNo then
                        FilteredOrders.Add(OrderToken);
            end;
        end;

        exit(FilteredOrders);
    end;

    procedure ExportToHandyman(var JobPSPLine: Record KVSPSAJobPSPLine; Job: Record Job)
    var
        GroupedPSPLine: Record KVSPSAJobPSPLine;
        ProcessedKey: Text;
        InstallationSite: Code[10];
        OrderCategoryCode: Code[20];
        SingleOrderCounter: Integer;
    begin
        if not HandymanSetup.Get() then
            exit;
        HandymanSetup.TestField("File Extension");

        if not Job.Get(JobPSPLine."Job No.") then
            exit;

        // Iterate distinct InstallationSite + OrderCategoryCode combinations
        GroupedPSPLine.CopyFilters(JobPSPLine);
        if not GroupedPSPLine.FindSet() then
            exit;

        repeat
            InstallationSite := GroupedPSPLine."HISInstallation Site";
            OrderCategoryCode := GroupedPSPLine.HISOrderCategoryCode;
            ProcessedKey := InstallationSite + '|' + OrderCategoryCode;

            if not IsKeyProcessed(ProcessedKey) then begin
                MarkKeyProcessed(ProcessedKey);
                if IsSingleOrder(OrderCategoryCode) then begin
                    // Each PSP line in this group gets its own order with counter
                    SingleOrderCounter := 0;
                    JobPSPLine.SetRange("HISInstallation Site", InstallationSite);
                    JobPSPLine.SetRange(HISOrderCategoryCode, OrderCategoryCode);
                    if JobPSPLine.FindSet() then
                        repeat
                            SingleOrderCounter += 1;
                            ExportSingleOrder(JobPSPLine, Job, SingleOrderCounter);
                        until JobPSPLine.Next() = 0;
                end else begin
                    // Bundle all PSP lines of this group into one order
                    JobPSPLine.SetRange("HISInstallation Site", InstallationSite);
                    JobPSPLine.SetRange(HISOrderCategoryCode, OrderCategoryCode);
                    ExportBundledOrder(JobPSPLine, Job);
                end;
                // Reset filters for next iteration
                JobPSPLine.CopyFilters(GroupedPSPLine);
            end;
        until GroupedPSPLine.Next() = 0;

        ClearProcessedKeys();
    end;

    local procedure ExportSingleOrder(var JobPSPLine: Record KVSPSAJobPSPLine; Job: Record Job; Counter: Integer)
    var
        OrderNo: Text[20];
    begin
        OrderNo := BuildOrderNo(JobPSPLine."Job No.", JobPSPLine."HISInstallation Site", JobPSPLine.HISOrderCategoryCode, Counter);
        BuildAndSendXml(JobPSPLine, Job, OrderNo);
        MarkPSPLineExported(JobPSPLine);
    end;

    local procedure ExportBundledOrder(var JobPSPLine: Record KVSPSAJobPSPLine; Job: Record Job)
    var
        FirstLine: Record KVSPSAJobPSPLine;
        OrderNo: Text[20];
    begin
        FirstLine.CopyFilters(JobPSPLine);
        FirstLine.FindFirst();
        OrderNo := BuildOrderNo(FirstLine."Job No.", FirstLine."HISInstallation Site", FirstLine.HISOrderCategoryCode, 0);
        BuildAndSendXml(JobPSPLine, Job, OrderNo);
        if JobPSPLine.FindSet() then
            repeat
                MarkPSPLineExported(JobPSPLine);
            until JobPSPLine.Next() = 0;
    end;

    local procedure BuildOrderNo(JobNo: Code[20]; InstallationSite: Code[10]; OrderCategoryCode: Code[20]; Counter: Integer): Text[20]
    var
        OrderCategory: Record "HISOrder Category";
        Result: Text;
    begin
        if OrderCategoryCode <> '' then begin
            OrderCategory.Get(OrderCategoryCode);
            Result := JobNo + '-' + InstallationSite + '-' + Format(OrderCategory."Internal ID");
            if Counter > 0 then
                Result := Result + '-' + Format(Counter);
        end else
            Result := JobNo + '-' + InstallationSite;

        exit(CopyStr(Result, 1, 20));
    end;

    local procedure BuildAndSendXml(var JobPSPLine: Record KVSPSAJobPSPLine; Job: Record Job; OrderNo: Text[20])
    var
        FirstPSPLine: Record KVSPSAJobPSPLine;
        loginIdLOC: Text;
        apiAccessTokenLOC: Text;
        httpResponseStatusCodeLOC: Integer;
        errTxtLOC: Text;
        erroroWhileCreatingAccessTokenLbl: Label 'An error occured during the login to Handyman API Connect:\HTTP status code:%1\Error text:%2', comment = 'de-DE=Beim Login in Handyman API Connect ist ein Fehler aufgetreten:\HTTP Status Code: %1\Fehlertext:%2';
        errorWhileTokenReleaseLbl: Label 'An error occured during release of current token:\HTTP status code:%1\Error text:%2', comment = 'de-DE=Beim Freigeben des aktuellen Tokens ist ein Fehler aufgetreten:\HTTP Status Code: %1\Fehlertext:%2';
        erroroWhileSendingFileLbl: Label 'An error occured during sending the XML file to Handyman API Connect:\HTTP status code:%1\Error text:%2', comment = 'de-DE=Beim Senden der XML Datei an Handyman API Connect ist ein Fehler aufgetreten:\HTTP Status Code: %1\Fehlertext:%2';
        fileTypeOption: Option Settings,Departments,Groups,ChecklistDefinitions,Categories,DictionaryDefinitions,Employees,SalaryCodes,ItemNoTypesWithGroupingStructure,WholesalersAndItems,StoresAndStoreContents,StoreMovements,Customers,Packages,ContentListsAndPurchaseOrders,SitesAndEquipments,"Order";
        customerCatatoryNameLbl: Text;
        tmpTxt: Text;
        customerBlockedLbl: Label '%1_%2', locked = true;
        languageCodeLbl: Label '[%1]', locked = true;
    begin
        XmlDocument.ReadFrom(XMLVersionLbl + '<OrderList/>', DocProj);
        DocProj.GetRoot(RootNode);

        FirstPSPLine.CopyFilters(JobPSPLine);
        FirstPSPLine.FindFirst();

        ShipToAddress.Reset();
        ShipToAddress.Get(Job."Sell-to Customer No.", FirstPSPLine."HISInstallation Site");

        XmlMgmt.AddElement(RootNode, 'Order', '', '', OrderNode);
        XmlMgmt.AddElement(OrderNode, 'OrderNo', OrderNo, '', TempNode);
        XmlMgmt.AddElement(OrderNode, 'OrderHead', '', '', OrderHeadNode);
        Evaluate(TempDateTime, Format(Job."Creation Date"));
        XmlMgmt.AddElement(OrderHeadNode, 'OrderDate', ExportCodeUnit.TimeDateHM(TempDateTime), '', TempNode);
        XmlMgmt.AddElement(OrderHeadNode, 'OrderType', Format(10), '', TempNode);
        XmlMgmt.AddElement(OrderHeadNode, 'Requisition', FirstPSPLine."Step Code", '', TempNode);

        if not Job."GSG_Exported to Handyman" then
            case HandymanSetup.FreeOrder of
                HandymanSetup.FreeOrder::"Yes":
                    XmlMgmt.AddElement(OrderHeadNode, 'FreeOrder', '1', '', TempNode);
                HandymanSetup.FreeOrder::"No":
                    XmlMgmt.AddElement(OrderHeadNode, 'FreeOrder', '0', '', TempNode);
            end;

        XmlMgmt.AddElement(OrderHeadNode, 'MainOrder', Job."No.", '', TempNode);
        XmlMgmt.AddElement(OrderHeadNode, 'CustomerReference', Job."Your Reference", '', TempNode);

        if HandymanSetup."Planner Active" then
            XmlMgmt.AddElement(OrderHeadNode, 'ShowInCalendar', '1', '', TempNode);

        XmlMgmt.AddElement(OrderHeadNode, 'CategoryList', '', '', CategoryListNode);
        AddCategoryToXml(FirstPSPLine.HISOrderCategoryCode, Job);

        XmlMgmt.AddElement(OrderHeadNode, 'Message', '', '', TempNode);
        Clear(Telephone1);
        if HandymanSetup.CustomerIsInvoiceToCustomer = false then begin
            XmlMgmt.AddElement(OrderHeadNode, 'ContactName', CopyStr(Job."Sell-to Contact", 1, 40), '', TempNode);
            Telephone1 := CopyStr(Job."Sell-to Phone No.", 1, 20);
        end else begin
            XmlMgmt.AddElement(OrderHeadNode, 'ContactName', CopyStr(Job."Bill-to Contact", 1, 40), '', TempNode);
            Telephone1 := CopyStr(Customer."Phone No.", 1, 20);
        end;

        XmlMgmt.AddElement(OrderHeadNode, 'Telephone1', Telephone1, '', TempNode);
        XmlMgmt.AddElement(OrderHeadNode, 'Telephone2', '', '', TempNode);
        XmlMgmt.AddElement(OrderHeadNode, 'Quote', '0', '', TempNode);
        XmlMgmt.AddElement(OrderHeadNode, 'FixedPrice', '0', '', TempNode);
        XmlMgmt.AddElement(OrderHeadNode, 'VATRate', '', '', TempNode);
        XmlMgmt.AddElement(OrderHeadNode, 'EstimatedHours', '0', '', TempNode);
        XmlMgmt.AddElement(OrderHeadNode, 'Manager', Format(Job."KVSPSASalesperson Code"), '', TempNode);
        XmlMgmt.AddElement(OrderHeadNode, 'UseKB1', '0', '', TempNode);
        XmlMgmt.AddElement(OrderHeadNode, 'UseKB2', '0', '', TempNode);
        XmlMgmt.AddElement(OrderHeadNode, 'UsePhase', '0', '', TempNode);
        XmlMgmt.AddElement(OrderHeadNode, 'KBInputRequired', '0', '', TempNode);
        XmlMgmt.AddElement(OrderHeadNode, 'Def_KB1', '', '', TempNode);
        XmlMgmt.AddElement(OrderHeadNode, 'Def_KB2', '', '', TempNode);
        XmlMgmt.AddElement(OrderHeadNode, 'Def_Phase', '', '', TempNode);
        XmlMgmt.AddElement(OrderHeadNode, 'KB_ValueList', '', '', KB_ValueListNode);

        XmlMgmt.AddElement(OrderHeadNode, 'Location', '', '', LocationNode);
        XmlMgmt.AddElement(LocationNode, 'Address1', CopyStr(Format(ShipToAddress.Address), 1, 40), '', TempNode);
        XmlMgmt.AddElement(LocationNode, 'Address2', CopyStr(Format(ShipToAddress."Address 2"), 1, 40), '', TempNode);
        XmlMgmt.AddElement(LocationNode, 'PostalCode', CopyStr(Format(ShipToAddress."Post Code"), 1, 10), '', TempNode);
        XmlMgmt.AddElement(LocationNode, 'PostalArea', CopyStr(Format(ShipToAddress.City), 1, 30), '', TempNode);
        XmlMgmt.AddElement(LocationNode, 'AddressName', CopyStr(Format(ShipToAddress.Name), 1, 60), '', TempNode);
        XmlMgmt.AddElement(LocationNode, 'Address4', Format(ShipToAddress.Code), '', TempNode);
        XmlMgmt.AddElement(LocationNode, 'Country', ExportStdCustCU.GetISOCountryCodeByCountryCode(ShipToAddress."Country/Region Code"), '', TempNode);

        XmlMgmt.AddElement(OrderHeadNode, 'Department', '', '', DepartmentNode);
        XmlMgmt.AddElement(DepartmentNode, 'DepartmentID', Job."KVSPSAResponsibility Center", '', TempNode);

        XmlMgmt.AddElement(OrderNode, 'Customer', '', '', CustomerNode);
        Clear(Telephone1);
        XmlMgmt.AddElement(CustomerNode, 'CustomerNo', Job."Sell-to Customer No.", '', TempNode);
        XmlMgmt.AddElement(CustomerNode, 'Telephone1', '', '', TempNode);
        XmlMgmt.AddElement(CustomerNode, 'Telephone2', '', '', TempNode);

        XmlMgmt.AddElement(CustomerNode, 'AddressList', '', '', AddressListNode);
        XmlMgmt.AddElement(AddressListNode, 'Address', '', '', AddressNode);
        if HandymanSetup.CustomerIsInvoiceToCustomer = false then begin
            XmlMgmt.AddElement(AddressNode, 'AddressID', Job."Sell-to Customer No.", '', TempNode);
            XmlMgmt.AddElement(AddressNode, 'Address1', CopyStr(Format(Job."Sell-to Address"), 1, 40), '', TempNode);
            XmlMgmt.AddElement(AddressNode, 'Address2', CopyStr(Format(Job."Sell-to Address 2"), 1, 40), '', TempNode);
            XmlMgmt.AddElement(AddressNode, 'PostalCode', CopyStr(Format(Job."Sell-to Post Code"), 1, 10), '', TempNode);
            XmlMgmt.AddElement(AddressNode, 'PostalArea', CopyStr(Format(Job."Sell-to City"), 1, 30), '', TempNode);
        end else begin
            XmlMgmt.AddElement(AddressNode, 'AddressID', Customer."No.", '', TempNode);
            XmlMgmt.AddElement(AddressNode, 'Address1', CopyStr(Format(Job."Bill-to Address"), 1, 40), '', TempNode);
            XmlMgmt.AddElement(AddressNode, 'Address2', CopyStr(Format(Job."Bill-to Address 2"), 1, 40), '', TempNode);
            XmlMgmt.AddElement(AddressNode, 'PostalCode', CopyStr(Format(Job."Bill-to Post Code"), 1, 10), '', TempNode);
            XmlMgmt.AddElement(AddressNode, 'PostalArea', CopyStr(Format(Job."Bill-to City"), 1, 30), '', TempNode);
        end;
        XmlMgmt.AddElement(AddressNode, 'Address3', '', '', TempNode);
        XmlMgmt.AddElement(AddressNode, 'Address4', '', '', TempNode);
        if HandymanSetup.CustomerIsInvoiceToCustomer = false then
            XmlMgmt.AddElement(AddressNode, 'Country', ExportStdCustCU.GetISOCountryCodeByCountryCode(Job."Sell-to Country/Region Code"), '', TempNode)
        else
            XmlMgmt.AddElement(AddressNode, 'Country', ExportStdCustCU.GetISOCountryCodeByCountryCode(Job."Bill-to Country/Region Code"), '', TempNode);

        XmlMgmt.AddElement(CustomerNode, 'CategoryList', '', '', CategoryListNode);
        Clear(tmpTxt);
        Clear(customerCatatoryNameLbl);
        if Customer.Blocked <> Customer.Blocked::" " then
            customerCatatoryNameLbl := StrSubstNo(customerBlockedLbl, Customer.FieldCaption(Blocked), Format(Customer.Blocked));
        if (HandymanSetup.AddCustLangToHMCustCatCode) and (Customer."Language Code" <> '') then begin
            tmpTxt := StrSubstNo(languageCodeLbl, Customer."Language Code");
            if StrLen(customerCatatoryNameLbl) + StrLen(tmpTxt) > 30 then
                customerCatatoryNameLbl := CopyStr(customerCatatoryNameLbl, 1, 30 - StrLen(tmpTxt)) + tmpTxt
            else
                customerCatatoryNameLbl := customerCatatoryNameLbl + tmpTxt;
        end;
        if customerCatatoryNameLbl <> '' then begin
            XmlMgmt.AddElement(CategoryListNode, 'Category', '', '', CategoryNode);
            XmlMgmt.AddElement(CategoryNode, 'CategoryName', CopyStr(customerCatatoryNameLbl, 1, 30), '', TempNode);
        end;

        XmlMgmt.AddElement(OrderNode, 'ParticipantList', '', '', ParticipantList);
        XmlMgmt.AddElement(OrderNode, 'OrderDescriptionList', '', '', OrderDescriptionListNode);
        XmlMgmt.AddElement(OrderDescriptionListNode, 'OrderDescription', '', '', OrderDescriptionNode);
        XmlMgmt.AddElement(OrderDescriptionNode, 'HSDescriptionID', Format(0), '', TempNode);
        XmlMgmt.AddElement(OrderDescriptionNode, 'DescriptionID', Job."No.", '', TempNode);
        XmlMgmt.AddElement(OrderDescriptionNode, 'Text', Job.Description, '', TempNode);
        Evaluate(TempDateTime, Format(Today));
        XmlMgmt.AddElement(OrderDescriptionNode, 'DateTime', ExportCodeUnit.TimeDateHM(TempDateTime), '', TempNode);

        XmlMgmt.AddElement(OrderNode, 'MaterialList', '', '', MaterialListNode);
        AddMaterialLinesToXml(JobPSPLine);

        XmlMgmt.AddElement(OrderNode, 'SalaryCodeRegistrationList', '', '', SalaryCodeRegistrationListNode);

        if HandymanSetup.XMLDebugMode then begin
            Commit();
            if not ShowXMLPreview() then
                exit;
        end;

        loginIdLOC := Format(CreateGuid());
        if not HMAPIMgmtCu.CreateAccessToken(apiAccessTokenLOC, httpResponseStatusCodeLOC, errTxtLOC, loginIdLOC) then
            Error(erroroWhileCreatingAccessTokenLbl, Format(httpResponseStatusCodeLOC), errTxtLOC);

        if not HMAPIMgmtCU.SendImportFile(apiAccessTokenLOC, fileTypeOption::Order, DocProj, httpResponseStatusCodeLOC, errTxtLOC) then
            Error(erroroWhileSendingFileLbl, Format(httpResponseStatusCodeLOC), errTxtLOC);

        HandymanSetup.Counter := HandymanSetup.Counter + 1;
        HandymanSetup.Modify();

        HMAPIMgmtCu.ReleaseAccessToken(apiAccessTokenLOC, httpResponseStatusCodeLOC, errTxtLOC);
        if httpResponseStatusCodeLOC <> 200 then
            Error(errorWhileTokenReleaseLbl, httpResponseStatusCodeLOC, errTxtLOC);
    end;

    local procedure AddCategoryToXml(OrderCategoryCode: Code[20]; Job: Record Job)
    var
        OrderCategory: Record "HISOrder Category";

    begin
        if OrderCategoryCode <> '' then begin
            if OrderCategory.Get(OrderCategoryCode) then begin
                XmlMgmt.AddElement(CategoryListNode, 'Category', '', '', CategoryNode);
                XmlMgmt.AddElement(CategoryNode, 'CategoryType', '1', '', TempNode);
                XmlMgmt.AddElement(CategoryNode, 'CategoryID', OrderCategory.Code, '', TempNode);
                XmlMgmt.AddElement(CategoryNode, 'Name', OrderCategory.Description, '', TempNode);
                XmlMgmt.AddElement(CategoryNode, 'Label', HandymanSetup.Label, '', TempNode);
            end;
        end else begin
            // Fallback: legacy HandymanOrderTypeMapping logic
            HandymanOrderTypeMapping.SetRange("Project Type", Job."KVSPSAJob Type");
            HandymanOrderTypeMapping.SetFilter("Handyman Category ID", '<>%1', '');
            if HandymanOrderTypeMapping.FindFirst() then begin
                XmlMgmt.AddElement(CategoryListNode, 'Category', '', '', CategoryNode);
                XmlMgmt.AddElement(CategoryNode, 'CategoryType', '1', '', TempNode);
                case HandymanOrderTypeMapping."Handyman Order Type" of
                    '10':
                        XmlMgmt.AddElement(CategoryNode, 'CategoryID', 'INSTALLATION', '', TempNode);
                    '11':
                        XmlMgmt.AddElement(CategoryNode, 'CategoryID', 'REPARATUR', '', TempNode);
                    '12':
                        XmlMgmt.AddElement(CategoryNode, 'CategoryID', 'WARTUNG', '', TempNode);
                end;
            end;
        end;
    end;

    local procedure AddMaterialLinesToXml(var JobPSPLine: Record KVSPSAJobPSPLine)
    var
        LocalBudgetLine: Record "KVSPSA Job Budget Line";
        LocalPSPLine: Record KVSPSAJobPSPLine;
    begin
        LocalPSPLine.CopyFilters(JobPSPLine);
        if not LocalPSPLine.FindSet() then
            exit;
        repeat
            LocalBudgetLine.SetRange("Job No.", LocalPSPLine."Job No.");
            LocalBudgetLine.SetRange("Job Budget Name", LocalPSPLine."Job Budget Name");
            LocalBudgetLine.SetRange("Version No.", LocalPSPLine."Version No.");
            LocalBudgetLine.SetRange("PSP Line No.", LocalPSPLine."Line No.");
            LocalBudgetLine.SetRange(Type, LocalBudgetLine.Type::Item);
            if LocalBudgetLine.FindSet() then
                repeat
                    XmlMgmt.AddElement(MaterialListNode, 'Material', '', '', MaterialNode);
                    XmlMgmt.AddElement(MaterialNode, 'HSMaterialID', Format(0), '', TempNode);
                    XmlMgmt.AddElement(MaterialNode, 'MaterialID', StrSubstNo('%1%2', Format(LocalBudgetLine."PSP Line No."), Format(LocalBudgetLine."Line No.")), '', TempNode);
                    XmlMgmt.AddElement(MaterialNode, 'StoreNo', LocalBudgetLine."Location Code", '', TempNode);
                    XmlMgmt.AddElement(MaterialNode, 'WholesalerNo', '', '', TempNode);
                    XmlMgmt.AddElement(MaterialNode, 'ItemNo', LocalBudgetLine."No.", '', TempNode);
                    Evaluate(TempDateTime, Format(LocalBudgetLine."Starting Date"));
                    XmlMgmt.AddElement(MaterialNode, 'Date', ExportCodeUnit.TimeDateHM(TempDateTime), '', TempNode);
                    XmlMgmt.AddElement(MaterialNode, 'Description', LocalBudgetLine.Description, '', TempNode);
                    XmlMgmt.AddElement(MaterialNode, 'Unit', CopyStr(LocalBudgetLine."Unit of Measure Code", 1, 4), '', TempNode);
                    if Item.Get(LocalBudgetLine."No.") then begin
                        XmlMgmt.AddElement(MaterialNode, 'Price', Format(LocalBudgetLine."Unit Cost (LCY)", 40, '<Standard Format,9>'), '', TempNode);
                        XmlMgmt.AddElement(MaterialNode, 'CustomerPrice', Format(LocalBudgetLine."Unit Price (LCY)", 40, '<Standard Format,9>'), '', TempNode);
                    end;
                    XmlMgmt.AddElement(MaterialNode, 'VATRate', '0', '', TempNode);
                    XmlMgmt.AddElement(MaterialNode, 'AgreedPrice', Format(1), '', TempNode);
                    LocalBudgetLine.CalcFields(Quantity);
                    XmlMgmt.AddElement(MaterialNode, 'Quantity', '', '', TempNode);
                    XmlMgmt.AddElement(MaterialNode, 'PlannedQuantity', Format(LocalBudgetLine.Quantity), '', TempNode);
                    XmlMgmt.AddElement(MaterialNode, 'Reference', '', '', TempNode);
                    XmlMgmt.AddElement(MaterialNode, 'KB1', '', '', TempNode);
                    XmlMgmt.AddElement(MaterialNode, 'KB2', '', '', TempNode);
                    XmlMgmt.AddElement(MaterialNode, 'Phase', LocalBudgetLine."To-Do No.", '', TempNode);
                    XmlMgmt.AddElement(MaterialNode, 'SerialNo', '', '', TempNode);
                until LocalBudgetLine.Next() = 0;
        until LocalPSPLine.Next() = 0;
    end;

    local procedure MarkPSPLineExported(var JobPSPLine: Record KVSPSAJobPSPLine)
    var
        ConfirmLbl: Label 'Mark PSP line %1 as exported to Handyman?';
    begin
        if HandymanSetup.xmlDebugMode then
            if not Confirm(ConfirmLbl, false, JobPSPLine."Line No.") then
                exit;
        JobPSPLine.HISExported := true;
        JobPSPLine."HISExport to Handyman" := false;
        JobPSPLine.Modify();
    end;

    local procedure IsSingleOrder(OrderCategoryCode: Code[20]): Boolean
    var
        OrderCategory: Record "HISOrder Category";
    begin
        if OrderCategoryCode = '' then
            exit(false);
        if OrderCategory.Get(OrderCategoryCode) then
            exit(OrderCategory."Single Order");
        exit(false);
    end;

    local procedure IsKeyProcessed(MyKey: Text): Boolean
    begin
        exit(ProcessedKeys.Contains(MyKey));
    end;

    local procedure MarkKeyProcessed(MyKey: Text)
    begin
        ProcessedKeys.Add(MyKey);
    end;

    local procedure ClearProcessedKeys()
    var
        EmptyList: List of [Text];
    begin
        ProcessedKeys := EmptyList;
    end;

    local procedure ShowXMLPreview(): Boolean
    var
        XMLDebugPreview: Page "HISXMLDebugPreview";
        XMLText: Text;
        XMLTextPart: Text;
        MaxSize: Integer;
    begin
        DocProj.WriteTo(XMLText);
        MaxSize := HandymanSetup.SizeOfText;
        if (MaxSize > 0) and (StrLen(XMLText) > MaxSize) then begin
            XMLTextPart := CopyStr(XMLText, 1, MaxSize);
            XMLDebugPreview.SetXMLContent(XMLTextPart);
        end else
            XMLDebugPreview.SetXMLContent(XMLText);
        XMLDebugPreview.LookupMode(true);
        exit(XMLDebugPreview.RunModal() = Action::LookupOK);
    end;

    var
        Customer: Record Customer;
        Item: Record Item;
        HandymanSetup: Record "GSG Handyman Add-in Settings";
        ShipToAddress: Record "Ship-to Address";
        HandymanOrderTypeMapping: Record HISHandymanOrderTypeMapping;
        ExportCodeUnit: Codeunit "GSG Export Code Units";
        XmlMgmt: Codeunit "GSG HM XML Management";
        HMAPIMgmtCu: Codeunit "GSG HM API Management";
        ExportStdCustCU: Codeunit "GSG Export Std. Customer";
        DocProj: XmlDocument;
        RootNode: XmlElement;
        OrderNode: XmlElement;
        OrderHeadNode: XmlElement;
        CategoryListNode: XmlElement;
        CategoryNode: XmlElement;
        CustomerNode: XmlElement;
        AddressListNode: XmlElement;
        AddressNode: XmlElement;
        MaterialListNode: XmlElement;
        MaterialNode: XmlElement;
        SalaryCodeRegistrationListNode: XmlElement;
        OrderDescriptionListNode: XmlElement;
        OrderDescriptionNode: XmlElement;
        LocationNode: XmlElement;
        DepartmentNode: XmlElement;
        KB_ValueListNode: XmlElement;
        XMLVersionLbl: Label '<?xml version="1.0" encoding="ISO-8859-1"?>', Locked = true;
        TempNode: XmlElement;
        TempDateTime: DateTime;
        Telephone1: Text[20];
        ParticipantList: XmlElement;
        InstallationListNode: XmlElement;
        InstallationNode: XmlElement;
        ProcessedKeys: List of [Text];
}
