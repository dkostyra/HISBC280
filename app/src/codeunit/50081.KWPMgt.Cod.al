codeunit 50081 "HISKWP Mgt"
{
    trigger OnRun()
    begin

        ImportKWPDocXMLFile(CurrFileName);
        TempData.SetFilter("Node ID", 'guid|#text|name');
        TempData.SetFilter("Parent Node ID", 'document|keywords|extension');
        if TempData.FindSet() then begin
            FindCSVFile();
            Commit();
            FindPDFFile();
        end;
    end;

    var
        TempData: Record "Data Exch. Field" temporary;
        IncDocSetup: Record "Incoming Documents Setup";
        GenJnlBatchName: Code[20];
        GenJnlTemplateName: Code[20];
        CurrColNo: Integer;
        CurrLineNo: Integer;
        GlobalEntryNo: Integer;
        BOMCretedTxt: Label 'BOM %1 created.';
        BOMExportTxt: Label 'BOM %1 exported.';
        BOMImportTxt: Label 'BOM %1 imported.';
        ItemCreatedTxt: Label 'Item %1 created.';
        ItemExportTxt: Label 'Item %1 exported.';
        ItemImportTxt: Label 'Item %1 imported.';
        CurrDirectoryName: Text[250];
        CurrFileName: Text[250];
        CurrGUID: Text[250];
        PrevElementName: Text[250];

    internal procedure ImportKWPDocXMLFile(pFilename: Text)
    var
        // ItemXMLFile: File;
        // InStream: InStream;
        // //XMLDomDoc: Automation;
        // XMLDomDocDN: DotNet XmlDocument;
        // //XMLNodeList: Automation;
        // XMLNodeListDN: DotNet XmlNodeList;
        // //XMLNodeList2: Automation;
        // XMLNodeList2DN: DotNet XmlNodeList;
        // //XMLNodeList3: Automation;
        // XMLNodeList3DN: DotNet XmlNodeList;
        // i: Integer;
        // j: Integer;
        // //XMLDomElem: Automation;
        // XMLDomElemDN: DotNet XmlElement;
        // //XMLDomElem2: Automation;
        // XMLDomElem2DN: DotNet XmlElement;
        // //XMLDomElem3: Automation;
        // XMLDomElem3DN: DotNet XmlElement;
        // XMLNodeDN: DotNet XmlNode;
        // txtOut1: Text[100];
        // txtOut2: Text[100];
        // XMLReaderDN: DotNet XmlReader;

        InStream: InStream;
        XMLDoc: XmlDocument;
        Root: XmlElement;
        Node: XmlNode;
        Records: XmlNodeList;
    begin
        IncDocSetup.Get();
        IncDocSetup.TestField("General Journal Template Name");
        IncDocSetup.TestField("General Journal Batch Name");
        IncDocSetup.TestField("HISCSV Port KWP");

        Set(IncDocSetup."General Journal Template Name", IncDocSetup."General Journal Batch Name");

        TempData.Reset();
        if TempData.FindLast() then;

        if UploadIntoStream('Upload XML Document', '', '', pFilename, InStream) then
            if XmlDocument.ReadFrom(InStream, XMLDoc) then begin
                XMLDoc.GetRoot(Root);
                Records := Root.GetChildElements();
                foreach Node in Records do
                    //e := node.AsXmlElement();
                    ReadChildNode(Node);
            end;
    end;

    internal procedure Set(pGenJnlTemplate: Code[20]; pGenJnlLineBatch: Code[20])
    begin
        GenJnlTemplateName := pGenJnlTemplate;
        GenJnlBatchName := pGenJnlLineBatch;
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

    local procedure FindCSVFile()
    var
        OPPCSVPortProcedures: Codeunit "OPP CSV Port Procedures";
    begin
        TempData.Reset();
        TempData.SetRange("Node ID", 'name');
        TempData.SetRange("Parent Node ID", 'extension');
        TempData.SetFilter(Value, '*.csv');
        CurrFileName := '';
        if TempData.FindSet() then
            repeat
                if CurrFileName = '' then begin
                    OPPCSVPortProcedures.Import(IncDocSetup."HISCSV Port KWP", TempData.Value, false);
                    CurrFileName := TempData.Value;

                end else
                    if CurrFileName <> TempData.Value then begin
                        OPPCSVPortProcedures.Import(IncDocSetup."HISCSV Port KWP", CurrDirectoryName + '\' + TempData.Value, false);
                        CurrFileName := TempData.Value;
                    end;
            until TempData.Next() = 0;
    end;

    local procedure FindPDFFile()
    var
        GLJournal: Record "Gen. Journal Line";
        BEDILbl: Label '"BEDI ""%1"""';
    begin
        TempData.Reset();
        TempData.SetFilter("Node ID", 'guid|#text|name');
        TempData.SetFilter("Parent Node ID", 'document|keywords|extension');

        //rData.SETFILTER(Value,'*.csv');
        CurrFileName := '';
        CurrGUID := '';
        CurrLineNo := 1;
        if TempData.FindSet() then begin
            CurrLineNo := TempData."Line No.";
            repeat
                if (TempData."Line No." > CurrLineNo) then begin
                    CurrLineNo := TempData."Line No.";
                    if (CurrGUID <> '') and (StrPos(CurrFileName, '.pdf') <> 0) then begin
                        GLJournal.SetRange("Journal Template Name", GenJnlTemplateName);
                        GLJournal.SetRange("Journal Batch Name", GenJnlBatchName);
                        GLJournal.SetRange(Comment, StrSubstNo(BEDILbl, CurrGUID));
                        //"BEDI ""b3f41305-34dc-47f2-87be-10473acd1fa4"""
                        if GLJournal.FindLast() then
#pragma warning disable AA0139
                            UploadPDF(CurrDirectoryName + '\' + CurrFileName, GLJournal."Line No.");
#pragma warning restore
                        CurrGUID := '';
                        CurrFileName := '';
                    end;
                end;
                if (TempData."Parent Node ID" = 'document') and (TempData."Node ID" = 'guid') then
                    CurrGUID := TempData.Value;
                if (TempData."Parent Node ID" = 'extension') and (TempData."Node ID" = 'name') then
                    if TempData."Line No." = CurrLineNo then
                        CurrFileName := TempData.Value;
            until TempData.Next() = 0;
        end;
        if (CurrGUID <> '') and (StrPos(CurrFileName, '.pdf') <> 0) then begin
            GLJournal.SetRange("Journal Template Name", GenJnlTemplateName);
            GLJournal.SetRange("Journal Batch Name", GenJnlBatchName);
            GLJournal.SetRange(Comment, CurrGUID);
            if GLJournal.FindLast() then
                if StrPos(CurrFileName, '.pdf') <> 0 then
#pragma warning disable AA0139
                    UploadPDF(CurrDirectoryName + '\' + CurrFileName, GLJournal."Line No.");
#pragma warning restore
        end;
    end;

    local procedure InsertDataField(ImportNo: Integer; LineNo: Integer; ColumnNo: Integer; Value: Text[250]; NodeName: Text[250])
    begin
        TempData.Init();
        TempData."Data Exch. No." := ImportNo;
        TempData."Line No." := LineNo;
        TempData."Column No." := ColumnNo;
        TempData.Value := Value;
        TempData."Node ID" := NodeName;
        TempData."Parent Node ID" := PrevElementName;
        TempData.Insert(true);
    end;

    local procedure InsertLog(pType: Enum HISEPlanLogType; "pNo.": Text[250]; pFilename: Text; pBOMFactor: Decimal; pEPlanNo: Text[100]; pDescription: Text[250]; IsBOM: Boolean)
    var
        rLog: Record "HISEPlan Log";
    begin
        rLog.Init();
        rLog.Type := pType;
        rLog."EPlan No." := pEPlanNo;
        rLog."BOM Factor" := pBOMFactor;
#pragma warning disable AA0139        
        rLog.Filename := pFilename;
#pragma warning restore AA0139            
        rLog.Description := pDescription;
        rLog."Import Entry No." := GlobalEntryNo;
        case pType of
            Enum::HISEPlanLogType::ItemImport:
                begin
#pragma warning disable AA0139
                    rLog."Item No." := "pNo.";
#pragma warning restore AA0139                    
                    if pDescription = '' then
                        rLog.Description := StrSubstNo(ItemImportTxt, "pNo.");
                end;
            Enum::HISEPlanLogType::ItemExport:
                begin
#pragma warning disable AA0139
                    rLog."Item No." := "pNo.";
#pragma warning restore AA0139                    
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
#pragma warning disable AA0139
                    rLog."Item No." := "pNo.";
#pragma warning restore AA0139                    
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
#pragma warning disable AA0139
                    rLog."Item No." := "pNo.";
#pragma warning restore AA0139                    
                    if pDescription = '' then
                        rLog.Description := StrSubstNo(ItemCreatedTxt, "pNo.");
                end;
            Enum::HISEPlanLogType::BOMModified:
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
                        rLog."Item No." := Copystr("pNo.", 1, 20);
                    rLog."EPlan No." := pEPlanNo;
                    rLog.Description := pDescription;
                end;
        end;
        rLog.Insert(true);
    end;

    local procedure ReadChildNode(CurrXMLNode: XmlNode)
    var
        CurrElementName: Text;
        CurrElementValue: Text;
        XMLAttrib: XmlAttribute;
        TempXMLAttribList: XmlAttributeCollection;
        e: XmlElement;
        CurrXMLNode1: XmlNode;
        XMLNode1: XmlNode;
        TempXMLNodeList: XmlNodeList;
    begin
        CurrXMLNode1 := CurrXMLNode;
        if CurrXMLNode1.IsXmlElement then begin
            CurrElementName := e.Name;
            CurrElementValue := CurrXMLNode1.AsXmlElement().InnerText;
            CurrColNo += 1;
#pragma warning disable AA0139
            PrevElementName := CurrElementName;
#pragma warning restore
            if CurrElementName = 'document' then
                CurrLineNo += 1;
#pragma warning disable AA0139
            InsertDataField(1, CurrLineNo, CurrColNo, Format(CurrXMLNode1.AsXmlElement().InnerText), CurrElementName);
#pragma warning restore
            GlobalEntryNo := TempData."Line No.";
            TempXMLAttribList := e.Attributes();
            foreach XMLAttrib in TempXMLAttribList do begin
                XMLNode1 := XMLAttrib.AsXmlNode();
                ReadChildNode(XMLNode1);
            end;
            TempXMLNodeList := e.GetChildNodes();
            foreach XMLNode1 in TempXMLNodeList do
                ReadChildNode(XMLNode1);
        end;
        if CurrXMLNode1.IsXmlAttribute then begin
            CurrElementName := e.Name;
            CurrElementValue := CurrXMLNode1.AsXmlElement().InnerText;
            CurrColNo += 1;
#pragma warning disable AA0139
            InsertDataField(1, CurrLineNo, CurrColNo, Format(CurrXMLNode1.AsXmlElement().InnerText), CurrElementName);
#pragma warning restore
            GlobalEntryNo := TempData."Line No.";
        end;
        if CurrXMLNode1.IsXmlText then begin
            CurrElementName := e.Name;
            CurrElementValue := CurrXMLNode1.AsXmlElement().InnerText;
            CurrColNo += 1;
#pragma warning disable AA0139
            InsertDataField(1, CurrLineNo, CurrColNo, Format(CurrXMLNode1.AsXmlElement().InnerText), CurrElementName);
#pragma warning restore
            GlobalEntryNo := TempData."Line No.";
        end;
    end;  //CASE

    local procedure UploadPDF(pFileName: Text[250]; pLineNo: Integer)
    var
        TempIncDocAttOverview: Record "Inc. Doc. Attachment Overview" temporary;
        TempIncDocAtt: Record "Inc. Doc. Attachment Overview" temporary;
        IncomingDocument: Record "Incoming Document";
        IncomingDocumentAttachment: Record "Incoming Document Attachment";
        ImpAtt: Codeunit "Import Attachment - Inc. Doc.";
        TempBlob: Codeunit "Temp Blob";

    begin
        IncomingDocumentAttachment.INIT();
        IncomingDocumentAttachment.SetRange("Journal Template Name Filter", GenJnlTemplateName);
        IncomingDocumentAttachment.SetRange("Journal Batch Name Filter", GenJnlBatchName);
        IncomingDocumentAttachment.SetRange("Journal Line No. Filter", pLineNo);
        ImpAtt.ImportAttachment(IncomingDocumentAttachment, pFileName, TempBlob);

        if IncomingDocumentAttachment.Import() then
            if IncomingDocument.Get(IncomingDocumentAttachment."Incoming Document Entry No.") then
                TempIncDocAttOverview.InsertFromIncomingDocument(IncomingDocument, TempIncDocAtt);
    end;
}
