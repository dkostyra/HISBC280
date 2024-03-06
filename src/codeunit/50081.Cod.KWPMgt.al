codeunit 50081 "HISKWP Mgt"
{
    trigger OnRun()
    begin

        //CurrFileName := FileMgt.OpenFileDialog('Import Document xml File', '', 'XML Files (*.xml)|*.xml');
        ImportKWPDocXMLFile(CurrFileName);
        //MESSAGE('Anz: %1',DocCount);
        rData.SetFilter("Node ID", 'guid|#text|name');
        rData.SetFilter("Parent Node ID", 'document|keywords|extension');
        if rData.FindSet() then begin
            FindCSVFile();
            Commit();
            FindPDFFile();
        end;
    end;

    var
        rData: Record "Data Exch. Field" temporary;
        IncDocSetup: Record "Incoming Documents Setup";
        GlobalTreat: Boolean;
        GenJnlBatchName: Code[20];
        GenJnlTemplateName: Code[20];
        CurrColNo: Integer;
        CurrLineNo: Integer;
        DocCount: Integer;
        GlobalEntryNo: Integer;
        NextEplanNo: Integer;
        txtBOMCreted: Label 'BOM %1 created.';
        txtBOMExport: Label 'BOM %1 exported.';
        txtBOMImport: Label 'BOM %1 imported.';
        txtItemCreated: Label 'Item %1 created.';
        txtItemExport: Label 'Item %1 exported.';
        txtItemImport: Label 'Item %1 imported.';
        CurrDirectoryName: Text[250];
        CurrFileName: Text[250];
        CurrGUID: Text[250];
        PrevElementName: Text[250];

    internal procedure ImportKWPDocXMLFile(pFilename: Text[150])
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

        rData.Reset();
        if rData.FindLast() then
            NextEplanNo := rData."Line No."
        else
            NextEplanNo := 0;
        // XMLDomDocDN := XMLDomDocDN.XmlDocument;
        // if pFilename = '' then
        //     CurrFileName := 'C:\Users\hiadkadm\Desktop\KWP_Data\document.xml'
        // else
        //     CurrFileName := pFilename;
        // CurrDirectoryName := FileMgt.GetDirectoryName(CurrFileName);
        // if GuiAllowed then
        //     f.Open('Reading xml File ########1#');
        // XMLDomDocDN.Load(CurrFileName);
        // XMLNodeListDN := XMLDomDocDN.ChildNodes;
        // //MESSAGE(FORMAT(XMLNodeListDN.Count));
        // for i := 0 to XMLNodeListDN.Count - 1 do begin

        //     XMLNodeDN := XMLNodeListDN.Item(i);
        //     if GuiAllowed then
        //         f.Update(1, XMLNodeDN);
        //     ReadChildNode(XMLNodeDN);
        // end;
        // if GuiAllowed then
        //     f.Close;
        if UploadIntoStream('Upload XML Document', '', '', pFilename, InStream) then
            if XmlDocument.ReadFrom(InStream, XMLDoc) then begin
                XMLDoc.GetRoot(Root);
                Records := Root.GetChildElements();
                foreach Node in Records do
                    //e := node.AsXmlElement();
                    ReadChildNode(Node);
            end;
    end;

    local procedure FindCSVFile()
    var
        OPPCSVPortProcedures: Codeunit "OPP CSV Port Procedures";
    begin
        rData.Reset();
        rData.SetRange("Node ID", 'name');
        rData.SetRange("Parent Node ID", 'extension');
        rData.SetFilter(Value, '*.csv');
        CurrFileName := '';
        if rData.FindSet() then
            repeat
                if CurrFileName = '' then begin
                    OPPCSVPortProcedures.Import(IncDocSetup."HISCSV Port KWP", rData.Value, false);
                    CurrFileName := rData.Value;

                end else
                    if CurrFileName <> rData.Value then begin
                        OPPCSVPortProcedures.Import(IncDocSetup."HISCSV Port KWP", CurrDirectoryName + '\' + rData.Value, false);
                        CurrFileName := rData.Value;
                    end;
            until rData.Next() = 0;
    end;

    local procedure FindPDFFile()
    var
        GLJournal: Record "Gen. Journal Line";
    begin
        rData.Reset();
        rData.SetFilter("Node ID", 'guid|#text|name');
        rData.SetFilter("Parent Node ID", 'document|keywords|extension');

        //rData.SETFILTER(Value,'*.csv');
        CurrFileName := '';
        CurrGUID := '';
        CurrLineNo := 1;
        if rData.FindSet() then begin
            CurrLineNo := rData."Line No.";
            repeat
                if (rData."Line No." > CurrLineNo) then begin
                    CurrLineNo := rData."Line No.";
                    if (CurrGUID <> '') and (StrPos(CurrFileName, '.pdf') <> 0) then begin
                        GLJournal.SetRange("Journal Template Name", GenJnlTemplateName);
                        GLJournal.SetRange("Journal Batch Name", GenJnlBatchName);
                        GLJournal.SetRange(Comment, StrSubstNo('"BEDI ""%1"""', CurrGUID));
                        //"BEDI ""b3f41305-34dc-47f2-87be-10473acd1fa4"""
                        if GLJournal.FindLast() then
                            UploadPDF(CurrGUID, CurrDirectoryName + '\' + CurrFileName, GLJournal."Line No.");
                        CurrGUID := '';
                        CurrFileName := '';
                    end;
                end;
                if (rData."Parent Node ID" = 'document') and (rData."Node ID" = 'guid') then
                    CurrGUID := rData.Value;
                if (rData."Parent Node ID" = 'extension') and (rData."Node ID" = 'name') then
                    if rData."Line No." = CurrLineNo then
                        CurrFileName := rData.Value;
            until rData.Next() = 0;
        end;
        if (CurrGUID <> '') and (StrPos(CurrFileName, '.pdf') <> 0) then begin
            GLJournal.SetRange("Journal Template Name", GenJnlTemplateName);
            GLJournal.SetRange("Journal Batch Name", GenJnlBatchName);
            GLJournal.SetRange(Comment, CurrGUID);
            if GLJournal.FindLast() then
                if StrPos(CurrFileName, '.pdf') <> 0 then
                    UploadPDF(CurrGUID, CurrDirectoryName + '\' + CurrFileName, GLJournal."Line No.");
        end;
    end;

    local procedure UploadPDF(pGUID: Text[250]; pFileName: Text[250]; pLineNo: Integer)
    var
#pragma warning disable AL0432
        IncDocAttOverview: Record "Inc. Doc. Attachment Overview" temporary;
        TempIncDocAtt: Record "Inc. Doc. Attachment Overview" temporary;
# pragma warning restore AL0432       

        IncomingDocument: Record "Incoming Document";
        IncomingDocumentAttachment: Record "Incoming Document Attachment";
        ImpAtt: Codeunit "Import Attachment - Inc. Doc.";
        TempBlob: Codeunit "Temp Blob";
        Success: Boolean;

    begin
        //IncomingDocumentAttachment.INIT;
        IncomingDocumentAttachment.SetRange("Journal Template Name Filter", GenJnlTemplateName);
        IncomingDocumentAttachment.SetRange("Journal Batch Name Filter", GenJnlBatchName);
        IncomingDocumentAttachment.SetRange("Journal Line No. Filter", pLineNo);
        //IncomingDocumentAttachment.Name := pFileName;
        Success := ImpAtt.ImportAttachment(IncomingDocumentAttachment, pFileName, TempBlob);

        if IncomingDocumentAttachment.Import() then
            if IncomingDocument.Get(IncomingDocumentAttachment."Incoming Document Entry No.") then
                IncDocAttOverview.InsertFromIncomingDocument(IncomingDocument, TempIncDocAtt);
        //LoadDataFromIncomingDocument(IncomingDocument);
    end;

    local procedure ReadChildNode(CurrXMLNode: XmlNode)
    var
        CurrElementName: Text[50];
        CurrElementValue: Text[250];
        XMLAttrib: XmlAttribute;
        TempXMLAttribList: XmlAttributeCollection;
        e: XmlElement;
        CurrXMLNode1: XmlNode;
        XMLNode1: XmlNode;
        TempXMLNodeList: XmlNodeList;
    begin
        CurrXMLNode1 := CurrXMLNode;
        // case Format(CurrXMLNode1.NodeType) of
        //     'Element':
        if CurrXMLNode1.IsXmlElement then begin
            CurrElementName := e.Name;
            CurrElementValue := CurrXMLNode1.AsXmlElement().InnerText;
            CurrColNo += 1;
            PrevElementName := CurrElementName;
            if CurrElementName = 'document' then
                CurrLineNo += 1;
            InsertDataField(1, CurrLineNo, CurrColNo, Format(CurrXMLNode1.AsXmlElement().InnerText), CurrElementName);
            GlobalEntryNo := rData."Line No.";
            TempXMLAttribList := e.Attributes();
            // for k := 0 to TempXMLAttribList.Count - 1 do
            //     // ReadChildNode(TempXMLAttribList.Item(k));
            //     ReadChildNode(CurrXMLElement, CurrXMLNode1);
            foreach XMLAttrib in TempXMLAttribList do begin
                XMLNode1 := XMLAttrib.AsXmlNode();
                ReadChildNode(XMLNode1);
            end;
            TempXMLNodeList := e.GetChildNodes();
            foreach XMLNode1 in TempXMLNodeList do
                ReadChildNode(XMLNode1);
            // for j := 0 to TempXMLNodeList.Count - 1 do
            //     // ReadChildNode(TempXMLNodeList.Item(j));
            //     TempXMLNodeList.Get(j,CurrXMLNode1);
            //     ReadChildNode(CurrXMLElement, CurrXMLNode1);
        end;
        // 'Attribute':
        if CurrXMLNode1.IsXmlAttribute then begin
            CurrElementName := e.Name;
            CurrElementValue := CurrXMLNode1.AsXmlElement().InnerText;
            CurrColNo += 1;
            InsertDataField(1, CurrLineNo, CurrColNo, Format(CurrXMLNode1.AsXmlElement().InnerText), CurrElementName);
            GlobalEntryNo := rData."Line No.";
        end;
        if CurrXMLNode1.IsXmlText then begin
            CurrElementName := e.Name;
            CurrElementValue := CurrXMLNode1.AsXmlElement().InnerText;
            //IF CurrElementName = 'document guid' THEN BEGIN
            CurrColNo += 1;
            InsertDataField(1, CurrLineNo, CurrColNo, Format(CurrXMLNode1.AsXmlElement().InnerText), CurrElementName);
            GlobalEntryNo := rData."Line No.";
            //END;
        end;
    end;  //CASE

    local procedure InsertDataField(ImportNo: Integer; LineNo: Integer; ColumnNo: Integer; Value: Text[250]; NodeName: Text[250])
    begin
        rData.Init();
        rData."Data Exch. No." := ImportNo;
        rData."Line No." := LineNo;
        rData."Column No." := ColumnNo;
        rData.Value := Value;
        rData."Node ID" := NodeName;
        rData."Parent Node ID" := PrevElementName;
        rData.Insert(true);
        DocCount += 1;
    end;

    local procedure InsertLog(pType: Option " ","Item Import","Item Export","BOM Import","BOM Export","Item Created","BOM Created","Item modified","BOM modified",Error; "pNo.": Text[250]; pFilename: Text; pBOMFactor: Decimal; pEPlanNo: Text[100]; pDescription: Text[250]; IsBOM: Boolean)
    var
        rLog: Record "HISEPlan Log";
    begin
        rLog.Init();
        rLog.Type := pType;
        rLog."EPlan No." := pEPlanNo;
        rLog."BOM Factor" := pBOMFactor;
        rLog.Filename := pFilename;
        rLog.Description := pDescription;
        rLog."Import Entry No." := GlobalEntryNo;
        case pType of
            pType::"Item Import":
                begin
                    rLog."Item No." := "pNo.";
                    if pDescription = '' then
                        rLog.Description := StrSubstNo(txtItemImport, "pNo.");
                end;
            pType::"Item Export":
                begin
                    rLog."Item No." := "pNo.";
                    if pDescription = '' then
                        rLog.Description := StrSubstNo(txtItemExport, "pNo.");
                end;
            pType::"BOM Import":
                begin
                    rLog."BOM No." := "pNo.";
                    if pDescription = '' then
                        rLog.Description := StrSubstNo(txtBOMImport, "pNo.");
                end;
            pType::"BOM Export":
                begin
                    rLog."BOM No." := "pNo.";
                    if pDescription = '' then
                        rLog.Description := StrSubstNo(txtBOMExport, "pNo.");
                end;
            pType::"Item Created":
                begin
                    rLog."Item No." := "pNo.";
                    if pDescription = '' then
                        rLog.Description := StrSubstNo(txtItemCreated, "pNo.");
                end;
            pType::"BOM Created":
                begin
                    rLog."BOM No." := "pNo.";
                    if pDescription = '' then
                        rLog.Description := StrSubstNo(txtBOMCreted, "pNo.");
                end;
            pType::"Item modified":
                begin
                    rLog."Item No." := "pNo.";
                    if pDescription = '' then
                        rLog.Description := StrSubstNo(txtItemCreated, "pNo.");
                end;
            pType::"BOM modified":
                begin
                    rLog."BOM No." := "pNo.";
                    if pDescription = '' then
                        rLog.Description := StrSubstNo(txtBOMCreted, "pNo.");
                end;
            pType::Error:
                begin
                    if IsBOM then
                        rLog."BOM No." := "pNo."
                    else
                        rLog."Item No." := "pNo.";
                    rLog."EPlan No." := pEPlanNo;
                    rLog.Description := pDescription;
                    GlobalTreat := false;
                end;
        end;
        rLog.Insert(true);
    end;

    local procedure DeleteLog(pType: Option Item,BOM)
    var
        rLog: Record "HISEPlan Log";
    begin
        if pType = pType::BOM then begin
            rLog.SetFilter(Type, '%1|%2', rLog.Type::"BOM Import", rLog.Type::Error);
            rLog.SetFilter("BOM No.", '<>%1', '');
        end else
            rLog.SetFilter(Type, '%1|%2', rLog.Type::"Item Import", rLog.Type::Error);
        //rLog.SETFILTER("Item No.",'<>%1','');
        rLog.DeleteAll();
    end;

    internal procedure Set(pGenJnlTemplate: Code[20]; pGenJnlLineBatch: Code[20])
    begin
        GenJnlTemplateName := pGenJnlTemplate;
        GenJnlBatchName := pGenJnlLineBatch;
    end;
}
