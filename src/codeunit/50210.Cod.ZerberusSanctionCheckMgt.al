codeunit 50210 "Zerberus Sanction Check Mgt."
{/*
// ToDo : Zerberus Sanction Check
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 000 2021-12-10  stw     209          Created
    //                         1344         Added Code in RunCheck
    //                                      Set Zerberus transaction flag to SOAP Codeunit
    // 
    // ---------------------------------------------------------------
    // HÖRMANN INFORMATIONSSYSTEME GmbH
    // ---------------------------------------------------------------
    // No. Update  Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 HIS022  2019-11-11  DAKO    Zerberus     Save Import to database
    // 002 HIS043  2020-01-13  DAKO    Zerberus     FullCheck - skip already blocked Records
    // 003 HIS123  2020-09-10  DAKO    Zerberus     Exit when no Master Data was found.
    // 004 HIS     2022-10-17  DAKO    Zerberus     Zerberus Endpoint Address 2 added

    TableNo = "Job Queue Entry";

    trigger OnRun()
    var
        Param: Text;
    begin
        if not CheckSetupForWebservice then begin
            Error(C_InterfaceSetupError);
        end;
        if StrPos("Parameter String", ';') > 0 then begin
            Param := CopyStr("Parameter String", 1, StrPos("Parameter String", ';') - 1);
            case Param of
                'OpenEntries':
                    begin
                        CheckOpenEntriesWithJobQueue;
                    end;
                'FullCheck':
                    begin
                        FullCheck;
                    end;
                else begin
                    CheckOpenEntriesWithJobQueue;
                end;
            end;
        end;
    end;

    var
        SOAPWebServiceMgt: Codeunit "SOAP Web Service Request Mgt.";
        SAPInterfaceSetup: Record "HISSAP Interface Setup";
        XMLInStream: InStream;
        TempBlob: Record TempBlob temporary;
        StartDateTime: DateTime;
        CurrTransactionNo: Code[20];
        HasSetup: Boolean;
        TempXMLBuffer: Record "XML Buffer" temporary;
        HideXMLBufferError: Boolean;
        TransactionBlockArr: array[2] of Code[20];
        C_InterfaceSetupError: Label 'The SAP interface setup is not correct.';

    local procedure _General_()
    begin
    end;

    local procedure CheckSetup()
    begin
        if not HasSetup then begin
            SAPInterfaceSetup.Get;
            HasSetup := true;
        end;
    end;

    local procedure CheckSetupForWebservice(): Boolean
    begin
        CheckSetup;
        if not SAPInterfaceSetup."Sanction check active" then begin
            exit(false);
        end;
        SAPInterfaceSetup.TestField("S. Check Endpoint Address");
        SAPInterfaceSetup.TestField("Sanction Check Password");
        SAPInterfaceSetup.TestField("Sanction Check Username");
        SAPInterfaceSetup.TestField("Transation Nos.");
        exit(true);
    end;

    local procedure GetNextTransactionNo(): Code[20]
    var
        NoSeriesMgtLoc: Codeunit NoSeriesManagement;
    begin
        exit(NoSeriesMgtLoc.GetNextNo(SAPInterfaceSetup."Transation Nos.", Today, true));
    end;

    local procedure __FillLogAndRunCheck__()
    begin
    end;

    internal procedure CheckCustomerOnAfterFinishModify(var CustVar: Record Customer)
    begin
        if not CheckSetupForWebservice then begin
            exit;
        end;
        if CustVar.KVSKBAMaintenance = CustVar.KVSKBAMaintenance::"In Progress" then begin
            if (CustVar."KVSKBABlockedBy" = CustVar."KVSKBABlockedBy"::"Checking Mandatory Fields") and
               (CustVar.Blocked <> CustVar.Blocked::" ")
            then begin
                CustVar."KVSKBABlockedBy" := CustVar."KVSKBABlockedBy"::"Mandat. Fields & Sanction Check";
                CustVar."HISSanction Check Status" := CustVar."HISSanction Check Status"::Pending;
                CustVar.Blocked := CustVar.Blocked::All;
            end;
            exit;
        end;
        if CustVar."HISSanction Check Status" = CustVar."HISSanction Check Status"::Pending then begin
            // Fill Protocoll
            CurrTransactionNo := GetNextTransactionNo;
            if FillProtocolFromCust(CustVar, false) then begin
                Commit;
                CustVar."KVSKBABlockedBy" := CustVar."KVSKBABlockedBy"::" ";
                CustVar."HISSanction Check Status" := CustVar."HISSanction Check Status"::Pending;
                CustVar.Blocked := CustVar.Blocked::" ";
                CustVar.Modify(false);
            end;
        end;
    end;

    internal procedure CheckVendorOnAfterFinishModify(var VendVar: Record Vendor)
    begin
        if not CheckSetupForWebservice then begin
            exit;
        end;
        if VendVar.KVSKBAMaintenance = VendVar.KVSKBAMaintenance::"In Progress" then begin
            if (VendVar."KVSKBABlockedBy" = VendVar."KVSKBABlockedBy"::"Checking Mandatory Fields") and
               (VendVar.Blocked <> VendVar.Blocked::" ")
            then begin
                VendVar."KVSKBABlockedBy" := VendVar."KVSKBABlockedBy"::"Mandat. Fields & Sanction Check";
                VendVar."HISSanction Check Status" := VendVar."HISSanction Check Status"::Pending;
                VendVar.Blocked := VendVar.Blocked::All;
            end;
            exit;
        end;
        if VendVar."HISSanction Check Status" = VendVar."HISSanction Check Status"::Pending then begin
            // Fill Protocoll
            CurrTransactionNo := GetNextTransactionNo;
            if FillProtocolFromVend(VendVar, false) then begin
                Commit;
                VendVar."KVSKBABlockedBy" := VendVar."KVSKBABlockedBy"::" ";
                VendVar."HISSanction Check Status" := VendVar."HISSanction Check Status"::Pending;
                VendVar.Blocked := VendVar.Blocked::" ";
                VendVar.Modify(false);
            end;
        end;
    end;

    local procedure FullCheck()
    var
        TempCustomerLoc: Record Customer temporary;
        TempVendorLoc: Record Vendor temporary;
        SanctionDataProtocolLoc: Record "HISSanction Data Protocol";
        LastTransactionNoLoc: Code[20];
    begin
        if not CheckSetupForWebservice then begin
            exit;
        end;
        Clear(TransactionBlockArr);
        // Check Vendor
        // Fill Protocoll
        CurrTransactionNo := GetNextTransactionNo;
        TransactionBlockArr[1] := CurrTransactionNo;
        if FillProtocolFromVend(TempVendorLoc, true) then begin
            Commit;
        end;
        // Check Customer
        // Fill Protocoll
        CurrTransactionNo := GetNextTransactionNo;
        if FillProtocolFromCust(TempCustomerLoc, true) then begin
            Commit;
        end;
        TransactionBlockArr[2] := CurrTransactionNo;

        SanctionDataProtocolLoc.SetRange("Transaction No.", TransactionBlockArr[1], TransactionBlockArr[2]);
        if SanctionDataProtocolLoc.FINDSET(FALSE) then begin
            repeat
                if LastTransactionNoLoc <> SanctionDataProtocolLoc."Transaction No." then begin
                    SanctionDataProtocolLoc.SetRange("Transaction No.", SanctionDataProtocolLoc."Transaction No.");
                    CurrTransactionNo := SanctionDataProtocolLoc."Transaction No.";
                    RunCheck(SanctionDataProtocolLoc);
                    HandleResponse(CurrTransactionNo);
                    SanctionDataProtocolLoc.SetRange("Transaction No.");
                end;
                LastTransactionNoLoc := SanctionDataProtocolLoc."Transaction No.";
            until SanctionDataProtocolLoc.Next = 0;
            SendMailToSCheckOfficer(LastTransactionNoLoc);
        end;
    end;

    local procedure FillProtocolFromCust(CustomerPar: Record Customer; FullCheckPar: Boolean) NewRecordsInserted: Boolean
    var
        SanctionDataProtocolLoc: Record "HISSanction Data Protocol";
        BlockCounterLoc: Integer;
    begin
        NewRecordsInserted := false;
        CustomerPar.SetFilter(Name, '<>%1', '');
        if CustomerPar."No." = '' then begin
            CustomerPar.FINDSET(FALSE);
        end else begin
            CustomerPar.SetRange("No.", CustomerPar."No.");
        end;
        repeat
            if BlockCounterLoc = 200 then begin
                CurrTransactionNo := GetNextTransactionNo;
                BlockCounterLoc := 0;
            end;
            //HIS043.dako++
            if not SkipCustomerFullCheck(CustomerPar) then begin
                //HIS043.dako--
                SanctionDataProtocolLoc.Init;
                SanctionDataProtocolLoc."Transaction No." := CurrTransactionNo;
                SanctionDataProtocolLoc.Type := SanctionDataProtocolLoc.Type::Customer;
                SanctionDataProtocolLoc."No." := CustomerPar."No.";
                SanctionDataProtocolLoc."Out. Action" := SanctionDataProtocolLoc."Out. Action"::Update;
                SanctionDataProtocolLoc."Out. Address" := CustomerPar.Address;
                SanctionDataProtocolLoc."Out. City" := CustomerPar.City;
                SanctionDataProtocolLoc."Out. Country Code" := CustomerPar."Country/Region Code";
                SanctionDataProtocolLoc."Out. Name" := CustomerPar.Name;
                SanctionDataProtocolLoc.Status := SanctionDataProtocolLoc.Status::Open;
                SanctionDataProtocolLoc.Insert(true);
                NewRecordsInserted := true;
                // set sanction status
                CustomerPar."HISSanction Check Status" := CustomerPar."HISSanction Check Status"::Pending;
                CustomerPar.Modify(false);
                ;
                BlockCounterLoc += 1;
            end;     //HIS043.dako++

        until CustomerPar.Next = 0;
    end;

    local procedure FillProtocolFromVend(VendorPar: Record Vendor; FullCheckPar: Boolean) NewRecordsInserted: Boolean
    var
        SanctionDataProtocolLoc: Record "HISSanction Data Protocol";
        BlockCounterLoc: Integer;
    begin
        NewRecordsInserted := false;
        VendorPar.SetFilter(Name, '<>%1', '');
        if VendorPar."No." = '' then begin
            VendorPar.FINDSET(FALSE);
        end else begin
            VendorPar.SetRange("No.", VendorPar."No.");
        end;
        repeat
            if BlockCounterLoc = 200 then begin
                CurrTransactionNo := GetNextTransactionNo;
                BlockCounterLoc := 0;
            end;
            //HIS043.dako++
            if not SkipVendorFullCheck(VendorPar) then begin
                //HIS043.dako--
                SanctionDataProtocolLoc.Init;
                SanctionDataProtocolLoc."Transaction No." := CurrTransactionNo;
                SanctionDataProtocolLoc.Type := SanctionDataProtocolLoc.Type::Vendor;
                SanctionDataProtocolLoc."No." := VendorPar."No.";
                SanctionDataProtocolLoc."Out. Action" := SanctionDataProtocolLoc."Out. Action"::Update;
                SanctionDataProtocolLoc."Out. Address" := VendorPar.Address;
                SanctionDataProtocolLoc."Out. City" := VendorPar.City;
                SanctionDataProtocolLoc."Out. Country Code" := VendorPar."Country/Region Code";
                SanctionDataProtocolLoc."Out. Name" := VendorPar.Name;
                SanctionDataProtocolLoc.Status := SanctionDataProtocolLoc.Status::Open;
                SanctionDataProtocolLoc.Insert(true);
                NewRecordsInserted := true;

                // set sanction status
                VendorPar."HISSanction Check Status" := VendorPar."HISSanction Check Status"::Pending;
                VendorPar.Modify(false);
                BlockCounterLoc += 1;
            end;     //HIS043.dako++
        until VendorPar.Next = 0;
    end;

    local procedure __HandleWebservice__()
    begin
    end;

    local procedure RunCheck(var SanctionDataVar: Record "HISSanction Data Protocol")
    var
        ResponseInStreamLoc: InStream;
        ResponseOutStreamLoc: OutStream;
    begin
        // Get Data for Request
        CreateRequest(SanctionDataVar);

        // Build Request
        StartDateTime := CreateDateTime(Today, Time);
        Clear(SOAPWebServiceMgt);
        // HIS.dako ++
        //SOAPWebServiceMgt.SetGlobals(XMLInStream,SAPInterfaceSetup."S. Check Endpoint Address",SAPInterfaceSetup."Sanction Check Username",SAPInterfaceSetup."Sanction Check Password");
        SOAPWebServiceMgt.SetGlobals(XMLInStream, SAPInterfaceSetup."S. Check Endpoint Address" + SAPInterfaceSetup."S. Check Endpoint Address 2", SAPInterfaceSetup."Sanction Check Username", SAPInterfaceSetup."Sanction Check Password");
        // HIS.dako--
        SOAPWebServiceMgt.SetTraceMode(false);
        if StrPos(SAPInterfaceSetup."S. Check Endpoint Address", 'http://') = 1 then begin
            SOAPWebServiceMgt.DisableHttpsCheck; // Uncomment for https TODO
        end;
        SOAPWebServiceMgt.SetZerberusTransaction(true);
        SOAPWebServiceMgt.SetSoapAction('http://sap.com/xi/WebService/soap1.1');
        SOAPWebServiceMgt.SetTimeout(600000);
        SOAPWebServiceMgt.SetContentType('application/xml');

        // Send and get response

        if SOAPWebServiceMgt.SendRequestToWebService then begin // Send Request
            SOAPWebServiceMgt.GetResponseContent(ResponseInStreamLoc); // Get Response as InStream
                                                                       // Save Response in Temp XML Buffer
            TempXMLBuffer.DeleteAll(false);
            TempXMLBuffer.Load(ResponseInStreamLoc);

            if SAPInterfaceSetup."Save Response in Database" then begin
                SanctionDataVar."Sanction Check Response".CreateOutStream(ResponseOutStreamLoc);// := TempBlob.Blob;
                CopyStream(ResponseOutStreamLoc, ResponseInStreamLoc);
                SanctionDataVar.Modify(false);
            end;
        end else begin
            // Run Error Massage
            SOAPWebServiceMgt.ProcessFaultResponse('');
        end;
    end;

    local procedure CreateRequest(var SanctionDataVar: Record "HISSanction Data Protocol")
    var
        FileMgtLoc: Codeunit "File Management";
        XMLFileNameLoc: Text;
        XMLOutStreamLoc: OutStream;
        FolderLoc: Text;
    begin
        Clear(XMLInStream);
        Clear(XMLOutStreamLoc);
        TempBlob.DeleteAll(false);
        TempBlob.Init;
        // Create XML with DotNet
        BuildRequestBody(TempBlob, SanctionDataVar);
        TempBlob.Blob.CreateInStream(XMLInStream);

        // Save File from XML DotNet - only for tests TODO
        
        // IF (STRPOS(USERID,'KVD') = 1) OR (STRPOS(USERID,'HIADK') <> 0) THEN BEGIN
        //   IF CONFIRM('Save xml Request?',TRUE) THEN BEGIN
        //     XMLFileNameLoc := FileMgtLoc.ServerTempFileName('xml');
        //     FileMgtLoc.BLOBExportToServerFile(TempBlob,XMLFileNameLoc);
        //     FileMgtLoc.SelectFolderDialog('Save Request XML',FolderLoc);
        //     XMLFileNameLoc := FileMgtLoc.MoveAndRenameClientFile(FileMgtLoc.DownloadTempFile(XMLFileNameLoc),'Request.xml',FolderLoc);
        //   END;
        // END;
        

    end;

    local procedure BuildRequestBody(var TempBlobVar: Record TempBlob; var SanctionDataProtocolVar: Record "HISSanction Data Protocol")
    var
        XMLMgtLoc: Codeunit "XML DOM Management";
        XMLOutStreamLoc: OutStream;
        XMLDocLoc: DotNet XmlDocument;
        CurrNodeLoc: DotNet XmlNode;
        CurrNodeLoc1: DotNet XmlNode;
        CurrNodeLoc2: DotNet XmlNode;
        NewChildLoc: DotNet XmlNode;
    begin
        // https://blogs.msdn.microsoft.com/nav/2010/03/24/how-to-createread-xml-file-from-microsoft-dynamics-nav-without-using-xmlports/
        // Create XML with DotNet
        XMLDocLoc := XMLDocLoc.XmlDocument;

        // Inclusion 1
        XMLMgtLoc.AddRootElementWithPrefix(XMLDocLoc, '_-DIG_-CS_RFC_XADR_CHECK', '', 'urn:sap-com:document:sap:rfc:functions', CurrNodeLoc);

        // Inclusion 2
        XMLMgtLoc.AddElement(CurrNodeLoc, 'IT_XADR', '', '', NewChildLoc);
        CurrNodeLoc1 := CurrNodeLoc;
        // Inclusion 3
        CurrNodeLoc := NewChildLoc;
        if SanctionDataProtocolVar.FINDSET(FALSE) then begin
            repeat
                XMLMgtLoc.AddElement(CurrNodeLoc, 'item', '', '', NewChildLoc);
                // Inclusion 4
                CurrNodeLoc2 := NewChildLoc;
                // Inclusion 5
                XMLMgtLoc.AddElement(CurrNodeLoc2, 'ADDRNUMBER', SanctionDataProtocolVar."No.", '', NewChildLoc);
                XMLMgtLoc.AddElement(CurrNodeLoc2, 'NAME', SanctionDataProtocolVar."Out. Name", '', NewChildLoc);
                XMLMgtLoc.AddElement(CurrNodeLoc2, 'ORT', SanctionDataProtocolVar."Out. City", '', NewChildLoc);
                XMLMgtLoc.AddElement(CurrNodeLoc2, 'LAND', SanctionDataProtocolVar."Out. Country Code", '', NewChildLoc);
                XMLMgtLoc.AddElement(CurrNodeLoc2, 'STRASSE', SanctionDataProtocolVar."Out. Address", '', NewChildLoc);
            until SanctionDataProtocolVar.Next = 0;
            XMLMgtLoc.AddElement(CurrNodeLoc1, 'I_ACID', 'RFCFUBA', '', NewChildLoc); // RFCFUBA
            XMLMgtLoc.AddElement(CurrNodeLoc1, 'I_CHECKTYPE', 'INIT', '', NewChildLoc); // INIT
            case SanctionDataProtocolVar.Type of
                SanctionDataProtocolVar.Type::Customer:
                    begin
                        XMLMgtLoc.AddElement(CurrNodeLoc1, 'I_XADRGR', 'RFCCUST', '', NewChildLoc);
                    end;
                SanctionDataProtocolVar.Type::Vendor:
                    begin
                        XMLMgtLoc.AddElement(CurrNodeLoc1, 'I_XADRGR', 'RFCVEND', '', NewChildLoc);
                    end;
                SanctionDataProtocolVar.Type::Contact:
                    begin
                        XMLMgtLoc.AddElement(CurrNodeLoc1, 'I_XADRGR', 'RFCCONT', '', NewChildLoc);
                    end;
                SanctionDataProtocolVar.Type::"Shipment Address",
                SanctionDataProtocolVar.Type::Manual:
                    begin
                        XMLMgtLoc.AddElement(CurrNodeLoc1, 'I_XADRGR', 'RFCSHIP', '', NewChildLoc);
                    end;
                else begin
                end;
            end;
            TempBlobVar.Blob.CreateOutStream(XMLOutStreamLoc);
            XMLDocLoc.Save(XMLOutStreamLoc);
        end;
    end;

    internal procedure TextToBase64(TextPar: Text; var Base64TextVar: Text)
    var
        BigTextLoc: BigText;
        MemoryStreamLoc: DotNet MemoryStream;
        ConvertLoc: DotNet Convert;
        BytesLoc: DotNet Array;
    begin
        BigTextLoc.AddText(TextPar);
        MemoryStreamLoc := MemoryStreamLoc.MemoryStream;
        BigTextLoc.Write(MemoryStreamLoc);
        MemoryStreamLoc.SetLength(BigTextLoc.Length);
        BytesLoc := MemoryStreamLoc.ToArray;
        Base64TextVar := ConvertLoc.ToBase64String(BytesLoc);
    end;

    internal procedure RunSingleCheckFromLog(TransactionNoPar: Code[20])
    var
        SanctionDataProtocolLoc: Record "HISSanction Data Protocol";
    begin
        if not HasSetup then begin
            if not CheckSetupForWebservice then begin
                Error(C_InterfaceSetupError);
            end;
            SanctionDataProtocolLoc.SetRange("Transaction No.", TransactionNoPar);
            CurrTransactionNo := TransactionNoPar;
            RunCheck(SanctionDataProtocolLoc);
            HandleResponse(CurrTransactionNo);
            SendMailToSCheckOfficer(TransactionNoPar);
        end;
    end;

    local procedure __HandleResponseFromWebservice__()
    begin
    end;

    local procedure HandleResponse(TransactionNoPar: Code[20])
    var
        SanctionDataProtocolLoc: Record "HISSanction Data Protocol";
        TempItemXMLBufferLoc: Record "XML Buffer" temporary;
        TempItemXMLBufferLoc2: Record "XML Buffer" temporary;
        TempAuditItemElementXMLBufferLoc: Record "XML Buffer" temporary;
        IDOfAuditLogLoc: Text[20];
        AddressGroupLoc: Text;
        TempHitItemElementXMLBufferLoc: Record "XML Buffer" temporary;
        PercOfMatchStr: Text;
        MyNonTempXMLBuffer: Record "XML Buffer";
    begin
        // Write Response in Database
        // Process Data from XML Buffer
        IDOfAuditLogLoc := GetValueFromBuffer(TempXMLBuffer, 'E_AUDITID');

        TempXMLBuffer.Reset;
        TempXMLBuffer.FindNodesByXPath(TempItemXMLBufferLoc, '/ET_AUDIT/item');
        repeat
            // Handle General Data
            HideXMLBufferError := false;
            TempItemXMLBufferLoc.FindChildElements(TempAuditItemElementXMLBufferLoc);
            AddressGroupLoc := GetValueFromBuffer(TempXMLBuffer, 'OID');
            AddressGroupLoc := DelStr(AddressGroupLoc, 1, StrPos(AddressGroupLoc, '/'));
            case AddressGroupLoc of
                'RFCCUST':
                    begin
                        SanctionDataProtocolLoc.SetRange(Type, SanctionDataProtocolLoc.Type::Customer);
                    end;
                'RFCVEND':
                    begin
                        SanctionDataProtocolLoc.SetRange(Type, SanctionDataProtocolLoc.Type::Vendor);
                    end;
                'RFCCONT':
                    begin
                        SanctionDataProtocolLoc.SetRange(Type, SanctionDataProtocolLoc.Type::Contact);
                    end;
                'RFCSHIP':
                    begin
                        SanctionDataProtocolLoc.SetRange(Type, SanctionDataProtocolLoc.Type::"Shipment Address", SanctionDataProtocolLoc.Type::Manual);
                    end;
                else begin
                end;
            end;
            SanctionDataProtocolLoc.SetRange("Transaction No.", TransactionNoPar);
            SanctionDataProtocolLoc.SetRange("No.", GetValueFromBuffer(TempAuditItemElementXMLBufferLoc, 'ADDRNUMBER'));
            SanctionDataProtocolLoc.FindFirst;

            SanctionDataProtocolLoc."Position of the audit log ID" := GetValueFromBuffer(TempAuditItemElementXMLBufferLoc, 'AUDITPOS');
            SanctionDataProtocolLoc."Date of the check in Zerberus" := ConvertDate(GetValueFromBuffer(TempAuditItemElementXMLBufferLoc, 'AEDAT'));
            Evaluate(SanctionDataProtocolLoc."Time of testing in Zerberus", GetValueFromBuffer(TempAuditItemElementXMLBufferLoc, 'AEZET'));
            SanctionDataProtocolLoc."SAP User ID" := GetValueFromBuffer(TempAuditItemElementXMLBufferLoc, 'AENAM');
            SanctionDataProtocolLoc."Version No. of Sanc. List" := GetValueFromBuffer(TempAuditItemElementXMLBufferLoc, 'DPLVERSION');
            SanctionDataProtocolLoc."ID of the audit log" := IDOfAuditLogLoc;
            case GetValueFromBuffer(TempAuditItemElementXMLBufferLoc, 'CHECKSTATUS') of
                'OKAY':
                    begin
                        SanctionDataProtocolLoc.Validate("Status Address Check Zerberus", SanctionDataProtocolLoc."Status Address Check Zerberus"::OKAY);
                        ProcessPositiveResponse(SanctionDataProtocolLoc."Transaction No.", SanctionDataProtocolLoc.Type, SanctionDataProtocolLoc."No.");
                    end;
                'SUSPECT':
                    begin
                        SanctionDataProtocolLoc.Validate("Status Address Check Zerberus", SanctionDataProtocolLoc."Status Address Check Zerberus"::SUSPECT);
                        // ProcessNegativeResponse(SanctionDataProtocolLoc."Transaction No.",SanctionDataProtocolLoc.Type,SanctionDataProtocolLoc."No.")
                        ProcessNegativeResponse(SanctionDataProtocolLoc);
                    end;
                else begin
                end;
            end;

            // Handle Hits
            HideXMLBufferError := true;
            TempItemXMLBufferLoc2.Copy(TempItemXMLBufferLoc, true);
            TempXMLBuffer.Reset;
            TempXMLBuffer.FindNodesByXPath(TempItemXMLBufferLoc, '/ET_HIT/item');
            TempItemXMLBufferLoc.FindChildElements(TempHitItemElementXMLBufferLoc);
            if not TempHitItemElementXMLBufferLoc.IsEmpty and FindHitByAuditPos(SanctionDataProtocolLoc."Position of the audit log ID", TempHitItemElementXMLBufferLoc) then begin
                SanctionDataProtocolLoc."Entry No. of suspect enties" := GetValueFromBuffer(TempHitItemElementXMLBufferLoc, 'HITID');
                SanctionDataProtocolLoc."ID of list entry" := GetValueFromBuffer(TempHitItemElementXMLBufferLoc, 'DPLPOS');
                PercOfMatchStr := ConvertStr(GetValueFromBuffer(TempHitItemElementXMLBufferLoc, 'PERC'), '.', ',');
                Evaluate(SanctionDataProtocolLoc."Percentage value of matching", PercOfMatchStr);
                SanctionDataProtocolLoc."Percentage value of matching" := SanctionDataProtocolLoc."Percentage value of matching" * 100;
                Evaluate(SanctionDataProtocolLoc."Rank of List Entries by pct.", GetValueFromBuffer(TempHitItemElementXMLBufferLoc, 'RANKING'));
            end;

            TempItemXMLBufferLoc.Copy(TempItemXMLBufferLoc2, true);

            SanctionDataProtocolLoc.Status := SanctionDataProtocolLoc.Status::Complete;
            SanctionDataProtocolLoc.Duration := CreateDateTime(Today, Time) - StartDateTime;
            SanctionDataProtocolLoc.Modify(false);
        until TempItemXMLBufferLoc.Next = 0;
        Commit;
    end;

    local procedure FindHitByAuditPos(AuditPosPar: Text; var XMLBufferVar: Record "XML Buffer"): Boolean
    begin
        if AuditPosPar = '' then begin
            exit(false);
        end;
        XMLBufferVar.SetFilter(Path, '*' + '/ET_HIT/item/' + '*');
        XMLBufferVar.SetRange("Parent Entry No.");
        XMLBufferVar.SetRange(Value, AuditPosPar);
        if XMLBufferVar.FINDSET(FALSE) then begin
            XMLBufferVar.SetRange(Value);
            XMLBufferVar.SetRange("Parent Entry No.", XMLBufferVar."Parent Entry No.");
            if XMLBufferVar.FINDSET(FALSE) then begin
                exit(true);
            end;
        end;
        exit(false);
    end;

    local procedure GetValueFromBuffer(var XMLBufferVar: Record "XML Buffer"; NamePar: Text): Text
    var
        XMLTagNotFoundErrLoc: Label 'The XML-Tag %1 could not be found in supplied XML';
    begin
        XMLBufferVar.SetRange(Name, NamePar);
        if not XMLBufferVar.FindFirst then begin
            if not HideXMLBufferError then begin
                Error(XMLTagNotFoundErrLoc, NamePar);
            end else begin
                exit('');
            end;
        end;
        exit(XMLBufferVar.Value);
    end;

    local procedure ConvertDate(InputDatePar: Text): Date
    var
        DayLoc: Integer;
        MonthLoc: Integer;
        YearLoc: Integer;
    begin
        DayLoc := 0;
        MonthLoc := 0;
        YearLoc := 0;
        Evaluate(DayLoc, CopyStr(InputDatePar, 9, 2));
        Evaluate(MonthLoc, CopyStr(InputDatePar, 6, 2));
        Evaluate(YearLoc, CopyStr(InputDatePar, 1, 4));
        exit(DMY2Date(DayLoc, MonthLoc, YearLoc));
    end;

    internal procedure ReleaseRecordFromLog(var SanctionDataProtocolVar: Record "HISSanction Data Protocol")
    begin
        // Called on Table 50210 "Release Reason Code - OnValidate()"
        SanctionDataProtocolVar.TestField("Release given", true);
        ProcessPositiveResponse(SanctionDataProtocolVar."Transaction No.", SanctionDataProtocolVar.Type, SanctionDataProtocolVar."No.");
    end;

    internal procedure ProcessNegativeResponse(var DataProtocolVar: Record "HISSanction Data Protocol")
    var
        SanctionDataProtocolLoc: Record "HISSanction Data Protocol";
        RecRefLoc: RecordRef;
        FieldRefLoc: FieldRef;
        BlockedByValueLoc: Integer;
    begin
        // Field No.  Name                    DataType    Value
        // 5048782    Blocked By              Option      (0),Checking Mandatory Fields (1),User (2),Sanction Check (3),
        //                                                Mandat. Fields & Sanction Check (4),Sanction Check (Document) (5)
        // 91001    Skip Sanction Check     Boolean
        // 91000    Sanction Check Status   Option      Pending,Failed,Passed,Not Required,Skipped
        // IF NOT SanctionDataProtocolLoc.GET(TransationNoPar,TypePar,NoPar) THEN BEGIN
        if not SanctionDataProtocolLoc.Get(DataProtocolVar."Transaction No.", DataProtocolVar.Type, DataProtocolVar."No.") then begin
            exit;
        end;
        case SanctionDataProtocolLoc.Type of
            SanctionDataProtocolLoc.Type::Customer:
                begin
                    RecRefLoc.Open(DATABASE::Customer);
                end;
            SanctionDataProtocolLoc.Type::Vendor:
                begin
                    RecRefLoc.Open(DATABASE::Vendor);
                end;
            SanctionDataProtocolLoc.Type::Contact:
                begin
                    RecRefLoc.Open(DATABASE::Contact);
                end;
            else begin
                exit;
            end;
        end;

        FieldRefLoc := RecRefLoc.Field(1);
        FieldRefLoc.SetRange(SanctionDataProtocolLoc."No.");
        //RecRefLoc.FINDFIRST;
        // HIS123.DAKO++
        if not RecRefLoc.FindFirst then
            exit;
        // HIS123.DAKO--
        FieldRefLoc := RecRefLoc.Field(91000); // Sanction Check Status

        if SkipSanctionCheckForSuspectRecord(DataProtocolVar) then begin
            FieldRefLoc.Value := 4; // Skipped
            FieldRefLoc := RecRefLoc.Field(5048782); // Blocked by

            BlockedByValueLoc := FieldRefLoc.Value;
            case BlockedByValueLoc of
                3:
                    begin
                        FieldRefLoc.Value := 0;
                        FieldRefLoc := RecRefLoc.Field(39); // Blocked Option of ",Payment,All"
                        FieldRefLoc.Value := 0;
                    end;
                4:
                    begin
                        FieldRefLoc.Value := 1;
                    end;
                else begin
                end;
            end;
            RecRefLoc.Modify(false);
            exit;
        end;
        FieldRefLoc.Value := 1; // Failed
        FieldRefLoc := RecRefLoc.Field(5048782); // Blocked by
        BlockedByValueLoc := FieldRefLoc.Value;
        case BlockedByValueLoc of
            0:
                begin
                    FieldRefLoc.Value := 3;
                end;
            1:
                begin
                    FieldRefLoc.Value := 4;
                end;
            else begin
            end;
        end;
        FieldRefLoc := RecRefLoc.Field(39); // Blocked
        case SanctionDataProtocolLoc.Type of
            SanctionDataProtocolLoc.Type::Customer:
                begin
                    FieldRefLoc.Value := 3; //  ,Ship,Invoice,All
                end;
            SanctionDataProtocolLoc.Type::Vendor:
                begin
                    FieldRefLoc.Value := 2; //  ,Payment,All
                end;
            else begin
            end;
        end;
        RecRefLoc.Modify(false);
    end;

    local procedure ProcessPositiveResponse(TransationNoPar: Code[20]; TypePar: Integer; NoPar: Code[20])
    var
        SanctionDataProtocolLoc: Record "HISSanction Data Protocol";
        RecRefLoc: RecordRef;
        FieldRefLoc: FieldRef;
        FieldRefValueLoc: Integer;
    begin
        // Field No.  Name                    DataType    Value
        // 5048782    Blocked By              Option      (0),Checking Mandatory Fields (1),User (2),Sanction Check (3),
        //                                                Mandat. Fields & Sanction Check (4),Sanction Check (Document) (5)
        // 91001    Skip Sanction Check     Boolean
        // 91000    Sanction Check Status   Option      Pending,Failed,Passed,Not Required,Skipped

        if not SanctionDataProtocolLoc.Get(TransationNoPar, TypePar, NoPar) then begin
            exit;
        end;

        case SanctionDataProtocolLoc.Type of
            SanctionDataProtocolLoc.Type::Customer:
                begin
                    RecRefLoc.Open(DATABASE::Customer);
                end;
            SanctionDataProtocolLoc.Type::Vendor:
                begin
                    RecRefLoc.Open(DATABASE::Vendor);
                end;
            SanctionDataProtocolLoc.Type::Contact:
                begin
                    RecRefLoc.Open(DATABASE::Contact);
                end;
            else begin
                exit;
            end;
        end;

        FieldRefLoc := RecRefLoc.Field(1);
        FieldRefLoc.SetRange(SanctionDataProtocolLoc."No.");
        //RecRefLoc.FINDFIRST;
        // HIS123.DAKO++
        if not RecRefLoc.FindFirst then
            exit;
        // HIS123.DAKO--

        FieldRefLoc := RecRefLoc.Field(5048782); // Blocked by
        FieldRefValueLoc := FieldRefLoc.Value;
        case FieldRefValueLoc of
            3:
                begin
                    FieldRefLoc.Value := 0;
                    FieldRefLoc := RecRefLoc.Field(39); // Blocked Option of ",Payment,All"
                    FieldRefLoc.Value := 0;
                end;
            4:
                begin
                    FieldRefLoc.Value := 1;
                end;
            else begin
            end;
        end;

        FieldRefLoc := RecRefLoc.Field(91000); // Sanction Check Status
        FieldRefValueLoc := FieldRefLoc.Value;
        case FieldRefValueLoc of
            1: // Failed
                begin
                    FieldRefLoc.Value := 4; // Skipped
                end;
            else begin
                FieldRefLoc.Value := 2; // Passed
            end;
        end;

        RecRefLoc.Modify(false);
    end;

    internal procedure SendMailToSCheckOfficer(TransactionNoPar: Code[20])
    var
        TempEmailItemLoc: Record "Email Item" temporary;
        CompInfoLoc: Record "Company Information";
        SanctionDataProtocolLoc: Record "HISSanction Data Protocol";
        FileMgtLoc: Codeunit "File Management";
        MailMgtLoc: Codeunit "Mail Management";
        TransferExtendedTextLoc: Codeunit "Transfer Extended Text";
        FileNameLoc: Text;
        BodyTextLoc: Text;
        C_AttachmentName: Label 'Overview of Sanction Check of %1 %2';
    begin
        CheckSetup;
        CompInfoLoc.Get;
        if TransactionBlockArr[1] <> '' then begin
            SanctionDataProtocolLoc.SetRange("Transaction No.", TransactionBlockArr[1], TransactionBlockArr[2]);
        end else begin
            SanctionDataProtocolLoc.SetRange("Transaction No.", TransactionNoPar);
        end;
        SanctionDataProtocolLoc.SetRange("Status Address Check Zerberus", SanctionDataProtocolLoc."Status Address Check Zerberus"::SUSPECT);
        if SanctionDataProtocolLoc.FINDSET(FALSE) then begin
            TempEmailItemLoc.Initialize;
            TempEmailItemLoc."From Name" := CompanyName;
            TempEmailItemLoc."From Address" := CompInfoLoc."E-Mail";
            TempEmailItemLoc."Send to" := SAPInterfaceSetup."S. Check E-Mail Recipient";
            TempEmailItemLoc.Subject := SAPInterfaceSetup."E-Mail Subject";
            if TransferExtendedTextLoc.StandardTxtCheckifAnyText(SAPInterfaceSetup."E-Mail Body Text Code", CompInfoLoc."Country/Region Code", Today) then begin
                TransferExtendedTextLoc.GetExtText(BodyTextLoc);
                TempEmailItemLoc.SetBodyText(BodyTextLoc);
            end;
            FileNameLoc := CopyStr(FileMgtLoc.ServerTempFileName('pdf'), 1, 250);
            REPORT.SaveAsPdf(REPORT::"HISZerberus Sanction Check Log", FileNameLoc, SanctionDataProtocolLoc);
            TempEmailItemLoc."Attachment File Path" := FileNameLoc;
            TempEmailItemLoc."Attachment Name" :=
              StrSubstNo(C_AttachmentName, SanctionDataProtocolLoc.FieldCaption("Transaction No."),
                SanctionDataProtocolLoc.GetFilter("Transaction No.") + '.pdf');
            TempEmailItemLoc.Insert(false);
            MailMgtLoc.SendMailOrDownload(TempEmailItemLoc, true);
        end;
    end;

    local procedure _HandleSanctionStatusOnChangeMetadataFields_()
    begin
    end;

    [EventSubscriber(ObjectType::Table, 18, 'OnAfterInsertEvent', '', false, false)]
    local procedure CheckBlockedOnAfterInsertCustomer(var Rec: Record Customer; RunTrigger: Boolean)
    var
        SalesSetupLoc: Record "Sales & Receivables Setup";
    begin
        if not RunTrigger or Rec.IsTemporary then begin
            exit;
        end;
        CheckSetup;
        if SAPInterfaceSetup."Sanction check active" then begin
            SalesSetupLoc.Get;
            if SalesSetupLoc.KVSKBACheckMandatoryFieldsCust then begin
                Rec."KVSKBABlockedBy" := Rec."KVSKBABlockedBy"::"Mandat. Fields & Sanction Check";
                Rec.Blocked := Rec.Blocked::All;
            end else begin
                Rec."KVSKBABlockedBy" := Rec."KVSKBABlockedBy"::"Sanction Check";
                Rec.Blocked := Rec.Blocked::All;
            end;
            Rec."HISSanction Check Status" := Rec."HISSanction Check Status"::Pending;
        end else begin
            Rec."HISSkip Sanction Check" := true;
        end;
    end;

    [EventSubscriber(ObjectType::Table, 23, 'OnAfterInsertEvent', '', false, false)]
    local procedure CheckBlockedOnAfterInsertVendor(var Rec: Record Vendor; RunTrigger: Boolean)
    var
        PurchSetupLoc: Record "Purchases & Payables Setup";
    begin
        if not RunTrigger or Rec.IsTemporary then begin
            exit;
        end;
        CheckSetup;
        if SAPInterfaceSetup."Sanction check active" then begin
            PurchSetupLoc.Get;
            if PurchSetupLoc.KVSKBACheckMandFieldsVendor then begin
                Rec."KVSKBABlockedBy" := Rec."KVSKBABlockedBy"::"Mandat. Fields & Sanction Check";
                Rec.Blocked := Rec.Blocked::All;
            end else begin
                Rec."KVSKBABlockedBy" := Rec."KVSKBABlockedBy"::"Sanction Check";
                Rec.Blocked := Rec.Blocked::All;
            end;
            Rec."HISSanction Check Status" := Rec."HISSanction Check Status"::Pending;
        end else begin
            Rec."HISSkip Sanction Check" := true;
        end;
    end;

    [EventSubscriber(ObjectType::Table, 18, 'OnBeforeModifyEvent', '', false, false)]
    local procedure SetSanctionCheckStatusOnModifyCust(var Rec: Record Customer; var xRec: Record Customer; RunTrigger: Boolean)
    begin
        if Rec.IsTemporary or not RunTrigger then begin
            exit;
        end;
        if (Rec.Name <> xRec.Name) or
           (Rec.Address <> xRec.Address) or
           (Rec.City <> xRec.City) or
           (Rec."Country/Region Code" <> xRec."Country/Region Code") or
           (Rec."Post Code" <> xRec."Post Code")
        then begin
            SetSanctionCheckStatusPendingOnCust(Rec, false);
        end;
    end;

    internal procedure SetSanctionCheckStatusPendingOnCust(var CustVar: Record Customer; EditRecordPar: Boolean)
    begin
        // Called in CU 5048783 Mandatory Fields Lib
        CheckSetup;
        if SAPInterfaceSetup."Sanction check active" then begin
            if EditRecordPar then begin
                CustVar.Blocked := CustVar.Blocked::All;
            end else begin
                CustVar."HISSanction Check Status" := CustVar."HISSanction Check Status"::Pending;
            end;
        end;
    end;

    [EventSubscriber(ObjectType::Table, 23, 'OnBeforeModifyEvent', '', false, false)]
    local procedure SetSanctionCheckStatusOnModifyVend(var Rec: Record Vendor; var xRec: Record Vendor; RunTrigger: Boolean)
    begin
        if Rec.IsTemporary or not RunTrigger then begin
            exit;
        end;
        if (Rec.Name <> xRec.Name) or
           (Rec.Address <> xRec.Address) or
           (Rec.City <> xRec.City) or
           (Rec."Country/Region Code" <> xRec."Country/Region Code") or
           (Rec."Post Code" <> xRec."Post Code")
        then begin
            SetSanctionCheckStatusPendingOnVend(Rec, false);
        end;
    end;

    internal procedure SetSanctionCheckStatusPendingOnVend(var VendVar: Record Vendor; EditRecordPar: Boolean)
    begin
        // Called in CU 5048783 Mandatory Fields Lib
        if not HasSetup then begin
            CheckSetup;
        end;
        if SAPInterfaceSetup."Sanction check active" then begin
            if EditRecordPar then begin
                VendVar.Blocked := VendVar.Blocked::All;
            end else begin
                VendVar."HISSanction Check Status" := VendVar."HISSanction Check Status"::Pending;
            end;
        end;
    end;

    local procedure _JobQueue_()
    begin
    end;

    local procedure CheckOpenEntriesWithJobQueue()
    var
        SanctionDataProtocolLoc: Record "HISSanction Data Protocol";
        LastTransactionNoLoc: Code[20];
    begin
        if not CheckSetupForWebservice then begin
            exit;
        end;
        Sleep(10000);
        Clear(TransactionBlockArr);
        SanctionDataProtocolLoc.SetRange(Status, SanctionDataProtocolLoc.Status::Open);
        if SanctionDataProtocolLoc.FINDSET(FALSE) then begin
            TransactionBlockArr[1] := SanctionDataProtocolLoc."Transaction No.";
            repeat
                if LastTransactionNoLoc <> SanctionDataProtocolLoc."Transaction No." then begin
                    // Run Webservice
                    SanctionDataProtocolLoc.SetRange("Transaction No.", SanctionDataProtocolLoc."Transaction No.");
                    CurrTransactionNo := SanctionDataProtocolLoc."Transaction No.";
                    RunCheck(SanctionDataProtocolLoc);
                    HandleResponse(CurrTransactionNo);
                    SanctionDataProtocolLoc.SetRange("Transaction No.");
                end;
                LastTransactionNoLoc := SanctionDataProtocolLoc."Transaction No.";
            until SanctionDataProtocolLoc.Next = 0;
            TransactionBlockArr[2] := SanctionDataProtocolLoc."Transaction No.";
            if TransactionBlockArr[1] = TransactionBlockArr[2] then begin
                Clear(TransactionBlockArr);
            end;
            SendMailToSCheckOfficer(LastTransactionNoLoc);
        end;
    end;

    local procedure SkipSanctionCheckForSuspectRecord(var DataProtocolVar: Record "HISSanction Data Protocol"): Boolean
    var
        SanctionDataProtocolLoc: Record "HISSanction Data Protocol";
    begin
        // Mail vom 20.05.19
        // Keine Sperrung wenn…
        // -Der zu prüfende Datensatz unverändert ist (entweder es werden alle Adressfelder auf Übereinstimmung geprüft oder -von mir aus auch- ob das letzte Änderungsdatum auf der Karte DEB oder KRED älter ist als mein Prüfdatum)
        // -Es zu einem Treffer beim jüngsten Prüfsatz mit derselben KRED/DEB-NR gekommen ist (gab es keinen Treffer, dann ist es entweder ein neuer DS oder er war bei der letzten Prüfung unverdächtig)
        // -Dieser Freigegeben wurde
        // -Die Version der Sanktionsliste dieselbe ist.

        // Check if...
        // ...address has changed
        if not CheckAddessSetHasChanged(DataProtocolVar) then begin
            // ...and record has hits in sanction list and version of sanction list is equal to the current record
            SanctionDataProtocolLoc.SetRange(Type, DataProtocolVar.Type);
            SanctionDataProtocolLoc.SetRange("No.", DataProtocolVar."No.");
            SanctionDataProtocolLoc.SetRange("Version No. of Sanc. List", DataProtocolVar."Version No. of Sanc. List");
            SanctionDataProtocolLoc.SetRange("Status Address Check Zerberus", SanctionDataProtocolLoc."Status Address Check Zerberus"::SUSPECT);
            // ...and record released manually
            SanctionDataProtocolLoc.SetRange("Release given", true);
            if SanctionDataProtocolLoc.FindFirst then begin
                exit(true);
            end;
        end;
        exit(false);
    end;

    local procedure CheckAddessSetHasChanged(SanctionDataProtocolPar: Record "HISSanction Data Protocol"): Boolean
    var
        FieldNoToCheckLoc: array[50] of Integer;
        ILoc: Integer;
        MaxArrayNoFieldNoToCheckLoc: Integer;
        RecRefLoc: RecordRef;
        FieldRefLoc: FieldRef;
        AddressHasChangedLoc: Boolean;
        FieldRefValueLoc: Text;
    begin
        AddressHasChangedLoc := false;

        case SanctionDataProtocolPar.Type of
            SanctionDataProtocolPar.Type::Customer:
                begin
                    RecRefLoc.Open(DATABASE::Customer);
                end;
            SanctionDataProtocolPar.Type::Vendor:
                begin
                    RecRefLoc.Open(DATABASE::Vendor);
                end;
            SanctionDataProtocolPar.Type::Contact:
                begin
                    RecRefLoc.Open(DATABASE::Contact);
                end;
            else begin
                exit(false);
            end;
        end;
        FieldRefLoc := RecRefLoc.Field(1);
        FieldRefLoc.SetRange(SanctionDataProtocolPar."No.");
        RecRefLoc.FindFirst;

        FieldNoToCheckLoc[1] := 2; // Name
        FieldNoToCheckLoc[2] := 5; // Address
        FieldNoToCheckLoc[3] := 7; // City
        FieldNoToCheckLoc[4] := 35; // Country/Region Code
        MaxArrayNoFieldNoToCheckLoc := 4;
        for ILoc := 1 to MaxArrayNoFieldNoToCheckLoc do begin
            FieldRefLoc := RecRefLoc.Field(FieldNoToCheckLoc[ILoc]);
            FieldRefValueLoc := FieldRefLoc.Value;
            if (FieldRefValueLoc <> '') and not AddressHasChangedLoc then begin
                case FieldNoToCheckLoc[ILoc] of
                    2:
                        begin
                            if Format(FieldRefLoc.Value) <> SanctionDataProtocolPar."Out. Name" then begin
                                AddressHasChangedLoc := true;
                            end;
                        end;
                    5:
                        begin
                            if Format(FieldRefLoc.Value) <> SanctionDataProtocolPar."Out. Address" then begin
                                AddressHasChangedLoc := true;
                            end;
                        end;
                    7:
                        begin
                            if Format(FieldRefLoc.Value) <> SanctionDataProtocolPar."Out. City" then begin
                                AddressHasChangedLoc := true;
                            end;
                        end;
                    35:
                        begin
                            if Format(FieldRefLoc.Value) <> SanctionDataProtocolPar."Out. Country Code" then begin
                                AddressHasChangedLoc := true;
                            end;
                        end;
                end;
            end;
        end;
        exit(AddressHasChangedLoc);
    end;

    local procedure SkipCustomerFullCheck(pCust: Record Customer): Boolean
    begin
        //HIS043.dako++
        if (pCust.Blocked = pCust.Blocked::All) and
           (pCust."HISSanction Check Status" = pCust."HISSanction Check Status"::Failed) and
           (pCust."KVSKBABlockedBy" = pCust."KVSKBABlockedBy"::"Sanction Check")
        then
            exit(true);
        exit(false);
        //HIS043.dako--
    end;

    local procedure SkipVendorFullCheck(pVend: Record Vendor): Boolean
    begin
        //HIS043.dako++
        if (pVend.Blocked = pVend.Blocked::All) and
           (pVend."HISSanction Check Status" = pVend."HISSanction Check Status"::Failed) and
           (pVend."KVSKBABlockedBy" = pVend."KVSKBABlockedBy"::"Sanction Check")
        then
            exit(true);
        exit(false);
        //HIS043.dako--
    end;
    */
}

