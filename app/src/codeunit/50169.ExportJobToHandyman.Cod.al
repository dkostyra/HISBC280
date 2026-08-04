codeunit 50169 "HISExport Job To Handyman"
{
    procedure ExportToHandyman(JobPSPLine: Record KVSPSAJobPSPLine; Job: Record Job)
    var
        loginIdLOC: Text;
        apiAccessTokenLOC: Text;
        httpResponseStatusCodeLOC: Integer;
        errTxtLOC: Text;
        erroroWhileCreatingAccessTokenLbl: Label 'An error occured during the login to Handyman API Connect:\HTTP status code:%1\Error text:%2', comment = 'de-DE=Beim Login in Handyman API Connect ist ein Fehler aufgetreten:\HTTP Status Code: %1\Fehlertext:%2|fr-FR=Une erreur s’est produite lors de la connexion à l’API Une connexion à l’API Handyman défaut :\code de statut HTTP :%1\Texte d’erreur :%2';
        errorWhileTokenReleaseLbl: Label 'An error occured during release of current token:\HTTP status code:%1\Error text:%2', comment = 'de-DE=Beim Freigeben des aktuellen Tokens ist ein Fehler aufgetreten:\HTTP Status Code: %1\Fehlertext:%2|fr-FR=Une erreur s’est produite pendant la lancement du jeton actuel :\code de statut HTTP :%1\Texte erreur :%2';
        erroroWhileSendingFileLbl: Label 'An error occured during sending the XML file to Handyman API Connect:\HTTP status code:%1\Error text:%2', comment = 'de-DE=Beim Senden der XML Datei an Handyman API Connect ist ein Fehler aufgetreten:\HTTP Status Code: %1\Fehlertext:%2|fr-FR=Une erreur s’est produite lors de l’envoi du fichier XML à l’API de Handyman :\code statut HTTP :%1\Texte d’erreur :%2';
        fileTypeOption: Option Settings,Departments,Groups,ChecklistDefinitions,Categories,DictionaryDefinitions,Employees,SalaryCodes,ItemNoTypesWithGroupingStructure,WholesalersAndItems,StoresAndStoreContents,StoreMovements,Customers,Packages,ContentListsAndPurchaseOrders,SitesAndEquipments,"Order";
        customerCatatoryNameLbl: Text;
        tmpTxt: Text;
        customerBlockedLbl: Label '%1_%2', locked = true;
        languageCodeLbl: Label '[%1]', locked = true;
    begin
        if HandymanSetup.Get() then begin
            HandymanSetup.TestField("File Extension");
            XmlDocument.ReadFrom(XMLVersionLbl + '<OrderList/>', DocProj);
            DocProj.GetRoot(RootNode);
            if Job.Get(JobPSPLine."Job No.") then begin

                ShipToAddress.Reset();
                ShipToAddress.Get(Job."Sell-to Customer No.", JobPSPLine."HISInstallation Site");

                XmlMgmt.AddElement(RootNode, 'Order', '', '', OrderNode);
                XmlMgmt.AddElement(OrderNode, 'OrderNo', JobPSPLine."Job No." + ' - ' + JobPSPLine."HISInstallation Site", '', TempNode);
                XmlMgmt.AddElement(OrderNode, 'OrderHead', '', '', OrderHeadNode);
                Evaluate(TempDateTime, Format(Job."Creation Date"));
                XmlMgmt.AddElement(OrderHeadNode, 'OrderDate', ExportCodeUnit.TimeDateHM(TempDateTime), '', TempNode);
                XmlMgmt.AddElement(OrderHeadNode, 'OrderType', Format(10), '', TempNode);
                XmlMgmt.AddElement(OrderHeadNode, 'Requisition', JobPSPLine."Step Code", '', TempNode);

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
                if ShipToAddress.Code <> '' then begin

                    XmlMgmt.AddElement(OrderHeadNode, 'InstallationID', Format(ShipToAddress.Code), '', TempNode);
                    XmlMgmt.AddElement(OrderHeadNode, 'InstallationList', '', '', InstallationListNode);
                    XmlMgmt.AddElement(InstallationListNode, 'Installation', '', '', InstallationNode);
                    XmlMgmt.AddElement(InstallationNode, 'InstallationID', Format(ShipToAddress.Code), '', TempNode);
                    XmlMgmt.AddElement(InstallationNode, 'Site', '1', '', TempNode);
                    XmlMgmt.AddElement(InstallationNode, 'Name', 'Standort', '', TempNode);  // war Format(ShipToAddress.Name) statt 'Standort' Ticket#200185997

                end;
                XmlMgmt.AddElement(OrderHeadNode, 'CategoryList', '', '', CategoryListNode);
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

                XmlMgmt.AddElement(OrderHeadNode, 'Message', '', '', TempNode);
                Clear(Telephone1);
                if HandymanSetup.CustomerIsInvoiceToCustomer = false then begin
                    XmlMgmt.AddElement(OrderHeadNode, 'ContactName', CopyStr(Job."Sell-to Contact", 1, 40), '', TempNode);
                    Telephone1 := CopyStr(Job."Sell-to Phone No.", 1, 20)
                end
                else begin
                    XmlMgmt.AddElement(OrderHeadNode, 'ContactName', CopyStr(Job."Bill-to Contact", 1, 40), '', TempNode);
                    Telephone1 := CopyStr(Customer."Phone No.", 1, 20);
                end;

                XmlMgmt.AddElement(OrderHeadNode, 'Telephone1', Telephone1, '', TempNode);
                XmlMgmt.AddElement(OrderHeadNode, 'Telephone2', '', '', TempNode);
                XmlMgmt.AddElement(OrderHeadNode, 'Quote', '0', '', TempNode);
                XmlMgmt.AddElement(OrderHeadNode, 'FixedPrice', '0', '', TempNode);
                XmlMgmt.AddElement(OrderHeadNode, 'VATRate', '', '', TempNode);
                // XmlMgmt.AddElement(OrderHeadNode, 'Completed', '1', '', TempNode);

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

                //ShipToAddress.Reset();
                //ShipToAddress.Get(Job."Sell-to Customer No.", JobPSPLine."HISInstallation Site");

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
                //XmlMgmt.AddElement(CustomerNode, 'CustomerName', '', '', TempNode);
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
                end
                else begin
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

                JobBudgetLine.SetRange("Job No.", JobPSPLine."Job No.");
                JobBudgetLine.SetRange("Job Budget Name", JobPSPLine."Job Budget Name");
                JobBudgetLine.SetRange("Version No.", JobPSPLine."Version No.");
                JobBudgetLine.SetRange("PSP Line No.", JobPSPLine."Line No.");
                JobBudgetLine.SetRange(Type, JobBudgetLine.Type::Item);

                if JobBudgetLine.FindSet() then
                    repeat
                        XmlMgmt.AddElement(MaterialListNode, 'Material', '', '', MaterialNode);
                        XmlMgmt.AddElement(MaterialNode, 'HSMaterialID', Format(0), '', TempNode);
                        //XmlMgmt.AddElement(MaterialNode, 'MaterialID', 'PSP', '', TempNode);
                        XmlMgmt.AddElement(MaterialNode, 'MaterialID', StrSubstNo('%1%2', Format(JobBudgetLine."PSP Line No."), Format(JobBudgetLine."Line No.")), '', TempNode);
                        XmlMgmt.AddElement(MaterialNode, 'StoreNo', JobBudgetLine."Location Code", '', TempNode);
                        //if Item.Get(JobBudgetLine."No.") then
                        //XmlMgmt.AddElement(MaterialNode, 'WholesalerNo', Item."Vendor No.", '', TempNode);
                        XmlMgmt.AddElement(MaterialNode, 'WholesalerNo', '', '', TempNode);
                        XmlMgmt.AddElement(MaterialNode, 'ItemNo', JobBudgetLine."No.", '', TempNode);
                        Evaluate(TempDateTime, Format(JobBudgetLine."Starting Date"));
                        XmlMgmt.AddElement(MaterialNode, 'Date', ExportCodeUnit.TimeDateHM(TempDateTime), '', TempNode);
                        XmlMgmt.AddElement(MaterialNode, 'Description', JobBudgetLine.Description, '', TempNode);
                        XmlMgmt.AddElement(MaterialNode, 'Unit', CopyStr(JobBudgetLine."Unit of Measure Code", 1, 4), '', TempNode);
                        if Item.Get(JobBudgetLine."No.") then begin
                            XmlMgmt.AddElement(MaterialNode, 'Price', Format(JobBudgetLine."Unit Cost (LCY)", 40, '<Standard Format,9>'), '', TempNode);
                            XmlMgmt.AddElement(MaterialNode, 'CustomerPrice', Format(JobBudgetLine."Unit Price (LCY)", 40, '<Standard Format,9>'), '', TempNode);
                        end;
                        XmlMgmt.AddElement(MaterialNode, 'VATRate', '0', '', TempNode);
                        XmlMgmt.AddElement(MaterialNode, 'AgreedPrice', Format(1), '', TempNode);
                        JobBudgetLine.CalcFields(Quantity);
                        XmlMgmt.AddElement(MaterialNode, 'Quantity', '', '', TempNode);
                        XmlMgmt.AddElement(MaterialNode, 'PlannedQuantity', Format(JobBudgetLine.Quantity), '', TempNode);
                        XmlMgmt.AddElement(MaterialNode, 'Reference', '', '', TempNode);
                        XmlMgmt.AddElement(MaterialNode, 'KB1', '', '', TempNode);
                        XmlMgmt.AddElement(MaterialNode, 'KB2', '', '', TempNode);
                        XmlMgmt.AddElement(MaterialNode, 'Phase', JobBudgetLine."To-Do No.", '', TempNode);
                        XmlMgmt.AddElement(MaterialNode, 'SerialNo', '', '', TempNode);
                    until JobBudgetLine.Next() = 0;

                XmlMgmt.AddElement(OrderNode, 'SalaryCodeRegistrationList', '', '', SalaryCodeRegistrationListNode);
            end;

            loginIdLOC := Format(CreateGuid());
            if not HMAPIMgmtCu.CreateAccessToken(apiAccessTokenLOC, httpResponseStatusCodeLOC, errTxtLOC, loginIdLOC) then
                Error(erroroWhileCreatingAccessTokenLbl, Format(httpResponseStatusCodeLOC), errTxtLOC);

            if not HMAPIMgmtCU.SendImportFile(apiAccessTokenLOC, fileTypeOption::Order, DocProj, httpResponseStatusCodeLOC, errTxtLOC) then
                Error(erroroWhileSendingFileLbl, Format(httpResponseStatusCodeLOC), errTxtLOC);

            JobPSPLine.HISExported := true;
            JobPSPLine."HISExport to Handyman" := false;
            JobPSPLine.Modify();

            HandymanSetup.Counter := HandymanSetup.Counter + 1;

            HandymanSetup.Modify();
            HMAPIMgmtCu.ReleaseAccessToken(apiAccessTokenLOC, httpResponseStatusCodeLOC, errTxtLOC);
            if httpResponseStatusCodeLOC <> 200 then
                Error(errorWhileTokenReleaseLbl, httpResponseStatusCodeLOC, errTxtLOC);
        end;

    end;

    var
        Customer: Record Customer;
        Item: Record Item;
        HandymanSetup: Record "GSG Handyman Add-in Settings";
        ShipToAddress: Record "Ship-to Address";
        JobBudgetLine: Record "KVSPSA Job Budget Line";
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
        ProjectExportedLbl: Label 'Project exported!', comment = 'de-DE=Projekt exportiert!';
        InstallationListNode: XmlElement;
        InstallationNode: XmlElement;

}

