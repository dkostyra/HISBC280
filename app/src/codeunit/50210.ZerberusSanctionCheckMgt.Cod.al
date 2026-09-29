// ---------------------------------------------------------------
// HÖRMANN INFORMATIONSSYSTEME GmbH
// ---------------------------------------------------------------
// Date        Dev     Ticket      Description
// ---------------------------------------------------------------
// 2026-01-22  AnMa    200174764   Process revisions and new features (Save Request/ Response to File)
// 2026-03-30  AnMa    200183036   neue Logik erneutes Sperren eines zuvor freigegebenen Eintrages

codeunit 50210 HISZerberusSanctionCheckMgt
{
#pragma warning disable AA0139
    TableNo = "Job Queue Entry";

    trigger OnRun()
    var
        Param: Text;
    begin
        if not CheckSetupForWebservice() then
            Error(C_InterfaceSetupError);

        ClearLastError();

        if StrPos(Rec."Parameter String", ';') > 0 then begin
            Param := CopyStr(Rec."Parameter String", 1, StrPos(Rec."Parameter String", ';') - 1);
            case Param of
                'OpenEntries':
                    CheckOpenEntriesWithJobQueue();
                'FullCheck':
                    FullCheck();
                else
                    CheckOpenEntriesWithJobQueue();
            end;
        end;
    end;

    var
        SAPInterfaceSetup: Record "HISSAP Interface Setup";
        TempXMLBuffer: Record "XML Buffer" temporary;
        SOAPWebServiceRequestMgt: Codeunit HISSOAPWebServiceRequestMgt;
        HasSetup: Boolean;
        HideXMLBufferError: Boolean;
        CurrTransactionNo: Code[20];
        TransactionBlockArr: array[2] of Code[20];
        StartDateTime: DateTime;
        PendingXmlDocument: XmlDocument;
        PendingResponseTempBlob: Codeunit "Temp Blob";
        C_InterfaceSetupError: Label 'The SAP interface setup is not correct.';

    internal procedure CheckCustomerOnAfterFinishModify(var CustVar: Record Customer)
    begin
        if not CheckSetupForWebservice() then
            exit;
        if CustVar."HISSanction Check Status" = Enum::HISSanctionStatus::Pending then begin
            // Fill Protocoll
            CurrTransactionNo := GetNextTransactionNo();
            if FillProtocolFromCust(CustVar, false) then begin
                CustVar.KVSKBABlockedBy := CustVar.KVSKBABlockedBy::" ";
                CustVar."HISSanction Check Status" := Enum::HISSanctionStatus::Pending;
                CustVar.Blocked := CustVar.Blocked::" ";
            end;
        end;
    end;

    internal procedure CheckVendorOnAfterFinishModify(var VendVar: Record Vendor)
    begin
        if not CheckSetupForWebservice() then
            exit;
        if VendVar."HISSanction Check Status" = Enum::HISSanctionStatus::Pending then begin
            // Fill Protocoll
            CurrTransactionNo := GetNextTransactionNo();
            if FillProtocolFromVend(VendVar, false) then begin
                VendVar.KVSKBABlockedBy := VendVar.KVSKBABlockedBy::" ";
                VendVar."HISSanction Check Status" := Enum::HISSanctionStatus::Pending;
                VendVar.Blocked := VendVar.Blocked::" ";
            end;
        end;
    end;

    internal procedure ProcessNegativeResponse(var DataProtocolVar: Record "HISSanction Data Protocol")
    var
        SanctionDataProtocolLoc: Record "HISSanction Data Protocol";
        RecRefLoc: RecordRef;
        FieldRefLoc: FieldRef;
    begin
        // Field No.  Name                    DataType    Value
        // 91002    HISSanctionBlocked        Boolean
        // 91001    Skip Sanction Check     Boolean
        // 91000    Sanction Check Status   Option      Pending,Failed,Passed,Not Required,Skipped
        // IF NOT SanctionDataProtocolLoc.GET(TransationNoPar,TypePar,NoPar) THEN BEGIN
        if not SanctionDataProtocolLoc.Get(DataProtocolVar."Transaction No.", DataProtocolVar.Type, DataProtocolVar."No.") then
            exit;
        case SanctionDataProtocolLoc.Type of
            SanctionDataProtocolLoc.Type::Customer:
                RecRefLoc.Open(Database::Customer);
            SanctionDataProtocolLoc.Type::Vendor:
                RecRefLoc.Open(Database::Vendor);
            else
                exit;
        end;

        FieldRefLoc := RecRefLoc.Field(1);
        FieldRefLoc.SetRange(SanctionDataProtocolLoc."No.");
        if not RecRefLoc.FindFirst() then
            exit;
        FieldRefLoc := RecRefLoc.Field(91000); // Sanction Check Status

        if SkipSanctionCheckForSuspectRecord(DataProtocolVar) then begin
            FieldRefLoc.Value := 4; // Skipped
            FieldRefLoc := RecRefLoc.Field(91002); // HISSanctionBlocked
            FieldRefLoc.Value := false;
            RecRefLoc.Modify();
            exit;
        end;
        FieldRefLoc.Value := 1; // Failed
        FieldRefLoc := RecRefLoc.Field(91002); // HISSanctionBlocked
        FieldRefLoc.Value := true;

        FieldRefLoc := RecRefLoc.Field(39); // Blocked
        case SanctionDataProtocolLoc.Type of
            SanctionDataProtocolLoc.Type::Customer:
                FieldRefLoc.Value := 3; //  ,Ship,Invoice,All
            SanctionDataProtocolLoc.Type::Vendor:
                FieldRefLoc.Value := 2; //  ,Payment,All
            else
                ;
        end;
        RecRefLoc.Modify();
    end;

    internal procedure ReleaseRecordFromLog(var SanctionDataProtocolVar: Record "HISSanction Data Protocol")
    begin
        // Called on Table 50210 "Release Reason Code - OnValidate()"
        SanctionDataProtocolVar.TestField("Release given", true);
        ProcessPositiveResponse(SanctionDataProtocolVar."Transaction No.", SanctionDataProtocolVar.Type, SanctionDataProtocolVar."No.");
    end;

    internal procedure RunSingleCheckFromLog(TransactionNoPar: Code[20])
    var
        SanctionDataProtocolLoc: Record "HISSanction Data Protocol";
    begin
        if not CheckSetupForWebservice() then
            Error(C_InterfaceSetupError);
        SanctionDataProtocolLoc.SetRange("Transaction No.", TransactionNoPar);
        CurrTransactionNo := TransactionNoPar;
        SafeRunCheck(SanctionDataProtocolLoc);
        HandleResponse(CurrTransactionNo);
        commit();
        SendMailToSCheckOfficer(TransactionNoPar);
    end;

    internal procedure SendMailToSCheckOfficer(TransactionNoPar: Code[20])
    var
        CompInfoLoc: Record "Company Information";
        TempEmailItemLoc: Record "Email Item" temporary;
        TempExtendedTextLine: Record "Extended Text Line" temporary;
        SanctionDataProtocolLoc: Record "HISSanction Data Protocol";
        MailMgtLoc: Codeunit "Mail Management";
        TempBlob: Codeunit "Temp Blob";
        SanctionCheckRecordRef: RecordRef;
        MyInStream: InStream;
        C_AttachmentName: Label 'Overview of Sanction Check of %1 %2';
        TransferFiltersErr: Label 'Transfer Filters';
        MyOutStream: OutStream;
        BodyTextLoc: Text;
    begin
        CheckSetup();
        CompInfoLoc.Get();
        if TransactionBlockArr[1] <> '' then
            SanctionDataProtocolLoc.SetRange("Transaction No.", TransactionBlockArr[1], TransactionBlockArr[2])
        else
            SanctionDataProtocolLoc.SetRange("Transaction No.", TransactionNoPar);
        SanctionDataProtocolLoc.SetRange("Status Address Check Zerberus", SanctionDataProtocolLoc."Status Address Check Zerberus"::SUSPECT);
        if SanctionDataProtocolLoc.FindSet(false) then begin
            TempEmailItemLoc.Initialize();
            TempEmailItemLoc."From Name" := CompanyName;
            TempEmailItemLoc."From Address" := CompInfoLoc."E-Mail";
            TempEmailItemLoc."Send to" := SAPInterfaceSetup."S. Check E-Mail Recipient";
            TempEmailItemLoc.Subject := SAPInterfaceSetup."E-Mail Subject";
            if StandardTxtCheckifAnyText(TempExtendedTextLine, SAPInterfaceSetup."E-Mail Body Text Code", CompInfoLoc."Country/Region Code", Today) then begin
                GetExtText(TempExtendedTextLine, BodyTextLoc);
                TempEmailItemLoc.SetBodyText(BodyTextLoc);
            end;
            TempBlob.CreateOutStream(MyOutStream);

            SanctionCheckRecordRef.GetTable(SanctionDataProtocolLoc);

            if SanctionCheckRecordRef.GetFilters() = '' then
                Error(TransferFiltersErr);

            Report.SaveAs(Report::"HISZerberus Sanction Check Log", '', ReportFormat::Pdf, MyOutStream, SanctionCheckRecordRef);
            TempBlob.CreateInStream(MyInStream);
            TempEmailItemLoc.AddAttachment(MyInStream, StrSubstNo(C_AttachmentName, SanctionDataProtocolLoc.FieldCaption("Transaction No."),
                SanctionDataProtocolLoc.GetFilter("Transaction No.") + '.pdf'));
            TempEmailItemLoc.Insert(false);
            MailMgtLoc.SendMailOrDownload(TempEmailItemLoc, true, Enum::"Email Scenario"::HISSanctionCheck);
        end;
    end;

    procedure StandardTxtCheckifAnyText(var TempExtendedTextLine: Record "Extended Text Line" temporary; StandardTextCode: Code[20]; LanguageCode: Code[10]; Date: Date): Boolean
    var
        ExtendedTextHeader: Record "Extended Text Header";
    begin
        ExtendedTextHeader.Reset();
        ExtendedTextHeader.SetRange("Table Name", ExtendedTextHeader."Table Name"::"Standard Text");
        ExtendedTextHeader.SetRange("No.", StandardTextCode);
        exit(ReadLines(TempExtendedTextLine, ExtendedTextHeader, Date, LanguageCode));
    end;

    internal procedure ReadLines(var TempExtendedTextLine: Record "Extended Text Line" temporary; var ExtendedTextHeader: Record "Extended Text Header"; DocDate: Date; LanguageCode: Code[10]): Boolean
    var
        ExtendedTextLine: Record "Extended Text Line";
        Result: Boolean;
    begin
        Result := false;
        ExtendedTextHeader.SetCurrentKey("Table Name", "No.", "Language Code", "All Language Codes", "Starting Date", "Ending Date");
        ExtendedTextHeader.SetRange("Starting Date", 0D, DocDate);
        ExtendedTextHeader.SetFilter("Ending Date", '%1..|%2', DocDate, 0D);
        if LanguageCode = '' then begin
            ExtendedTextHeader.SetRange("Language Code", '');
            if not ExtendedTextHeader.FindSet() then
                exit;
        end else begin
            ExtendedTextHeader.SetRange("Language Code", LanguageCode);
            if not ExtendedTextHeader.FindSet() then begin
                ExtendedTextHeader.SetRange("All Language Codes", true);
                ExtendedTextHeader.SetRange("Language Code", '');
                if not ExtendedTextHeader.FindSet() then
                    exit;
            end;
        end;
        TempExtendedTextLine.DeleteAll();
        repeat
            ExtendedTextLine.SetRange("Table Name", ExtendedTextHeader."Table Name");
            ExtendedTextLine.SetRange("No.", ExtendedTextHeader."No.");
            ExtendedTextLine.SetRange("Language Code", ExtendedTextHeader."Language Code");
            ExtendedTextLine.SetRange("Text No.", ExtendedTextHeader."Text No.");
            ExtendedTextLine.SetAutoCalcFields(KVSKBAFormattedText);
            if ExtendedTextLine.FindSet() then begin
                repeat
                    TempExtendedTextLine := ExtendedTextLine;
                    TempExtendedTextLine.Insert();
                until ExtendedTextLine.Next() = 0;
                Result := true;
            end;
        until ExtendedTextHeader.Next() = 0;
        exit(Result);
    end;

    procedure GetExtText(var TempExtendedTextLine: Record "Extended Text Line" temporary; var oneText: Text)
    var
        Cr: Char;
        Lf: Char;
    begin
        oneText := '';
        Cr := 13;
        Lf := 10;

        TempExtendedTextLine.Reset();
        if TempExtendedTextLine.FindSet() then begin
            if TempExtendedTextLine.KVSKBAFormattedText.HasValue then begin
                oneText := TempExtendedTextLine.KVSKBAGetBlobText();
                exit;
            end;

            repeat
                oneText += TempExtendedTextLine.Text;
                if TempExtendedTextLine.KVSKBASeparator = TempExtendedTextLine.KVSKBASeparator::"Carriage Return" then
                    oneText := oneText + Format(Cr) + Format(Lf);
            until TempExtendedTextLine.Next() = 0;
        end;
        TempExtendedTextLine.DeleteAll();
    end;

    internal procedure SetSanctionCheckStatusPendingOnCust(var CustVar: Record Customer; EditRecordPar: Boolean)
    begin
        // Called in CU 5048783 Mandatory Fields Lib
        CheckSetup();
        if SAPInterfaceSetup."Sanction check active" then begin
            if EditRecordPar then
                CustVar.Blocked := CustVar.Blocked::All
            else
                CustVar."HISSanction Check Status" := Enum::HISSanctionStatus::Pending;
            if not (CustVar."HISSanction Check Status" in [CustVar."HISSanction Check Status"::Passed, CustVar."HISSanction Check Status"::NotRequired]) then
                CustVar.HISSanctionBlocked := true;
        end;
    end;

    internal procedure SetSanctionCheckStatusPendingOnVend(var VendVar: Record Vendor; EditRecordPar: Boolean)
    begin
        // Called in CU 5048783 Mandatory Fields Lib
        if not HasSetup then
            CheckSetup();
        if SAPInterfaceSetup."Sanction check active" then begin
            if EditRecordPar then
                VendVar.Blocked := VendVar.Blocked::All
            else
                VendVar."HISSanction Check Status" := Enum::HISSanctionStatus::Pending;
            if not (VendVar."HISSanction Check Status" in [VendVar."HISSanction Check Status"::Passed, VendVar."HISSanction Check Status"::NotRequired]) then
                VendVar.HISSanctionBlocked := true;
        end;
    end;

    internal procedure TextToBase64(TextPar: Text; var Base64TextVar: Text)
    var
        Base64Convert: Codeunit "Base64 Convert";
    begin
        Base64TextVar := Base64Convert.ToBase64(TextPar);
    end;

    local procedure BuildRequestBody(var SanctionDataProtocol: Record "HISSanction Data Protocol"; var BodyXmlNode: XmlNode)
    var
        XMLDOMManagement: Codeunit "XML DOM Management";
        CurrXmlNode: XmlNode;
        CurrXmlNode1: XmlNode;
        CurrXmlNode2: XmlNode;
        NewChildXmlNode: XmlNode;
    begin
        // Inclusion 1
        XMLDOMManagement.AddElement(BodyXmlNode, '_-DIG_-CS_RFC_XADR_CHECK', '', 'urn:sap-com:document:sap:rfc:functions', CurrXmlNode);

        // Inclusion 2
        XMLDOMManagement.AddElement(CurrXmlNode, 'IT_XADR', '', '', NewChildXmlNode);
        CurrXmlNode1 := CurrXmlNode;
        // Inclusion 3
        CurrXmlNode := NewChildXmlNode;
        if SanctionDataProtocol.FindSet(false) then begin
            repeat
                XMLDOMManagement.AddElement(CurrXmlNode, 'item', '', '', NewChildXmlNode);
                // Inclusion 4
                CurrXmlNode2 := NewChildXmlNode;
                // Inclusion 5
                XMLDOMManagement.AddElement(CurrXmlNode2, 'ADDRNUMBER', SanctionDataProtocol."No.", '', NewChildXmlNode);
                XMLDOMManagement.AddElement(CurrXmlNode2, 'NAME', SanctionDataProtocol."Out. Name", '', NewChildXmlNode);
                XMLDOMManagement.AddElement(CurrXmlNode2, 'ORT', SanctionDataProtocol."Out. City", '', NewChildXmlNode);
                XMLDOMManagement.AddElement(CurrXmlNode2, 'LAND', SanctionDataProtocol."Out. Country Code", '', NewChildXmlNode);
                XMLDOMManagement.AddElement(CurrXmlNode2, 'STRASSE', SanctionDataProtocol."Out. Address", '', NewChildXmlNode);
            until SanctionDataProtocol.Next() = 0;
            XMLDOMManagement.AddElement(CurrXmlNode1, 'I_ACID', 'RFCFUBA', '', NewChildXmlNode); // RFCFUBA
            XMLDOMManagement.AddElement(CurrXmlNode1, 'I_CHECKTYPE', 'INIT', '', NewChildXmlNode); // INIT
            case SanctionDataProtocol.Type of
                SanctionDataProtocol.Type::Customer:
                    XMLDOMManagement.AddElement(CurrXmlNode1, 'I_XADRGR', 'RFCCUST', '', NewChildXmlNode);
                SanctionDataProtocol.Type::Vendor:
                    XMLDOMManagement.AddElement(CurrXmlNode1, 'I_XADRGR', 'RFCVEND', '', NewChildXmlNode);
                SanctionDataProtocol.Type::Contact:
                    XMLDOMManagement.AddElement(CurrXmlNode1, 'I_XADRGR', 'RFCCONT', '', NewChildXmlNode);
                SanctionDataProtocol.Type::"Shipment Address",
                SanctionDataProtocol.Type::Manual:
                    XMLDOMManagement.AddElement(CurrXmlNode1, 'I_XADRGR', 'RFCSHIP', '', NewChildXmlNode);
            end;
        end;
    end;

    local procedure CheckAddressSetHasChanged(SanctionDataProtocolPar: Record "HISSanction Data Protocol"): Boolean
    var
        RecRefLoc: RecordRef;
        FieldRefLoc: FieldRef;
        AddressHasChangedLoc: Boolean;
        FieldNoToCheckLoc: array[50] of Integer;
        ILoc: Integer;
        MaxArrayNoFieldNoToCheckLoc: Integer;
        FieldRefValueLoc: Text;
    begin
        AddressHasChangedLoc := false;

        case SanctionDataProtocolPar.Type of
            SanctionDataProtocolPar.Type::Customer:
                RecRefLoc.Open(Database::Customer);
            SanctionDataProtocolPar.Type::Vendor:
                RecRefLoc.Open(Database::Vendor);
            SanctionDataProtocolPar.Type::Contact:
                RecRefLoc.Open(Database::Contact);
            else
                exit(false);
        end;
        FieldRefLoc := RecRefLoc.Field(1);
        FieldRefLoc.SetRange(SanctionDataProtocolPar."No.");
        RecRefLoc.FindFirst();

        FieldNoToCheckLoc[1] := 2; // Name
        FieldNoToCheckLoc[2] := 5; // Address
        FieldNoToCheckLoc[3] := 7; // City
        FieldNoToCheckLoc[4] := 35; // Country/Region Code
        MaxArrayNoFieldNoToCheckLoc := 4;
        for ILoc := 1 to MaxArrayNoFieldNoToCheckLoc do begin
            FieldRefLoc := RecRefLoc.Field(FieldNoToCheckLoc[ILoc]);
            FieldRefValueLoc := FieldRefLoc.Value;
            if (FieldRefValueLoc <> '') and not AddressHasChangedLoc then
                case FieldNoToCheckLoc[ILoc] of
                    2:
                        if Format(FieldRefLoc.Value) <> SanctionDataProtocolPar."Out. Name" then
                            AddressHasChangedLoc := true;
                    5:
                        if Format(FieldRefLoc.Value) <> SanctionDataProtocolPar."Out. Address" then
                            AddressHasChangedLoc := true;
                    7:
                        if Format(FieldRefLoc.Value) <> SanctionDataProtocolPar."Out. City" then
                            AddressHasChangedLoc := true;
                    35:
                        if Format(FieldRefLoc.Value) <> SanctionDataProtocolPar."Out. Country Code" then
                            AddressHasChangedLoc := true;
                end;
        end;
        exit(AddressHasChangedLoc);
    end;

    local procedure CheckOpenEntriesWithJobQueue()
    var
        SanctionDataProtocolLoc: Record "HISSanction Data Protocol";
        LastTransactionNoLoc: Code[20];
    begin
        LastTransactionNoLoc := '';
        if not CheckSetupForWebservice() then
            exit;
        Sleep(10000);
        Clear(TransactionBlockArr);
        SanctionDataProtocolLoc.SetRange(Status, SanctionDataProtocolLoc.Status::Open);
        // keine Posten, die über FullCheck erstellt wurden
        SanctionDataProtocolLoc.SetRange("Origin Full Check", false);
        if SanctionDataProtocolLoc.FindSet(false) then begin
            TransactionBlockArr[1] := SanctionDataProtocolLoc."Transaction No.";
            repeat
                if LastTransactionNoLoc <> SanctionDataProtocolLoc."Transaction No." then begin
                    // Run Webservice
                    SanctionDataProtocolLoc.SetRange("Transaction No.", SanctionDataProtocolLoc."Transaction No.");
                    CurrTransactionNo := SanctionDataProtocolLoc."Transaction No.";
                    SafeRunCheck(SanctionDataProtocolLoc);
                    HandleResponse(CurrTransactionNo);
                    SanctionDataProtocolLoc.SetRange("Transaction No.");
                end;
                LastTransactionNoLoc := SanctionDataProtocolLoc."Transaction No.";
            until SanctionDataProtocolLoc.Next() = 0;
            TransactionBlockArr[2] := SanctionDataProtocolLoc."Transaction No.";
            if TransactionBlockArr[1] = TransactionBlockArr[2] then
                Clear(TransactionBlockArr);
            SendMailToSCheckOfficer(LastTransactionNoLoc);
        end;
    end;

    local procedure CheckSetup()
    begin
        if not HasSetup then begin
            SAPInterfaceSetup.Get();
            HasSetup := true;
        end;
    end;

    local procedure CheckSetupForWebservice(): Boolean
    begin
        CheckSetup();
        if not SAPInterfaceSetup."Sanction check active" then
            exit(false);
        SAPInterfaceSetup.TestField("S. Check Endpoint Address");
        if IsNullGuid(SAPInterfaceSetup."Sanction Check Password GUID") then
            SAPInterfaceSetup.FieldError("Sanction Check Password GUID");
        SAPInterfaceSetup.TestField("Sanction Check Username");
        SAPInterfaceSetup.TestField("Transation Nos.");
        exit(true);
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

    local procedure FillProtocolFromCust(var Customer: Record Customer; IsFullCheck: Boolean) NewRecordsInserted: Boolean
    var
        SanctionDataProtocolLoc: Record "HISSanction Data Protocol";
        BlockCounterLoc: Integer;
    begin
        BlockCounterLoc := 0;
        NewRecordsInserted := false;
        Customer.SetFilter(Name, '<>%1', '');
        if Customer."No." = '' then
            Customer.FindSet(false)
        else
            Customer.SetRange("No.", Customer."No.");
        repeat
            if BlockCounterLoc = 200 then begin
                CurrTransactionNo := GetNextTransactionNo();
                BlockCounterLoc := 0;
            end;
            if not SkipFullCheck(Customer) then
                // Diverse Debitoren haben keine Adresse und Ort, nicht prüfen
                if (Customer.Address <> '') and (Customer.City <> '') then begin
                    SanctionDataProtocolLoc.Init();
                    SanctionDataProtocolLoc."Transaction No." := CurrTransactionNo;
                    SanctionDataProtocolLoc.Type := SanctionDataProtocolLoc.Type::Customer;
                    SanctionDataProtocolLoc."No." := Customer."No.";
                    SanctionDataProtocolLoc."Out. Action" := SanctionDataProtocolLoc."Out. Action"::Update;
                    if (Customer.Address <> '') then
                        SanctionDataProtocolLoc."Out. Address" := RemoveSpecialCharacters(Customer.Address)
                    else
                        SanctionDataProtocolLoc."Out. Address" := 'x';
                    SanctionDataProtocolLoc."Out. City" := RemoveSpecialCharacters(Customer.City);
                    SanctionDataProtocolLoc."Out. Country Code" := Customer."Country/Region Code";
                    SanctionDataProtocolLoc."Out. Name" := RemoveSpecialCharacters(Customer.Name);
                    SanctionDataProtocolLoc.Status := SanctionDataProtocolLoc.Status::Open;
                    SanctionDataProtocolLoc."Origin Full Check" := IsFullCheck;
                    SanctionDataProtocolLoc.Insert(true);
                    NewRecordsInserted := true;
                    // set sanction status
                    Customer."HISSanction Check Status" := Enum::HISSanctionStatus::Pending;
                    Customer.Modify(false);
                    BlockCounterLoc += 1;
                end;
        until Customer.Next() = 0;
    end;

    local procedure FillProtocolFromVend(var Vendor: Record Vendor; IsFullCheck: Boolean) NewRecordsInserted: Boolean
    var
        SanctionDataProtocolLoc: Record "HISSanction Data Protocol";
        BlockCounterLoc: Integer;
    begin
        BlockCounterLoc := 0;
        NewRecordsInserted := false;
        Vendor.SetFilter(Name, '<>%1', '');
        if Vendor."No." = '' then
            Vendor.FindSet(false)
        else
            Vendor.SetRange("No.", Vendor."No.");
        repeat
            if BlockCounterLoc = 200 then begin
                CurrTransactionNo := GetNextTransactionNo();
                BlockCounterLoc := 0;
            end;
            if not SkipFullCheck(Vendor) then
                // Diverse Kreditoren haben keine Adresse und Ort, nicht prüfen
                if (Vendor.Address <> '') and (Vendor.City <> '') then begin
                    SanctionDataProtocolLoc.Init();
                    SanctionDataProtocolLoc."Transaction No." := CurrTransactionNo;
                    SanctionDataProtocolLoc.Type := SanctionDataProtocolLoc.Type::Vendor;
                    SanctionDataProtocolLoc."No." := Vendor."No.";
                    SanctionDataProtocolLoc."Out. Action" := SanctionDataProtocolLoc."Out. Action"::Update;
                    if (Vendor.Address <> '') then
                        SanctionDataProtocolLoc."Out. Address" := RemoveSpecialCharacters(Vendor.Address)
                    else
                        SanctionDataProtocolLoc."Out. Address" := 'x';
                    SanctionDataProtocolLoc."Out. City" := RemoveSpecialCharacters(Vendor.City);
                    SanctionDataProtocolLoc."Out. Country Code" := Vendor."Country/Region Code";
                    SanctionDataProtocolLoc."Out. Name" := RemoveSpecialCharacters(Vendor.Name);
                    SanctionDataProtocolLoc.Status := SanctionDataProtocolLoc.Status::Open;
                    SanctionDataProtocolLoc."Origin Full Check" := IsFullCheck;
                    SanctionDataProtocolLoc.Insert(true);
                    NewRecordsInserted := true;

                    // set sanction status
                    Vendor."HISSanction Check Status" := Enum::HISSanctionStatus::Pending;
                    Vendor.Modify(false);
                    BlockCounterLoc += 1;
                end;
        until Vendor.Next() = 0;
    end;

    local procedure FindHitByAuditPos(AuditPosPar: Text; var XMLBufferVar: Record "XML Buffer"): Boolean
    begin
        if AuditPosPar = '' then
            exit(false);
        XMLBufferVar.SetFilter(Path, '*' + '/ET_HIT/item/' + '*');
        XMLBufferVar.SetRange("Parent Entry No.");
        XMLBufferVar.SetRange(Value, AuditPosPar);
        if XMLBufferVar.FindSet(false) then begin
            XMLBufferVar.SetRange(Value);
            XMLBufferVar.SetRange("Parent Entry No.", XMLBufferVar."Parent Entry No.");
            if XMLBufferVar.FindSet(false) then
                exit(true);
        end;
        exit(false);
    end;

    local procedure FullCheck()
    var
        CustomerLoc: Record Customer;
        SanctionDataProtocolLoc: Record "HISSanction Data Protocol";
        VendorLoc: Record Vendor;
        LastTransactionNoLoc: Code[20];
    begin
        // alle nicht verabeiteten Datensätze löschen, da neuer Fullcheck
        DeleteOpenDatasetOnBeforeFullCheck();

        LastTransactionNoLoc := '';
        if not CheckSetupForWebservice() then
            exit;
        Clear(TransactionBlockArr);
        // Check Vendor
        // Fill Protocoll
        CurrTransactionNo := GetNextTransactionNo();
        TransactionBlockArr[1] := CurrTransactionNo;
        if FillProtocolFromVend(VendorLoc, true) then
            Commit();
        // Check Customer
        // Fill Protocoll
        CurrTransactionNo := GetNextTransactionNo();
        if FillProtocolFromCust(CustomerLoc, true) then
            Commit();

        TransactionBlockArr[2] := CurrTransactionNo;

        SanctionDataProtocolLoc.SetRange("Transaction No.", TransactionBlockArr[1], TransactionBlockArr[2]);
        if SanctionDataProtocolLoc.FindSet(false) then begin
            repeat
                if LastTransactionNoLoc <> SanctionDataProtocolLoc."Transaction No." then begin
                    SanctionDataProtocolLoc.SetRange("Transaction No.", SanctionDataProtocolLoc."Transaction No.");
                    CurrTransactionNo := SanctionDataProtocolLoc."Transaction No.";
                    SafeRunCheck(SanctionDataProtocolLoc);
                    HandleResponse(CurrTransactionNo);
                    SanctionDataProtocolLoc.SetRange("Transaction No.");
                end;
                LastTransactionNoLoc := SanctionDataProtocolLoc."Transaction No.";
            until SanctionDataProtocolLoc.Next() = 0;
            SendMailToSCheckOfficer(LastTransactionNoLoc);
        end;
    end;

    local procedure GetNextTransactionNo(): Code[20]
    var
        NoSeries: Codeunit "No. Series";
    begin
        exit(NoSeries.GetNextNo(SAPInterfaceSetup."Transation Nos.", Today));
    end;

    local procedure GetValueFromBuffer(var XMLBufferVar: Record "XML Buffer"; NamePar: Text): Text
    var
        XMLTagNotFoundErrLoc: Label 'The XML-Tag %1 could not be found in supplied XML';
    begin
        XMLBufferVar.SetRange(Name, NamePar);
        if not XMLBufferVar.FindFirst() then
            if not HideXMLBufferError then
                Error(XMLTagNotFoundErrLoc, NamePar)
            else
                exit('');
        exit(XMLBufferVar.Value);
    end;

    local procedure HandleResponse(TransactionNoPar: Code[20])
    var
        SanctionDataProtocolLoc: Record "HISSanction Data Protocol";
        TempAuditItemElementXMLBufferLoc: Record "XML Buffer" temporary;
        TempHitItemElementXMLBufferLoc: Record "XML Buffer" temporary;
        TempItemXMLBufferLoc: Record "XML Buffer" temporary;
        TempItemXMLBufferLoc2: Record "XML Buffer" temporary;
        AddressGroupLoc: Text;
        PercOfMatchStr: Text;
        IDOfAuditLogLoc: Text[20];
    begin
        // Write Response in Database
        // Process Data from XML Buffer
        HideXMLBufferError := true; // TMP
        IDOfAuditLogLoc := GetValueFromBuffer(TempXMLBuffer, 'E_AUDITID');
        HideXMLBufferError := false; // TMP

        TempXMLBuffer.Reset();
        TempXMLBuffer.FindNodesByXPath(TempItemXMLBufferLoc, '/ET_AUDIT/item');
        repeat
            // Handle General Data
            HideXMLBufferError := false;
            TempItemXMLBufferLoc.FindChildElements(TempAuditItemElementXMLBufferLoc);
            AddressGroupLoc := GetValueFromBuffer(TempXMLBuffer, 'OID');
            AddressGroupLoc := DelStr(AddressGroupLoc, 1, StrPos(AddressGroupLoc, '/'));
            case AddressGroupLoc of
                'RFCCUST':
                    SanctionDataProtocolLoc.SetRange(Type, SanctionDataProtocolLoc.Type::Customer);
                'RFCVEND':
                    SanctionDataProtocolLoc.SetRange(Type, SanctionDataProtocolLoc.Type::Vendor);
                'RFCCONT':
                    SanctionDataProtocolLoc.SetRange(Type, SanctionDataProtocolLoc.Type::Contact);
                'RFCSHIP':
                    SanctionDataProtocolLoc.SetRange(Type, SanctionDataProtocolLoc.Type::"Shipment Address", SanctionDataProtocolLoc.Type::Manual);
            end;
            SanctionDataProtocolLoc.SetRange("Transaction No.", TransactionNoPar);
            SanctionDataProtocolLoc.SetRange("No.", GetValueFromBuffer(TempAuditItemElementXMLBufferLoc, 'ADDRNUMBER'));
            SanctionDataProtocolLoc.FindFirst();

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
                        // Start HIS Ticket#200183036
                        // Zwischenspeichern vor ProcessResponse 
                        SanctionDataProtocolLoc.Modify(false);
                        // Stop HIS Ticket#200183036
                        ProcessPositiveResponse(SanctionDataProtocolLoc."Transaction No.", SanctionDataProtocolLoc.Type, SanctionDataProtocolLoc."No.");
                    end;
                'SUSPECT':
                    begin
                        SanctionDataProtocolLoc.Validate("Status Address Check Zerberus", SanctionDataProtocolLoc."Status Address Check Zerberus"::SUSPECT);
                        // Start HIS Ticket#200183036
                        // Zwischenspeichern vor ProcessResponse
                        SanctionDataProtocolLoc.Modify(false);
                        // Stop HIS Ticket#200183036
                        // ProcessNegativeResponse(SanctionDataProtocolLoc."Transaction No.",SanctionDataProtocolLoc.Type,SanctionDataProtocolLoc."No.")
                        ProcessNegativeResponse(SanctionDataProtocolLoc);
                    end;
            end;

            // Handle Hits
            HideXMLBufferError := true;
            TempItemXMLBufferLoc2.Copy(TempItemXMLBufferLoc, true);
            TempXMLBuffer.Reset();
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

        until TempItemXMLBufferLoc.Next() = 0;
        Commit();
    end;

    local procedure ProcessPositiveResponse(TransationNoPar: Code[20]; TypePar: Integer; NoPar: Code[20])
    var
        SanctionDataProtocolLoc: Record "HISSanction Data Protocol";
        RecRefLoc: RecordRef;
        FieldRefLoc: FieldRef;
        FieldRefValueLoc: Integer;
    begin
        // Field No.  Name                    DataType    Value
        // 91002    HISSanctionBlocked      Boolean
        // 91001    Skip Sanction Check     Boolean
        // 91000    Sanction Check Status   Option      Pending,Failed,Passed,Not Required,Skipped

        if not SanctionDataProtocolLoc.Get(TransationNoPar, TypePar, NoPar) then
            exit;

        case SanctionDataProtocolLoc.Type of
            SanctionDataProtocolLoc.Type::Customer:
                RecRefLoc.Open(Database::Customer);
            SanctionDataProtocolLoc.Type::Vendor:
                RecRefLoc.Open(Database::Vendor);
            SanctionDataProtocolLoc.Type::Contact:
                RecRefLoc.Open(Database::Contact);
            else
                exit;
        end;

        FieldRefLoc := RecRefLoc.Field(1);
        FieldRefLoc.SetRange(SanctionDataProtocolLoc."No.");
        if not RecRefLoc.FindFirst() then
            exit;

        FieldRefLoc := RecRefLoc.Field(91002); // HISSanctionBlocked
        FieldRefLoc.Value := false;

        FieldRefLoc := RecRefLoc.Field(91000); // Sanction Check Status
        FieldRefValueLoc := FieldRefLoc.Value;
        case FieldRefValueLoc of
            1: // Failed
                FieldRefLoc.Value := 4; // Skipped
            else
                FieldRefLoc.Value := 2; // Passed
        end;

        RecRefLoc.Modify();
    end;

    local procedure SafeRunCheck(var SanctionDataProtocol: Record "HISSanction Data Protocol")
    var
        ErrorText: Text;
    begin
        if not TryRunCheck(SanctionDataProtocol) then begin
            ErrorText := GETLASTERRORTEXT;
            SanctionDataProtocol."API Check Status" := SanctionDataProtocol."API Check Status"::Error;
            SanctionDataProtocol."API Error Message" := Copystr(ErrorText, 1, MaxStrLen(SanctionDataProtocol."API Error Message"));
            SanctionDataProtocol.Modify();
        end else begin
            SanctionDataProtocol."API Check Status" := SanctionDataProtocol."API Check Status"::Success;
            SanctionDataProtocol."API Error Message" := '';
            if SAPInterfaceSetup."Save Response in Database" then begin
                SaveRequestToDatabase(SanctionDataProtocol, PendingXmlDocument);
                SaveResponseFromTempBlob(SanctionDataProtocol);
            end;
            SanctionDataProtocol.Modify();
        end;
        // Start HIS Ticket#200174764
        // Fehlermeldung muss gespeichert werden
        Commit();
        // Stop HIS Ticket#200174764
    end;

    [TryFunction]
    local procedure TryRunCheck(var SanctionDataProtocol: Record "HISSanction Data Protocol")
    var
        ResponseInStream: InStream;
        ResponseOutStream: OutStream;
        RequestOutStream: OutStream;
        RequestXmlText: Text;
        CurrXmlDocument: XmlDocument;
        BodyXmlNode: XmlNode;
    begin
        StartDateTime := CreateDateTime(Today, Time);
        Clear(SOAPWebServiceRequestMgt);

        SOAPWebServiceRequestMgt.Initialize(
            SAPInterfaceSetup."S. Check Endpoint Address" + SAPInterfaceSetup."S. Check Endpoint Address 2",
            SAPInterfaceSetup."Sanction Check Username",
            true,
            'http://sap.com/xi/WebService/soap1.1',
            SAPInterfaceSetup.GetPassword());

        SOAPWebServiceRequestMgt.CreateEnvelope(CurrXmlDocument, BodyXmlNode,
            SAPInterfaceSetup."Sanction Check Username", SAPInterfaceSetup.GetPassword());

        BuildRequestBody(SanctionDataProtocol, BodyXmlNode);

        CurrXmlDocument.WriteTo(RequestXmlText);
        SOAPWebServiceRequestMgt.AddBody(RequestXmlText, 'application/xml');

        SOAPWebServiceRequestMgt.Send(false, 300000);
        SOAPWebServiceRequestMgt.GetResponseContentAsStream(ResponseInStream);

        TempXMLBuffer.DeleteAll();
        TempXMLBuffer.LoadFromStream(ResponseInStream);

        if SAPInterfaceSetup."Save Response in Database" then begin
            PendingXmlDocument := CurrXmlDocument;
            PendingResponseTempBlob.CreateOutStream(ResponseOutStream);
            CopyStream(ResponseOutStream, ResponseInStream);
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
        if not CheckAddressSetHasChanged(DataProtocolVar) then begin
            // ...and record has hits in sanction list and version of sanction list is equal to the current record
            SanctionDataProtocolLoc.SetFilter("Transaction No.", '<>%1', DataProtocolVar."Transaction No.");
            SanctionDataProtocolLoc.SetRange(Type, DataProtocolVar.Type);
            SanctionDataProtocolLoc.SetRange("No.", DataProtocolVar."No.");
            //SanctionDataProtocolLoc.SetRange("Version No. of Sanc. List", DataProtocolVar."Version No. of Sanc. List");
            SanctionDataProtocolLoc.SetRange("Status Address Check Zerberus", SanctionDataProtocolLoc."Status Address Check Zerberus"::SUSPECT);
            SanctionDataProtocolLoc.SetRange(Status, SanctionDataProtocolLoc.Status::Complete);
            // ...and record released manually
            SanctionDataProtocolLoc.SetRange("Release given", true);
            if Not (SanctionDataProtocolLoc.IsEmpty()) then
                exit(true);
        end;
        exit(false);
    end;

    local procedure DeleteOpenDatasetOnBeforeFullCheck()
    var
        SanctionDataProtocolLoc: Record "HISSanction Data Protocol";
    begin
        SanctionDataProtocolLoc.SetRange("Inc. Response", SanctionDataProtocolLoc."Inc. Response"::" ");
        SanctionDataProtocolLoc.DeleteAll();
        Commit();
    end;

    local procedure SkipFullCheck(Customer: Record Customer): Boolean
    begin
        if (Customer.Blocked = Customer.Blocked::All) and
           (Customer."HISSanction Check Status" = Enum::HISSanctionStatus::Failed) and
           (Customer.HISSanctionBlocked)
        then
            exit(true);
        exit(false);
    end;

    local procedure SkipFullCheck(Vendor: Record Vendor): Boolean
    begin
        if (Vendor.Blocked = Vendor.Blocked::All) and
           (Vendor."HISSanction Check Status" = Enum::HISSanctionStatus::Failed) and
           (Vendor.HISSanctionBlocked)
        then
            exit(true);
        exit(false);
    end;

    local procedure RemoveSpecialCharacters(InputText: Text): Text
    var
        OutputText: Text;
        i: Integer;
        CurrentChar: Char;
        CharCode: Integer;
    begin
        OutputText := '';
        for i := 1 to StrLen(InputText) do begin
            CurrentChar := InputText[i];
            CharCode := CurrentChar;
            // Steuerzeichen haben ASCII-Codes 0-31 und 127
            if (CharCode >= 32) and (CharCode <> 127) then
                OutputText += Format(CurrentChar);
        end;
        exit(OutputText);
    end;

    // Ticket
    local procedure SaveRequestToDatabase(var SanctionDataProtocol: Record "HISSanction Data Protocol"; var CurrXmlDocument: XmlDocument)
    var
        RequestOutStream: OutStream;
    begin
        SanctionDataProtocol."Sanction Check Request".CreateOutStream(RequestOutStream);
        CurrXmlDocument.WriteTo(RequestOutStream);
    end;

    local procedure SaveResponseToDatabase(var SanctionDataProtocol: Record "HISSanction Data Protocol"; var ResponseInStream: InStream)
    var
        ResponseOutStream: OutStream;
    begin
        SanctionDataProtocol."Sanction Check Response".CreateOutStream(ResponseOutStream);
        CopyStream(ResponseOutStream, ResponseInStream);
    end;

    local procedure SaveResponseFromTempBlob(var SanctionDataProtocol: Record "HISSanction Data Protocol")
    var
        ResponseInStream: InStream;
        ResponseOutStream: OutStream;
    begin
        PendingResponseTempBlob.CreateInStream(ResponseInStream);
        SanctionDataProtocol."Sanction Check Response".CreateOutStream(ResponseOutStream);
        CopyStream(ResponseOutStream, ResponseInStream);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::KVSKBAMandatoryFieldsLib, OnBeforeSetCustBlockedWhenMaintenanceComplete, '', false, false)]
    local procedure HandleSanctionBeforeSetCustBlockedWhenMaintenanceComplete(var CustVar: Record Customer)
    begin
        CheckCustomerOnAfterFinishModify(CustVar);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::KVSKBAMandatoryFieldsLib, OnBeforeSetVendBlockedWhenMaintenanceComplete, '', false, false)]
    local procedure HandleSanctionBeforeSetVendBlockedWhenMaintenanceComplete(var VendVar: Record Vendor)
    begin
        CheckVendorOnAfterFinishModify(VendVar);
    end;

    [EventSubscriber(ObjectType::Table, Database::Customer, OnAfterInsertEvent, '', false, false)]
    local procedure CheckBlockedOnAfterInsertCustomer(var Rec: Record Customer; RunTrigger: Boolean)
    begin
        if not RunTrigger or Rec.IsTemporary then
            exit;
        CheckSetup();
        if SAPInterfaceSetup."Sanction check active" then begin
            Rec.HISSanctionBlocked := true;
            Rec."HISSanction Check Status" := Enum::HISSanctionStatus::Pending;
        end else begin
            Rec."HISSkip Sanction Check" := true;
            Rec.HISSanctionBlocked := false;
        end;
    end;

    [EventSubscriber(ObjectType::Table, Database::Vendor, OnAfterInsertEvent, '', false, false)]
    local procedure CheckBlockedOnAfterInsertVendor(var Rec: Record Vendor; RunTrigger: Boolean)
    begin
        if not RunTrigger or Rec.IsTemporary then
            exit;
        CheckSetup();
        if SAPInterfaceSetup."Sanction check active" then begin
            Rec.HISSanctionBlocked := true;
            Rec."HISSanction Check Status" := Enum::HISSanctionStatus::Pending;
        end else begin
            Rec."HISSkip Sanction Check" := true;
            Rec.HISSanctionBlocked := false;
        end;
    end;

    [EventSubscriber(ObjectType::Table, Database::Customer, OnBeforeModifyEvent, '', false, false)]
    local procedure SetSanctionCheckStatusOnModifyCust(var Rec: Record Customer; var xRec: Record Customer; RunTrigger: Boolean)
    begin
        if Rec.IsTemporary or not RunTrigger then
            exit;
        if (Rec.Name <> xRec.Name) or
           (Rec.Address <> xRec.Address) or
           (Rec.City <> xRec.City) or
           (Rec."Country/Region Code" <> xRec."Country/Region Code") or
           (Rec."Post Code" <> xRec."Post Code")
        then
            SetSanctionCheckStatusPendingOnCust(Rec, false);
    end;

    [EventSubscriber(ObjectType::Table, Database::Vendor, OnBeforeModifyEvent, '', false, false)]
    local procedure SetSanctionCheckStatusOnModifyVend(var Rec: Record Vendor; var xRec: Record Vendor; RunTrigger: Boolean)
    begin
        if Rec.IsTemporary or not RunTrigger then
            exit;

        if (Rec.Name <> xRec.Name) or
           (Rec.Address <> xRec.Address) or
           (Rec.City <> xRec.City) or
           (Rec."Country/Region Code" <> xRec."Country/Region Code") or
           (Rec."Post Code" <> xRec."Post Code")
        then
            SetSanctionCheckStatusPendingOnVend(Rec, false);
    end;
#pragma warning restore AA0139

    [EventSubscriber(ObjectType::Table, Database::"HISSanction Data Protocol", OnAfterInsertEvent, '', false, false)]
    local procedure HISSanctionDataProtocol_OnAfterInsert(var Rec: Record "HISSanction Data Protocol"; RunTrigger: Boolean)
    var
        HISSanctionDataProtocol: Record "HISSanction Data Protocol";
    begin
        if Rec.IsTemporary or not RunTrigger then
            exit;

        // Gleiche, ältere, unverarbeitete Datensätze zu diesem Typ ändern     
        HISSanctionDataProtocol.SetFilter("Transaction No.", '<>%1', Rec."Transaction No.");
        HISSanctionDataProtocol.Setrange(Type, Rec.Type);
        HISSanctionDataProtocol.Setrange("No.", Rec."No.");
        HISSanctionDataProtocol.Setrange("Inc. Response", HISSanctionDataProtocol."Inc. Response"::" ");
        HISSanctionDataProtocol.DeleteAll();
    end;
}