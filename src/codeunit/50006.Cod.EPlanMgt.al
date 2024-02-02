codeunit 50006 "HISEPlan Mgt"
{

    trigger OnRun()
    var
        Item: Record Item;
    begin
        //CreateEplanItemXMLFile;
        //ImportEPlanItemXMLFile('');
        ImportEPlanItemBOMFile('');
    end;

    var
        //XMLInStream: InStream;
        //TempBlob: Record TempBlob temporary;
        CurrAttrib: Integer;
        rEPlan: Record "HISEPlan Item Im-/Export";
        rEPlanBOM: Record "HISEPlan BOM Import";
        NextEplanNo: Integer;
        txtItemImport: Label 'Item %1 imported.';
        txtItemExport: Label 'Item %1 exported.';
        txtBOMImport: Label 'BOM %1 imported.';
        txtBOMExport: Label 'BOM %1 exported.';
        txtItemCreated: Label 'Item %1 created.';
        txtBOMCreted: Label 'BOM %1 created.';
        CurrFileName: Text[250];
        ConfTemplMgt: Codeunit "Config. Template Management";
        ConfTemplHeader: Record "Config. Template Header";
        //txtItemModified: Label 'Item %1 modified.';
        //txtBOMModified: Label 'BOM %1 modified.';
        CurrMainName: Text[250];
        CurrGroupName: Text[250];
        CurrGroupAmount: Decimal;
        f: Dialog;
        GlobalTreat: Boolean;
        bLastMapWasFound: Boolean;
        CurrBOMElementName: Text[50];
        GlobalEntryNo: Integer;

    procedure CreateEplanItemXMLFile(pFilename: Text[150])
    begin
        BuildEPlanItemXMLFile(pFilename);
    end;

    local procedure BuildEPlanItemXMLFile(pFilename: Text[150])
    var
        rItem: Record Item;
        FileName: Text[250];
        //xmlWriter: DotNet XmlTextWriter;
        //EncodingText: DotNet Encoding;
        rEplanImEx: Record "HISEPlan Item Im-/Export";
        rVendor: Record Vendor;
        rItemTrans: Record "Item Translation";
    begin
        rEplanImEx.SetRange(Direction, rEplanImEx.Direction::Export);
        rEplanImEx.DeleteAll;
        rEplanImEx.Reset;
        if rEplanImEx.FindLast then
            NextEplanNo := rEplanImEx."Entry No." + 1
        else
            NextEplanNo := 1;

        rItem.Reset;
        rItem.SetFilter("HISEPlan No.", '<>%1', '');

        if rItem.FindSet then
            repeat
                rEplanImEx.Init;
                rEplanImEx."Entry No." := NextEplanNo;
                NextEplanNo += 1;
                rEplanImEx."EPlan No." := rItem."HISEPlan No.";
                rEplanImEx."Item No." := rItem."No.";
                rEplanImEx."Vendor Item No." := rItem."Vendor Item No.";
                rEplanImEx."EPlan Description" := rItem.Description;
                rEplanImEx."Eplan Description 2" := rItem."Description 2";
                rEplanImEx."Description 2" := rItem."Description 2";
                rItemTrans.Reset;
                rItemTrans.SetRange("Item No.", rItem."No.");
                rItemTrans.SetRange("Language Code", 'ENU');
                if rItemTrans.FindFirst then begin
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
            until rItem.Next = 0;
    end;

    procedure BuildChangedEPlanItemXMLFile(pFilename: Text[150])
    var
        rItem: Record Item;
        FileName: Text[250];
        //xmlWriter: DotNet XmlTextWriter;
        //EncodingText: DotNet Encoding;
        rEplanImEx: Record "HISEPlan Item Im-/Export";
        rVendor: Record Vendor;
        rLog: Record "HISEPlan Log";
        ExportBeginDate: Date;
        rItemTrans: Record "Item Translation";
    begin
        rEplanImEx.SetRange(Direction, rEplanImEx.Direction::Export);
        rEplanImEx.DeleteAll;
        rEplanImEx.Reset;
        if rEplanImEx.FindLast then
            NextEplanNo := rEplanImEx."Entry No." + 1
        else
            NextEplanNo := 1;

        rItem.Reset;
        rItem.SetFilter("HISEPlan No.", '<>%1', '');

        if rItem.FindSet then
            repeat
                rLog.SetRange(Type, rLog.Type::"Item Export");
                //rLog.SETRANGE("Item No.",rItem."No.");
                if rLog.FindLast then
                    ExportBeginDate := rLog."Log Date"
                else
                    ExportBeginDate := 0D;

                if rItem."Last Date Modified" >= ExportBeginDate then begin
                    rEplanImEx.Init;
                    rEplanImEx."Entry No." := NextEplanNo;
                    NextEplanNo += 1;
                    rEplanImEx."EPlan No." := rItem."HISEPlan No.";
                    rEplanImEx."Item No." := rItem."No.";
                    rEplanImEx."Vendor Item No." := rItem."Vendor Item No.";
                    rEplanImEx."EPlan Description" := rItem.Description;
                    rEplanImEx."Eplan Description 2" := rItem."Description 2";
                    rEplanImEx."Description 2" := rItem."Description 2";
                    rItemTrans.Reset;
                    rItemTrans.SetRange("Item No.", rItem."No.");
                    rItemTrans.SetRange("Language Code", 'ENU');
                    if rItemTrans.FindFirst then begin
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
            until rItem.Next = 0;
    end;

    procedure WriteEplanXmlFile(pFilename: Text[150])
    var
        FileName: Text[250];
        // xmlWriter: DotNet XmlTextWriter;
        // EncodingText: DotNet Encoding;
        rEplanImEx: Record "HISEPlan Item Im-/Export";
        rVendor: Record Vendor;
        XMLDoc: XMLDocument;
        XMLDec: XMLDeclaration;
        XMLAttrib: XmlAttribute;
        XMLTxt: XMLText;
        RootNode: XMLElement;
        ParentNode: XMLElement;
        ChildNode: XMLElement;
        InS: Instream;
        OutS: OutStream;
        TmpBlob: Codeunit "Temp Blob";
        ReadTxt: Text;
        WriteTxt: Text;
    begin
        rEplanImEx.Reset;
        rEplanImEx.SetRange(Direction, rEplanImEx.Direction::Export);
        rEplanImEx.SetRange(Treated, false);
        if rEplanImEx.FindSet then begin
            // if pFilename = '' then
            //     pFilename := 'C:\Users\HIADKADM\Desktop\EPlan\Request2.xml';

            CurrFileName := pFilename;
            // if IsNull(xmlWriter) then
            //     xmlWriter := xmlWriter.XmlTextWriter(pFilename, EncodingText.Unicode);
            XMLDoc := xmlDocument.Create();
            XMLDec := XmlDeclaration.Create('1.0', 'UTF-16', '');
            XMLDoc.SetDeclaration(XMLDec);
            RootNode := XMLElement.Create('Parts');
            XMLDoc.Add(RootNode);
            // xmlWriter.Formatting(1);
            // xmlWriter.WriteStartDocument();
            // xmlWriter.WriteStartElement('Parts', '');

            repeat
                ChildNode := XmlElement.Create('Part');
                RootNode.Add(ChildNode);
                ParentNode := ChildNode;
                ChildNode := XMLElement.Create('Properties');
                ParentNode.Add(ChildNode);
                ParentNode := ChildNode;

                ChildNode := XmlElement.Create('PartProperty');
                ChildNode.SetAttribute('PropertyIndex', '1');
                XMLTxt := XMLText.Create(MapExportValue(rEplanImEx."EPlan No.", rEplanImEx.FieldNo("EPlan No.")));
                ChildNode.Add(XMLTxt);
                ParentNode.Add(ChildNode);

                ChildNode := XmlElement.Create('PartProperty');
                ChildNode.SetAttribute('PropertyIndex', '2');
                XMLTxt := XMLText.Create(MapExportValue(rEplanImEx."Item No.", rEplanImEx.FieldNo("Item No.")));
                ChildNode.Add(XMLTxt);
                ParentNode.Add(ChildNode);
                // xmlWriter.WriteStartElement('PartProperty', '');
                // xmlWriter.WriteAttributeString('PropertyIndex', '1');
                // xmlWriter.WriteString(MapExportValue(rEplanImEx."EPlan No.", rEplanImEx.FieldNo("EPlan No.")));
                // xmlWriter.WriteEndElement;

                // xmlWriter.WriteStartElement('PartProperty', '');
                // xmlWriter.WriteAttributeString('PropertyIndex', '2');
                // xmlWriter.WriteString(MapExportValue(rEplanImEx."Item No.", rEplanImEx.FieldNo("Item No.")));
                // xmlWriter.WriteEndElement;

                //xmlWriter.WriteStartElement('PartProperty','');
                //xmlWriter.WriteAttributeString('PropertyIndex','3');
                //xmlWriter.WriteString(MapExportValue(rEplanImEx."Vendor Item No.",rEplanImEx.FIELDNO("Vendor Item No.")));
                //xmlWriter.WriteEndElement;

                //xmlWriter.WriteStartElement('PartProperty','');
                //xmlWriter.WriteAttributeString('PropertyIndex','4');
                //xmlWriter.WriteString(MapExportValue(rEplanImEx."Description 2",rEplanImEx.FIELDNO("Description 2")));
                //xmlWriter.WriteEndElement;
                ChildNode := XmlElement.Create('PartProperty');
                ChildNode.SetAttribute('PropertyIndex', '13');
                if rEplanImEx.Blocked then
                    XMLTxt := XMLText.Create('1')
                else
                    XMLTxt := XMLText.Create('0');
                ChildNode.Add(XMLTxt);
                ParentNode.Add(ChildNode);

                // xmlWriter.WriteStartElement('PartProperty', '');
                // xmlWriter.WriteAttributeString('PropertyIndex', '13');
                // if rEplanImEx.Blocked then
                //     xmlWriter.WriteString('1')
                // else
                //     xmlWriter.WriteString('0');
                // xmlWriter.WriteEndElement;

                // xmlWriter.WriteEndElement;
                // xmlWriter.WriteEndElement;
                InsertLog(2, rEplanImEx."Item No.", CopyStr(CurrFileName, 1, 250), 0, rEplanImEx."EPlan No.", '', false);
                rEplanImEx.Treated := true;
                rEplanImEx.Modify;
            until rEplanImEx.Next = 0;
            // xmlWriter.WriteEndElement;
            // xmlWriter.WriteEndDocument;
            // xmlWriter.Close;
            TmpBlob.Createinstream(InS);
            TmpBlob.CreateOutStream(OutS);
            XMLDoc.WriteTo(OutS);
            OutS.WriteText(WriteTxt);
            InS.ReadText(WriteTxt);
            DownloadFromStream(InS, '', '', '', pFilename);


        end;
    end;

    procedure ImportEPlanItemXMLFile(pFilename: Text[150])
    var
        // ItemXMLFile: File;
        // InStream: InStream;
        // XMLDomDoc: Automation;
        // //XMLDomDocDN: DotNet XmlDocument;
        // XMLDomDocDN: XmlDocument;
        // XMLNodeList: Automation;
        // XMLNodeListDN: DotNet XmlNodeList;
        // XMLNodeList2: Automation;
        // XMLNodeList2DN: DotNet XmlNodeList;
        // XMLNodeList3: Automation;
        // XMLNodeList3DN: DotNet XmlNodeList;
        // i: Integer;
        // j: Integer;
        // XMLDomElem: Automation;
        // XMLDomElemDN: DotNet XmlElement;
        // XMLDomElem2: Automation;
        // XMLDomElem2DN: DotNet XmlElement;
        // XMLDomElem3: Automation;
        // XMLDomElem3DN: DotNet XmlElement;
        // XMLNodeDN: DotNet XmlNode;
        // txtOut1: Text[100];
        // txtOut2: Text[100];
        // XMLReaderDN: DotNet XmlReader;
        InStream: InStream;
        XMLDoc: XmlDocument;
        Root: XMLElement;
        Records: XmlNodeList;
        Node: XMLNode;
        e: XMLElement;
    begin
        rEPlan.SetRange(rEPlan.Direction, rEPlan.Direction::Import);
        rEPlan.SetRange(Treated, true);
        rEPlan.DeleteAll;
        rEPlan.SetRange(Treated, false);
        if rEPlan.FindSet then
            if Confirm('Es sind unbehandelte Importdaten vorhanden. Möchten Sie diese beibehalten?', true) then
                rEPlan.DeleteAll;
        Commit;
        rEPlan.Reset;
        if rEPlan.FindLast then
            NextEplanNo := rEPlan."Entry No."
        else
            NextEplanNo := 0;
        //XMLDomDocDN := XMLDomDocDN.XmlDocument;
        // if pFilename = '' then
        //     CurrFileName := 'C:\Users\HIADKADM\Desktop\EPlan\Artikel.xml'
        // else
        //     CurrFileName := pFilename;
        // if GuiAllowed then
        //f.Open('Reading xml File ########1#');
        IF UploadIntoStream('Upload XML Document', '', '', pFileName, InStream) then
            if XmlDocument.ReadFrom(InStream, XMLDoc) then begin
                XMLDoc.GetRoot(Root);
                Records := Root.GetChildElements();
                foreach Node in Records do begin
                    e := node.AsXmlElement();
                    ReadChildNode(Node);
                end;
                CheckItems;
            end;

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

    end;

    procedure ImportEPlanItemBOMFile(pFilename: Text[150])
    var
        ItemXMLFile: File;
        InStream: InStream;
        //XMLDomDoc: Automation;
        XMLDoc: XmlDocument;
        //XMLNodeList: Automation;
        //XMLNodeListDN: XmlNodeList;
        //XMLNodeList2: Automation;
        //XMLNodeList2DN: XmlNodeList;
        //XMLNodeList3: Automation;
        //XMLNodeList3DN: XmlNodeList;
        //i: Integer;
        //j: Integer;
        //XMLDomElem: Automation;
        //XMLDomElemDN:  XmlElement;
        //XMLDomElem2: Automation;
        //XMLDomElem2DN: XmlElement;
        //XMLDomElem3: Automation;
        //XMLDomElem3DN:  XmlElement;
        //XMLNodeDN:  XmlNode;
        //txtOut1: Text[100];
        //txtOut2: Text[100];
        Root: XMLElement;
        e: XMLElement;
        Records: XmlNodeList;
        Node: xmlNode;
    //XMLReaderDN: DotNet XmlReader;
    begin
        rEPlanBOM.SetRange(rEPlanBOM.Direction, rEPlanBOM.Direction::Import);
        rEPlanBOM.SetRange(Treated, true);
        if rEPlanBOM.FindSet then
            rEPlanBOM.DeleteAll;
        rEPlanBOM.SetRange(Treated, false);
        if rEPlanBOM.FindSet then
            if not Confirm('Es sind unbehandelte Importdaten vorhanden. Möchten Sie diese beibehalten?', true) then
                rEPlanBOM.DeleteAll;
        Commit;
        rEPlanBOM.Reset;
        if rEPlanBOM.FindLast then
            NextEplanNo := rEPlanBOM."Entry No."
        else
            NextEplanNo := 0;
        //XMLDomDocDN := XMLDomDocDN.XmlDocument;
        // if pFilename = '' then
        //     //CurrFileName := 'C:\Users\HIADKADM\Desktop\EPlan\new eplan files\2.8_202764_BUK_FT01_RI.xml'
        //     Error('No Filename')
        // else
        //     CurrFileName := pFilename;

        IF UploadIntoStream('Upload XML Document', '', '', pFileName, InStream) then
            if XmlDocument.ReadFrom(InStream, XMLDoc) then begin
                XMLDoc.GetRoot(Root);
                Records := Root.GetChildElements();
                foreach Node in Records do begin
                    e := node.AsXmlElement();
                    ReadBOMChildNode(Node);
                end;
            end;


        // if GuiAllowed then
        //     f.Open('Reading xml File ########1#');
        // XMLDomDocDN.Load(CurrFileName);
        // XMLNodeListDN := XMLDomDocDN.ChildNodes;
        // //MESSAGE(FORMAT(XMLNodeListDN.Count));
        // for i := 0 to XMLNodeListDN.Count - 1 do begin

        //     XMLNodeDN := XMLNodeListDN.Item(i);
        //     if GuiAllowed then
        //         f.Update(1, XMLNodeDN);
        //     ReadBOMChildNode(XMLNodeDN);
        // end;
        InsertLog(3, '', CopyStr(CurrFileName, 1, 250), 0, rEPlanBOM.ExternalMainName, 'BOM eingelesen.', true);
        // if GuiAllowed then
        //     f.Close;
        //CheckItems;
    end;

    local procedure ReadChildNode(CurrXMLNode: XmlNode)
    var
        TempXMLNodeList: XmlNodeList;
        //DotNet XmlNodeList;
        TempXMLAttribList: XmlAttributeCollection;
        //DotNet XmlAttributeCollection;
        j: Integer;
        k: Integer;
        CurrXMLNode1: XmlNode;
        XMLNode1: XMLNode;
        XMLAttrib: XMLAttribute;
        //DotNet XmlNode;
        CurrElementName: Text[50];
        e: XMLElement;
    begin
        e := CurrXMLNode.AsXmlElement();
        CurrXMLNode1 := CurrXMLNode;
        If CurrXMLNode1.IsXmlElement then
        // case Format(CurrXMLNode1.NodeType) of
        //     'Element':
                begin
            CurrElementName := e.Name; //CurrXMLNode1.Name;
            if CurrElementName = 'Properties' then begin
                NextEplanNo += 1;
                rEPlan.Init;
                rEPlan."Entry No." := NextEplanNo;
                rEPlan.Direction := rEPlan.Direction::Import;
                rEPlan.Treated := false;
                rEPlan.Insert(true);
                GlobalEntryNo := rEPlan."Entry No.";
            end;
            // TempXMLAttribList := CurrXMLElement.Attributes();  //CurrXMLNode1.Attributes;
            // for k := 0 to TempXMLAttribList.Count - 1 do begin
            //     //ReadChildNode(TempXMLAttribList.Item(k));

            //     ReadChildNode(CurrXMLElement, CurrXMLNode1);
            // end;
            // TempXMLNodeList := CurrXMLElement.GetChildNodes(); //CurrXMLNode1.ChildNodes;
            // for j := 0 to TempXMLNodeList.Count - 1 do BEGIN

            //     //ReadChildNode(TempXMLNodeList.Item(j));
            //     TempXMLNodeList.Get(j,CurrXMLNode1);
            //     ReadChildNode(CurrXMLElement, CurrXMLNode1);
            // end;
            TempXMLAttribList := e.Attributes;
            // for k := 0 to TempXMLAttribList.Count - 1 do
            //     // ReadChildNode(TempXMLAttribList.Item(k));
            //     ReadChildNode(CurrXMLElement, CurrXMLNode1);
            foreach XMLAttrib in TempXMLAttribList do begin
                CurrXMLNode1 := XMLAttrib.AsXmlNode();
                ReadChildNode(CurrXMLNode1);
            end;
            TempXMLNodeList := e.GetChildNodes;
            foreach XMLNode1 in TempXMLNodeList do begin
                ReadChildNode(XMLNode1);
            end;
        end;
        // Attribute':
        IF CurrXMLNode1.IsXmlAttribute then begin
            Evaluate(CurrAttrib, CurrXMLNode1.AsXmlElement().InnerText);
        end;
        //'Text':
        If CurrXMLNode1.IsXmlText then begin
            case CurrAttrib of
                1:
                    begin
                        rEPlan."EPlan No." := CurrXMLNode1.AsXmlElement().InnerText;
                        //InsertLog(1,rEPlan."Item No.",COPYSTR(CurrFileName,1,250),0,rEPlan."EPlan No.",'Record temp. stored');
                    end;
                2:
                    rEPlan."Item No." := CurrXMLNode1.AsXmlElement().InnerText;
                3:
                    rEPlan."Vendor Item No." := CurrXMLNode1.AsXmlElement().InnerText;
                4:
                    rEPlan."Description 2" := CurrXMLNode1.AsXmlElement().InnerText;
                5:
                    rEPlan."Vendor Short" := CurrXMLNode1.AsXmlElement().InnerText;
                6:
                    rEPlan.Vendor := CurrXMLNode1.AsXmlElement().InnerText;
                7:
                    rEPlan."EPlan Description" := CurrXMLNode1.AsXmlElement().InnerText;
                8:
                    rEPlan."EPlan Description ENU" := CurrXMLNode1.AsXmlElement().InnerText;
                9:
                    rEPlan."Eplan Description 2" := CurrXMLNode1.AsXmlElement().InnerText;
                10:
                    rEPlan."Eplan Description 2 ENU" := CurrXMLNode1.AsXmlElement().InnerText;
                11:
                    rEPlan."Spare Part" := CurrXMLNode1.AsXmlElement().InnerText;
                12:
                    rEPlan."Unit of Measure" := CurrXMLNode1.AsXmlElement().InnerText;
                13:
                    begin
                        if CurrXMLNode1.AsXmlElement().InnerText = '0' then
                            rEPlan.Blocked := false
                        else
                            rEPlan.Blocked := true;


                    end;
            end; //CASE
            rEPlan.Modify;
        end;
        //end;  //CASE
        Commit;
    end;

    local procedure ReadBOMChildNode(CurrXMLNode: xmlnode)
    var
        TempXMLNodeList: XMLNodelist;
        //DotNet XmlNodeList;
        TempXMLAttribList: XMLAttributeCollection;
        //DotNet XmlAttributeCollection;
        j: Integer;
        k: Integer;
        CurrXMLNode1: XmlNode;
        CurrElementName: Text;
        CurrBOMAttrib: XmlAttribute;
        CurrAttribName: XMLText;
        e: XMLElement;
        XMLAttrib: XmlAttribute;
        XMLNode1: XMLNode;
    begin
        CurrXMLNode1 := CurrXMLNode;
        //case Format(CurrXMLNode1.NodeType) of
        e := CurrXMLNode1.AsXmlElement();
        If CurrXMLNode1.IsXmlElement then

                //'Element':
                begin
            CurrBOMElementName := e.Name; //CurrXMLNode1.Name;
            if CurrBOMElementName = 'Part' then begin
                NextEplanNo += 1;
                rEPlanBOM.Init;
                rEPlanBOM."Entry No." := NextEplanNo;
                rEPlanBOM.Direction := rEPlan.Direction::Import;
                rEPlanBOM.Treated := false;
                rEPlanBOM.ExternalMainName := CurrMainName;
                rEPlanBOM.ExternalGroupName := CurrGroupName;
                rEPlanBOM."Group Amount" := CurrGroupAmount;
                rEPlanBOM."Starting Date" := WorkDate;
                rEPlanBOM."Ship-to Job Address" := true;
                rEPlanBOM.Insert(true);
                GlobalEntryNo := rEPlanBOM."Entry No.";
            end;

            // for k := 0 to TempXMLAttribList.Count - 1 do
            //     ReadBOMChildNode(TempXMLAttribList.Item(k));
            // TempXMLNodeList := CurrXMLNode1.ChildNodes;
            // for j := 0 to TempXMLNodeList.Count - 1 do
            //     ReadBOMChildNode(TempXMLNodeList.Item(j));
            // TempXMLAttribList := e.Attributes();  //CurrXMLNode1.Attributes;
            // for k := 0 to TempXMLAttribList.Count - 1 do begin
            //     //ReadTempXMLAttribList.Get(k,a)
            //     TempXMLAttribList.Get(k, a);
            //     CurrXMLNode := a.AsXmlNode();
            //     ReadBOMChildNode(CurrXMLNode);
            // end;
            // TempXMLNodeList := e.GetChildNodes(); //CurrXMLNode1.ChildNodes;
            // for j := 0 to TempXMLNodeList.Count - 1 do BEGIN

            //     //ReadChildNode(TempXMLNodeList.Item(j));
            //     TempXMLNodeList.GET(j, n);
            //     ReadBOMChildNode(n);
            // end;
            TempXMLAttribList := e.Attributes;
            foreach XMLAttrib in TempXMLAttribList do begin
                XMLNode1 := XMLAttrib.AsXmlNode();
                ReadBOMChildNode(XMLNode1);
            end;
            TempXMLNodeList := e.GetChildNodes;
            foreach XMLNode1 in TempXMLNodeList do begin
                ReadBOMChildNode(XMLNode1);
            end;
        end;
        If CurrXMLNode1.IsXmlAttribute then begin
            CurrBOMAttrib := CurrXMLNode1.AsXmlAttribute();
            CurrAttribName := CurrXMLNode1.AsXmlText(); //Name;
            case FORMAT(CurrAttribName) of
                'PartNumber':
                    begin
                        rEPlanBOM.PartNumber := CurrXMLNode1.AsXmlElement().InnerText; //Value;
                        rEPlanBOM.Modify;
                    end;
                'ErpNumber':
                    begin
                        rEPlanBOM.ErpNumber := CurrXMLNode1.AsXmlElement().InnerText; //Value;
                        rEPlanBOM.Modify;
                    end;
                'Amount':
                    begin
                        Evaluate(rEPlanBOM.Amount, CurrXMLNode1.AsXmlElement().InnerText); //Value);
                        rEPlanBOM.Modify;
                    end;
                'Length':
                    begin
                        Evaluate(rEPlanBOM.Length, CurrXMLNode1.AsXmlElement().InnerText);
                        rEPlanBOM.Modify;
                    end;
                'DeviceName':
                    begin
                        rEPlanBOM.DeviceName := CurrXMLNode1.AsXmlElement().InnerText;
                        rEPlanBOM.Modify;
                    end;
                'EplanPropertyDescriptor':
                    begin
                        rEPlanBOM.EplanPropDescr := CurrXMLNode1.AsXmlElement().InnerText;
                        rEPlanBOM.Modify;
                    end;
                'UserPropertyName':
                    begin
                        rEPlanBOM.UserPropName := CurrXMLNode1.AsXmlElement().InnerText;
                        rEPlanBOM.Modify;
                    end;
                'PropertyType':
                    begin
                        rEPlanBOM.PropertyType := CurrXMLNode1.AsXmlElement().InnerText;
                        rEPlanBOM.Modify;
                    end;
                'EplanPropertyValue':
                    begin
                        if rEPlanBOM.EplanPropDescr = '22026' then begin
                            rEPlanBOM."Function Group" := CurrXMLNode1.AsXmlElement().InnerText;
                            rEPlanBOM."Work Package Code" := StrSubstNo('%1-%2', rEPlanBOM.ExternalGroupName, rEPlanBOM."Function Group");
                        end else
                            Evaluate(rEPlanBOM.Discontinued, CurrXMLNode1.AsXmlElement().InnerText);
                        rEPlanBOM.Modify;
                    end;
                'value':
                    begin
                        if CurrBOMElementName = 'ExternalMainName' then
                            CurrMainName := CurrXMLNode1.AsXmlElement().InnerText;
                        if CurrBOMElementName = 'ExternalGroupName' then
                            CurrGroupName := CurrXMLNode1.AsXmlElement().InnerText;
                    end;
                'amount':
                    begin
                        Evaluate(CurrGroupAmount, CurrXMLNode1.AsXmlElement().InnerText);
                        rEPlanBOM.SetRange(ExternalMainName, CurrMainName);
                        rEPlanBOM.SetRange(ExternalGroupName, CurrGroupName);
                        if rEPlanBOM.FindSet(true) then
                            rEPlanBOM.ModifyAll("Group Amount", CurrGroupAmount);
                        rEPlanBOM.Reset;
                    end;
            end; //CASE
        end;
        If CurrXMLNode1.IsXmlText then begin
            case CurrBOMAttrib of

            end; //CASE

        end;

        Commit;
    end;

    procedure CheckItems()
    var
        rItem: Record Item;
        bCreateItem: Boolean;
        bUpdateItem: Boolean;
        RecRef: RecordRef;
        CurrValue: Text[250];
        rUnitOfMeasure: Record "Unit of Measure";
        rVendor: Record Vendor;
        rManufacturer: Record Manufacturer;
    begin
        rEPlan.Reset;
        DeleteLog(0);
        //rEPlan.SETRANGE(Treated,FALSE);
        rEPlan.SetRange(Direction, rEPlan.Direction::Import);
        if GuiAllowed then
            f.Open('Import Prüfung ############################1#');
        if rEPlan.FindSet(true) then
            repeat
                CheckItemsForLine(rEPlan);
                if GuiAllowed then
                    f.Update(1, rItem."No.");
                rEPlan.Modify;
            until rEPlan.Next = 0;
        if GuiAllowed then
            f.Close;
    end;

    procedure CheckItemsForLine(var pEplan: Record "HISEPlan Item Im-/Export")
    var
        rItem: Record Item;
        bCreateItem: Boolean;
        bUpdateItem: Boolean;
        RecRef: RecordRef;
        CurrValue: Text[250];
        rUnitOfMeasure: Record "Unit of Measure";
        rVendor: Record Vendor;
        rManufacturer: Record Manufacturer;
    begin
        DeleteItemLineLog(pEplan);
        GlobalEntryNo := pEplan."Entry No.";
        if pEplan.Treated = false then begin
            bCreateItem := false;
            bUpdateItem := false;
            if pEplan."Item No." = '' then begin
                rItem.SetRange("HISEPlan No.", pEplan."EPlan No.");
                if not rItem.FindFirst then
                    bCreateItem := true
                else
                    bUpdateItem := true;
            end else begin
                if not rItem.Get(pEplan."Item No.") then begin
                    InsertLog(9, rItem."No.", CurrFileName, 0, pEplan."EPlan No.",
                      CopyStr(StrSubstNo('Artikel %1 (%2) konnte nicht gefunden werden!', rItem."No.", pEplan."EPlan No."), 1, 250), false);
                    bUpdateItem := false;
                    bCreateItem := false;
                end else
                    bUpdateItem := true;
            end;

            if bCreateItem then begin
                ConfTemplHeader.Get('A_EPLAN');
                CurrValue := MapImportValue(pEplan."Unit of Measure", pEplan.FieldNo("Unit of Measure"));
                if not rUnitOfMeasure.Get(CopyStr(UpperCase(CurrValue), 1, 10)) then
                    InsertLog(9, rItem."No.", CurrFileName, 0, pEplan."EPlan No.",
                      CopyStr(StrSubstNo('Artikelanlage: Einheit %1 konnte nicht gefunden werden!', CurrValue), 1, 250), false);
                CurrValue := MapImportValue(pEplan."Vendor Short", pEplan.FieldNo("Vendor Short"));
                CurrValue := CopyStr(CurrValue, 1, 10);
                if bLastMapWasFound then begin
                    if not rVendor.Get(CurrValue) then
                        InsertLog(9, rItem."No.", CurrFileName, 0, pEplan."EPlan No.",
                          CopyStr(StrSubstNo('Artikelanlage: Kreditor %1 konnte nicht gefunden werden!', CurrValue), 1, 250), false)
                    else
                        if pEplan."Vendor Short" <> '' then begin
                            CurrValue := CopyStr(pEplan."Vendor Short", 1, 10);
                            if not rManufacturer.Get(CurrValue) then begin
                                rManufacturer.Init;
                                rManufacturer.Code := CurrValue;
                                rManufacturer.Name := pEplan.Vendor;
                                rManufacturer.Insert;
                                InsertLog(1, rItem."No.", CurrFileName, 0, pEplan."EPlan No.",
                                  CopyStr(StrSubstNo('Artikelanlage: Hersteller %1 wurde neu angelegt.', CurrValue), 1, 250), false);
                            end;
                        end;
                end else
                    if not rVendor.Get(CurrValue) then
                        InsertLog(9, rItem."No.", CurrFileName, 0, pEplan."EPlan No.",
                          CopyStr(StrSubstNo('Artikelanlage: Kreditor %1 konnte nicht gefunden werden!', CurrValue), 1, 250), false)
            end;
            if bUpdateItem then begin
                // update Item
                // Check Item no.
                if pEplan."Item No." <> '' then
                    if rItem."No." <> pEplan."Item No." then
                        InsertLog(9, rItem."No.", CurrFileName, 0, pEplan."EPlan No.",
                          CopyStr(StrSubstNo('Artikel Update: ERP Artikelnr. %1 stimmt nicht überein!', pEplan."Item No."), 1, 250), false);
                // Check Description 2
                if ((rItem."Description 2" <> '') and (rItem."Description 2" <> CopyStr(pEplan."Description 2", 1, 50))) then
                    InsertLog(1, rItem."No.", CurrFileName, 0, pEplan."EPlan No.",
                      CopyStr(StrSubstNo('Artikel Update: Beschreibung 2 wird geändert', CurrValue), 1, 250), false);

                // Check Base UOM
                CurrValue := MapImportValue(pEplan."Unit of Measure", pEplan.FieldNo("Unit of Measure"));
                if rItem."Base Unit of Measure" = '' then
                    if not rUnitOfMeasure.Get(CopyStr(UpperCase(CurrValue), 1, 10)) then
                        InsertLog(9, rItem."No.", CurrFileName, 0, pEplan."EPlan No.",
                          CopyStr(StrSubstNo('Artikel Update: Einheit %1 konnte nicht gefunden werden!', CurrValue), 1, 250), false)
                    else
                        if CurrValue <> '' then
                            if (rItem."Base Unit of Measure" <> '') and (CurrValue <> rItem."Base Unit of Measure") then
                                InsertLog(1, rItem."No.", CurrFileName, 0, pEplan."EPlan No.",
                                  CopyStr(StrSubstNo('Artikel Update: Einheit %1 wird geändert auf %2', rItem."Base Unit of Measure", CurrValue), 1, 250), false);

                // Check Vendor
                CurrValue := MapImportValue(pEplan."Vendor Short", pEplan.FieldNo("Vendor Short"));
                if rItem."Vendor No." = '' then
                    if bLastMapWasFound then
                        if not rVendor.Get(CurrValue) then
                            InsertLog(9, rItem."No.", CurrFileName, 0, pEplan."EPlan No.",
                              CopyStr(StrSubstNo('Artikelanlage: Kreditor %1 konnte nicht gefunden werden!', CurrValue), 1, 250), false);
                //ELSE
                //  IF ((rItem."Vendor No." <> '') AND (rItem."Vendor No." <> CurrValue)) THEN
                //    InsertLog(1,rItem."No.",CurrFileName,0,pEplan."EPlan No.",
                //              COPYSTR(STRSUBSTNO('Artikel Update: Kreditor %1 wird geändert auf %2',rItem."Vendor No.",CurrValue),1,250));
                //CurrValue := pEplan."Vendor Item No.";
                //IF rItem."Vendor Item No." = '' THEN
                //  IF ((rItem."Vendor Item No." <> '') AND (rItem."Vendor Item No." <> pEplan."Vendor Item No.")) THEN
                //    InsertLog(1,rItem."No.",CurrFileName,0,pEplan."EPlan No.",
                //      COPYSTR(STRSUBSTNO('Artikel Update: Kreditor Artikelnr. %1 wird geändert auf %2',rItem."Vendor Item No.",CurrValue),1,250));
                //END ELSE
                //  IF NOT rVendor.GET(CurrValue) THEN
                //    InsertLog(9,rItem."No.",CurrFileName,0,pEplan."EPlan No.",
                //      COPYSTR(STRSUBSTNO('Artikelanlage: Kreditor %1 konnte nicht gefunden werden!',CurrValue),1,250));
                if pEplan."Vendor Short" <> '' then begin
                    CurrValue := CopyStr(pEplan."Vendor Short", 1, 10);
                    if not rManufacturer.Get(CurrValue) then begin
                        rManufacturer.Init;
                        rManufacturer.Code := CurrValue;
                        rManufacturer.Name := CopyStr(MapImportValue(pEplan.Vendor, pEplan.FieldNo(Vendor)), 1, 50);
                        rManufacturer.Insert;
                        InsertLog(1, rItem."No.", CurrFileName, 0, pEplan."EPlan No.",
                          CopyStr(StrSubstNo('Artikelanlage: Hersteller %1 wurde neu angelegt.', CurrValue), 1, 250), false);
                    end;
                end;

                pEplan."Item No." := rItem."No.";
            end;
        end;
    end;

    procedure CheckBOM(CheckTreated: Boolean)
    var
        rItem: Record Item;
        bCreateItem: Boolean;
        bUpdateItem: Boolean;
        RecRef: RecordRef;
        CurrValue: Text[250];
        rUnitOfMeasure: Record "Unit of Measure";
        rVendor: Record Vendor;
        rManufacturer: Record Manufacturer;
        rJob: Record Job;
        rPSPline: Record "KVSPSAJobPSPLine";
        rBudgetLine: Record "KVSPSA Job Budget Line";
        QtyAvail: Decimal;
    begin
        rEPlanBOM.Reset;
        DeleteLog(1);
        //rEPlanBOM.SETRANGE(Treated,FALSE);
        rEPlanBOM.SetRange(Direction, rEPlan.Direction::Import);
        if GuiAllowed then
            f.Open('Import Prüfung ############################1#');
        if rEPlanBOM.FindSet(true) then
            repeat
                GlobalEntryNo := rEPlanBOM."Entry No.";
                if (rEPlanBOM.Treated = false) or (CheckTreated) then begin
                    /*
                    IF NOT rJob.GET(rEPlanBOM.ExternalMainName) THEN BEGIN
                      InsertLog(9,rEPlanBOM.ErpNumber,CurrFileName,0,rEPlanBOM.ExternalMainName,
                          COPYSTR(STRSUBSTNO('Projekt %1 konnte nicht gefunden werden!',rEPlanBOM.ExternalMainName),1,250));
                    END ELSE BEGIN
                      rEPlanBOM."Work Package Mapped" := MapBOMImportValue(rEPlanBOM."Work Package Code",rEPlanBOM.FIELDNO("Work Package Code"));
                      rPSPline.SETRANGE("Job No.",rEPlanBOM.ExternalMainName);
                      rPSPline.SETRANGE(Type,rPSPline.Type::"Work Package");
                      //rPSPline.SETRANGE("No.",STRSUBSTNO('MECH %1',rEPlanBOM.ExternalGroupName));  //MECH FT
                      rPSPline.SETRANGE("No.",MapBOMImportValue(rEPlanBOM."Work Package Code",rEPlanBOM.FIELDNO("Work Package Code")));
                      IF NOT rPSPline.FINDLAST THEN
                        InsertLog(9,rEPlanBOM.ErpNumber,CurrFileName,0,rEPlanBOM.ExternalMainName,
                            COPYSTR(STRSUBSTNO('Arbeitspaket %1 zu Projekt %2 konnte nicht gefunden werden!',MapBOMImportValue(rEPlanBOM."Work Package Code",rEPlanBOM.FIELDNO("Work Package Code")),rEPlanBOM.ExternalMainName),1,250))
                      ELSE BEGIN
                        rEPlanBOM."PSP RecordID" := rPSPline.RECORDID;
                        IF rEPlanBOM.ErpNumber = '' THEN
                          InsertLog(9,rEPlanBOM.ErpNumber,CurrFileName,0,rEPlanBOM.ExternalMainName,
                            COPYSTR(STRSUBSTNO('Artikel %1 (%2) konnte nicht gefunden werden!',rEPlanBOM.ErpNumber,rEPlanBOM.PartNumber),1,250))
                        ELSE
                          IF NOT rItem.GET(rEPlanBOM.ErpNumber) THEN BEGIN
                            InsertLog(9,rEPlanBOM.ErpNumber,CurrFileName,0,rEPlanBOM.ExternalMainName,
                              COPYSTR(STRSUBSTNO('Artikel %1 (%2) konnte nicht gefunden werden!',rEPlanBOM.ErpNumber,rEPlanBOM.PartNumber),1,250));
                          END ELSE BEGIN
                            rEPlanBOM."Item Description" := rItem.Description;
                          END;
                        QtyAvail := 0;
                        rBudgetLine.SETRANGE("Job No.",rPSPline."Job No.");
                        rBudgetLine.SETRANGE("Job Budget Name",rPSPline."Job Budget Name");
                        rBudgetLine.SETRANGE("Version No.",rPSPline."Version No.");
                        rBudgetLine.SETRANGE("PSP Line No.",rPSPline."Line No.");
                        rBudgetLine.SETRANGE(Type,rBudgetLine.Type::Item);
                        rBudgetLine.SETRANGE("No.",rEPlanBOM.ErpNumber);
                        rBudgetLine.SETRANGE("Variant Code",rEPlanBOM."Variant Code");
                        IF rBudgetLine.FINDSET THEN REPEAT
                          rBudgetLine.CALCFIELDS(Quantity);
                          QtyAvail += rBudgetLine.Quantity;
                        UNTIL rBudgetLine.NEXT = 0;
                        rEPlanBOM."Qty. Available" := QtyAvail;
                        rEPlanBOM."Take Over Qty." := rEPlanBOM.Amount - QtyAvail;
                        rEPlanBOM.MODIFY;
                      END;
                    END;
                    */
                    CheckBOMforLine(rEPlanBOM);
                    rEPlanBOM.Modify;
                    if GuiAllowed then
                        f.Update(1, rEPlanBOM.ErpNumber);
                end;
            until rEPlanBOM.Next = 0;
        if GuiAllowed then
            f.Close;

    end;

    procedure CheckBOMforLine(var pEplanBOM: Record "HISEPlan BOM Import"): Decimal
    var
        rItem: Record Item;
        bCreateItem: Boolean;
        bUpdateItem: Boolean;
        RecRef: RecordRef;
        CurrValue: Text[250];
        rUnitOfMeasure: Record "Unit of Measure";
        rVendor: Record Vendor;
        rManufacturer: Record Manufacturer;
        rJob: Record Job;
        rPSPline: Record "KVSPSAJobPSPLine";
        rBudgetLine: Record "KVSPSA Job Budget Line";
        QtyAvail: Decimal;
    begin
        DeleteBOMLineLog(pEplanBOM);
        pEplanBOM.SetRange(Direction, rEPlan.Direction::Import);
        GlobalEntryNo := pEplanBOM."Entry No.";
        if (pEplanBOM.Treated = false) then begin
            if not rJob.Get(pEplanBOM.ExternalMainName) then begin
                InsertLog(9, '!' + pEplanBOM.ExternalMainName, CurrFileName, 0, pEplanBOM.ExternalMainName,
                    CopyStr(StrSubstNo('Projekt %1 konnte nicht gefunden werden!', pEplanBOM.ExternalMainName), 1, 250), true);
            end else begin
                pEplanBOM."Work Package Mapped" := MapBOMImportValue(pEplanBOM."Work Package Code", pEplanBOM.FieldNo("Work Package Code"));
                rPSPline.SetRange("Job No.", pEplanBOM.ExternalMainName);
                rPSPline.SetRange(Type, rPSPline.Type::"Work Package");
                rPSPline.SetRange("No.", MapBOMImportValue(pEplanBOM."Work Package Code", pEplanBOM.FieldNo("Work Package Code")));
                if not rPSPline.FindLast then
                    InsertLog(9, pEplanBOM.ExternalMainName, CurrFileName, 0, pEplanBOM.ExternalMainName,
                      CopyStr(StrSubstNo('Arbeitspaket %1 zu Projekt %2 konnte nicht gefunden werden!', MapBOMImportValue(pEplanBOM."Work Package Code", pEplanBOM.FieldNo("Work Package Code")), pEplanBOM.ExternalMainName), 1, 250), true)
                else begin
                    pEplanBOM."PSP RecordID" := rPSPline.RecordId;
                    if pEplanBOM.ErpNumber = '' then
                        InsertLog(9, pEplanBOM.ExternalMainName, CurrFileName, 0, pEplanBOM.ExternalMainName,
                          CopyStr(StrSubstNo('Artikel %1 (%2) konnte nicht gefunden werden!', pEplanBOM.ErpNumber, pEplanBOM.PartNumber), 1, 250), true)
                    else
                        if not rItem.Get(pEplanBOM.ErpNumber) then begin
                            InsertLog(9, pEplanBOM.ExternalMainName, CurrFileName, 0, pEplanBOM.ExternalMainName,
                              CopyStr(StrSubstNo('Artikel %1 (%2) konnte nicht gefunden werden!', pEplanBOM.ErpNumber, pEplanBOM.PartNumber), 1, 250), true);
                        end else begin
                            pEplanBOM."Item Description" := rItem.Description;
                        end;
                    QtyAvail := 0;
                    rBudgetLine.SetRange("Job No.", rPSPline."Job No.");
                    rBudgetLine.SetRange("Job Budget Name", rPSPline."Job Budget Name");
                    rBudgetLine.SetRange("Version No.", rPSPline."Version No.");
                    rBudgetLine.SetRange("PSP Line No.", rPSPline."Line No.");
                    rBudgetLine.SetRange(Type, rBudgetLine.Type::Item);
                    rBudgetLine.SetRange("No.", pEplanBOM.ErpNumber);
                    rBudgetLine.SetRange("Variant Code", pEplanBOM."Variant Code");
                    if rBudgetLine.FindSet then
                        repeat
                            rBudgetLine.CalcFields(Quantity);
                            QtyAvail += rBudgetLine.Quantity;
                        until rBudgetLine.Next = 0;
                    pEplanBOM."Qty. Available" := QtyAvail;
                    pEplanBOM."Total Group Quantity" := pEplanBOM.Amount * pEplanBOM."Group Amount";
                    //pEplanBOM."Take Over Qty." := pEplanBOM.Amount - QtyAvail;
                    pEplanBOM."Take Over Qty." := pEplanBOM."Total Group Quantity" - QtyAvail;
                    if pEplanBOM."Take Over Qty." < 0 then
                        pEplanBOM."Take Over Qty." := 0;
                    CheckBOMShipTo(pEplanBOM);
                end;
            end;
        end;
    end;

    local procedure CheckBOMShipTo(var pEPlanBOM: Record "HISEPlan BOM Import")
    var
        RecRef: RecordRef;
        rPSPLine: Record "KVSPSAJobPSPLine";
        rBudgetLine: Record "KVSPSA Job Budget Line";
    begin
        if RecRef.Get(pEPlanBOM."PSP RecordID") then
            rPSPLine.SetPosition(RecRef.GetPosition)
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
        if not rBudgetLine.FindLast then
            pEPlanBOM."Matching Budget Line found" := false
        else
            pEPlanBOM."Matching Budget Line found" := true;
    end;

    procedure CreateItems()
    var
        rItem: Record Item;
        bCreateItem: Boolean;
        bUpdateItem: Boolean;
        RecRef: RecordRef;
        CurrValue: Text[250];
        rUnitOfMeasure: Record "Unit of Measure";
        rVendor: Record Vendor;
    begin
        DeleteLog(0);
        rEPlan.Reset;
        rEPlan.SetRange(Treated, false);
        rEPlan.SetRange(Direction, rEPlan.Direction::Import);
        if GuiAllowed then
            f.Open('Import Verarbeitung ############################1#');
        if rEPlan.FindSet(true) then
            repeat
                GlobalTreat := true;
                GlobalEntryNo := rEPlan."Entry No.";
                rEPlan.CalcFields("No. of Errors");
                if (rEPlan.Treated = false) then begin // AND (rEPlan."No. of Errors" = 0)
                    bCreateItem := false;
                    bUpdateItem := false;
                    if rEPlan."Item No." = '' then begin
                        rItem.SetRange("HISEPlan No.", rEPlan."EPlan No.");
                        if not rItem.FindFirst then
                            bCreateItem := true
                        else
                            bUpdateItem := true;
                    end else begin
                        if not rItem.Get(rEPlan."Item No.") then begin
                            InsertLog(9, rItem."No.", CurrFileName, 0, rEPlan."EPlan No.",
                              CopyStr(StrSubstNo('Artikel %1 (%2) konnte nicht gefunden werden!', rItem."No.", rEPlan."EPlan No."), 1, 250), false);
                            bUpdateItem := false;
                            bCreateItem := false;
                        end else
                            bUpdateItem := true;
                    end;

                    if bCreateItem then begin
                        ConfTemplHeader.Get('A_EPLAN');
                        rItem.Init;
                        rItem."No." := '';
                        rItem.Insert(true);
                        rItem."HISEPlan No." := CopyStr(rEPlan."EPlan No.", 1, MaxStrLen(rItem."HISEPlan No."));
                        rItem.Description := CopyStr(rEPlan."EPlan Description", 1, 50);
                        rItem."Description 2" := CopyStr(rEPlan."Eplan Description 2", 1, 50);
                        rItem."Manufacturer Code" := CopyStr(rEPlan."Vendor Short", 1, MaxStrLen(rItem."Manufacturer Code"));
                        rItem."HISEPlan Manufacturer Item No." := CopyStr(rEPlan."Vendor Item No.", 1, 30);
                        // UOM
                        CurrValue := UpperCase(MapImportValue(rEPlan."Unit of Measure", rEPlan.FieldNo("Unit of Measure")));
                        if not rUnitOfMeasure.Get(CopyStr(CurrValue, 1, 10)) then begin
                            if not rEPlan."Ignore Error" then
                                InsertLog(9, rItem."No.", CurrFileName, 0, rEPlan."EPlan No.",
                                  CopyStr(StrSubstNo('Artikelanlage: Einheit %1 konnte nicht gefunden werden!', CurrValue), 1, 250), false)
                        end else
                            rItem.Validate("Base Unit of Measure", CurrValue);
                        // Vendor
                        CurrValue := MapImportValue(rEPlan."Vendor Short", rEPlan.FieldNo("Vendor Short"));
                        if bLastMapWasFound then
                            if not rVendor.Get(CurrValue) then begin
                                if not rEPlan."Ignore Error" then
                                    InsertLog(9, rItem."No.", CurrFileName, 0, rEPlan."EPlan No.",
                                      CopyStr(StrSubstNo('Artikelanlage: Kreditor %1 konnte nicht gefunden werden!', CurrValue), 1, 250), false)
                            end else
                                rItem.Validate("Vendor No.", CurrValue);

                        rItem.Validate("Vendor Item No.", CopyStr(rEPlan."Vendor Item No.", 1, 20));
                        rItem.Blocked := rEPlan.Blocked;
                        rItem.Modify(true);
                        ImportItemTranslation(rItem."No.", rEPlan."EPlan Description ENU", rEPlan."Eplan Description 2 ENU");
                        RecRef.Get(rItem.RecordId);
                        ConfTemplMgt.UpdateRecord(ConfTemplHeader, RecRef);
                        RecRef.Modify;
                        rEPlan."Item No." := rItem."No.";
                        rEPlan.Treated := GlobalTreat;
                        rEPlan.Modify;
                        if GlobalTreat then
                            InsertLog(5, rItem."No.", CopyStr(CurrFileName, 1, 250), 0, rEPlan."EPlan No.", 'Artikel in ERP eingefügt', false)
                        else
                            InsertLog(5, rItem."No.", CopyStr(CurrFileName, 1, 250), 0, rEPlan."EPlan No.", 'Artikel mit Fehlern in ERP eingefügt', false);
                    end;
                    if bUpdateItem then begin
                        // update Item
                        if rItem.Description = '' then
                            rItem.Description := CopyStr(rEPlan."EPlan Description", 1, 50);
                        rItem."Description 2" := CopyStr(rEPlan."Eplan Description 2", 1, 50);
                        rItem."Manufacturer Code" := rEPlan."Vendor Short";
                        rItem."HISEPlan Manufacturer Item No." := CopyStr(rEPlan."Vendor Item No.", 1, 30);
                        if rItem."HISEPlan No." = '' then
                            rItem."HISEPlan No." := CopyStr(rEPlan."EPlan No.", 1, MaxStrLen(rItem."HISEPlan No."));

                        // UOM
                        CurrValue := UpperCase(MapImportValue(rEPlan."Unit of Measure", rEPlan.FieldNo("Unit of Measure")));
                        if rItem."Base Unit of Measure" = '' then
                            if not rUnitOfMeasure.Get(CopyStr(CurrValue, 1, 10)) then begin
                                if not rEPlan."Ignore Error" then
                                    InsertLog(9, rItem."No.", CurrFileName, 0, rEPlan."EPlan No.",
                                      CopyStr(StrSubstNo('Artikel Update: Einheit %1 konnte nicht gefunden werden!', CurrValue), 1, 250), false)
                            end else
                                rItem.Validate("Base Unit of Measure", CopyStr(CurrValue, 1, 10));
                        // Vendor
                        CurrValue := MapImportValue(rEPlan."Vendor Short", rEPlan.FieldNo("Vendor Short"));
                        if rItem."Vendor No." = '' then
                            if bLastMapWasFound then begin
                                if not rVendor.Get(CurrValue) then begin
                                    if not rEPlan."Ignore Error" then
                                        InsertLog(9, rItem."No.", CurrFileName, 0, rEPlan."EPlan No.",
                                          CopyStr(StrSubstNo('Artikel Update: Kreditor %1 konnte nicht gefunden werden!', CurrValue), 1, 250), false)
                                end else
                                    rItem.Validate("Vendor No.", CopyStr(CurrValue, 1, 20));
                            end;

                        if (rItem."Vendor Item No." = '') and (rItem."Vendor No." <> '') and (rItem."Vendor No." = CurrValue) then
                            if rEPlan."Vendor Item No." <> '' then
                                rItem.Validate("Vendor Item No.", CopyStr(rEPlan."Vendor Item No.", 1, 20));

                        if GlobalTreat then
                            rItem.Modify(true);
                        ImportItemTranslation(rItem."No.", rEPlan."EPlan Description ENU", rEPlan."Eplan Description 2 ENU");
                        rEPlan."Item No." := rItem."No.";
                        rEPlan.Treated := GlobalTreat;
                        rEPlan.Modify;
                        if GlobalTreat then
                            InsertLog(7, rItem."No.", CopyStr(CurrFileName, 1, 250), 0, rEPlan."EPlan No.", 'Artikel in ERP aktualisiert', false)
                        else
                            InsertLog(7, rItem."No.", CopyStr(CurrFileName, 1, 250), 0, rEPlan."EPlan No.", 'Artikel in ERP nicht vollständig aktualisiert', false);

                    end;
                end;
                if GuiAllowed then
                    f.Update(1, rItem."No.");

            until rEPlan.Next = 0;
        if GuiAllowed then
            f.Close;
    end;

    procedure CreateBOM()
    var
        RecRef: RecordRef;
        rPSPLine: Record KVSPSAJobPSPLine;
        rBudgetLine: Record "KVSPSA Job Budget Line";
        bCreateItem: Boolean;
        bUpdateItem: Boolean;
        qty: Decimal;
        NextLineNo: Integer;
        JobBudgetEntryLoc: Record "KVSPSA Job Budget Entry";
        NextNoLoc: Integer;
    begin
        DeleteLog(1);
        rEPlanBOM.Reset;
        rEPlanBOM.SetRange(Treated, false);
        rEPlanBOM.SetRange(Direction, rEPlan.Direction::Import);
        if GuiAllowed then
            f.Open('Import Verarbeitung ############################1#');
        if rEPlanBOM.FindSet(true) then
            repeat
                GlobalTreat := true;
                GlobalEntryNo := rEPlanBOM."Entry No.";
                rEPlan.CalcFields("No. of Errors");

                if (rEPlanBOM.Treated = false) and (rEPlanBOM."No. of Errors" = 0) then begin
                    if RecRef.Get(rEPlanBOM."PSP RecordID") then begin
                        rPSPLine.SetPosition(RecRef.GetPosition);
                        bCreateItem := false;
                        bUpdateItem := false;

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
                        if not rBudgetLine.FindLast then
                            bCreateItem := true
                        else
                            bUpdateItem := true;
                        /*
                        IF bUpdateItem THEN BEGIN
                          IF (rBudgetLine."Ship-to Customer No." <> rEPlanBOM."Ship-to Customer No.") OR
                             (rBudgetLine."Ship-to Customer Address" <> rEPlanBOM."Ship-to Customer Address") OR
                             (rBudgetLine."Ship-to Vendor No." <> rEPlanBOM."Ship-to Vendor No.") OR
                             (rBudgetLine."Ship-to Vendor Address" <> rEPlanBOM."Ship-to Vendor Address") OR
                             (rBudgetLine."Ship-to Job Address" <> rEPlanBOM."Ship-to Job Address") OR
                             (rBudgetLine."Variant Code" <> rEPlanBOM."Variant Code") THEN BEGIN
                            bUpdateItem := FALSE;
                            bCreateItem := TRUE;
                          END;
                        END;
                        */
                        if bUpdateItem then begin
                            JobBudgetEntryLoc.Reset;
                            Clear(JobBudgetEntryLoc);

                            JobBudgetEntryLoc.SetRange("Job No.", rBudgetLine."Job No.");
                            JobBudgetEntryLoc.SetRange("Job Budget Name", rBudgetLine."Job Budget Name");
                            JobBudgetEntryLoc.SetRange("Version No.", rBudgetLine."Version No.");
                            JobBudgetEntryLoc.SetRange("PSP Line No.", rBudgetLine."PSP Line No.");
                            JobBudgetEntryLoc.SetRange(Type, rBudgetLine.Type::Item);
                            JobBudgetEntryLoc.SetRange("No.", rEPlanBOM.ErpNumber);
                            JobBudgetEntryLoc.SetRange("Variant Code", rEPlanBOM."Variant Code");
                            qty := 0;
                            if JobBudgetEntryLoc.FindSet then begin
                                repeat
                                    qty += JobBudgetEntryLoc."Quantity (Base)";
                                until JobBudgetEntryLoc.Next = 0;
                            end else
                                qty := 0;

                            //IF (rEPlanBOM.Amount <> qty) AND (rEPlanBOM."Take Over Qty." > 0) THEN BEGIN
                            if (rEPlanBOM."Take Over Qty." <> qty) and (rEPlanBOM."Take Over Qty." > 0) then begin
                                JobBudgetEntryLoc.Reset;
                                Clear(JobBudgetEntryLoc);
                                if JobBudgetEntryLoc.Find('+') then
                                    NextNoLoc := JobBudgetEntryLoc."Entry No." + 1
                                else
                                    NextNoLoc := 1;

                                JobBudgetEntryLoc.Init;
                                JobBudgetEntryLoc."Entry No." := NextNoLoc;
                                JobBudgetEntryLoc."Job No." := rBudgetLine."Job No.";
                                JobBudgetEntryLoc."Job Budget Name" := rBudgetLine."Job Budget Name";
                                JobBudgetEntryLoc."Version No." := rBudgetLine."Version No.";
                                JobBudgetEntryLoc."PSP Line No." := rBudgetLine."PSP Line No.";
                                JobBudgetEntryLoc."Line No." := rBudgetLine."Line No.";
                                // ToDo : Job Status
                                //JobBudgetEntryLoc."PSP Status" := rBudgetLine."PSP Line Status";
                                JobBudgetEntryLoc.Type := JobBudgetEntryLoc.Type::Item;
                                JobBudgetEntryLoc."No." := rEPlanBOM.ErpNumber;
                                JobBudgetEntryLoc."Variant Code" := rEPlanBOM."Variant Code";
                                JobBudgetEntryLoc.Date := WorkDate;
                                //JobBudgetEntryLoc.VALIDATE(Quantity,(rEPlanBOM."Take Over Qty." * rEPlanBOM."Group Amount"));
                                JobBudgetEntryLoc.Validate(Quantity, rEPlanBOM."Take Over Qty.");
                                JobBudgetEntryLoc.Insert(true);

                                rBudgetLine.Validate("Progress %");
                                rBudgetLine.Modify;
                            end;
                        end;

                        if bCreateItem then begin
                            rBudgetLine.Reset;
                            rBudgetLine.SetRange("Job No.", rPSPLine."Job No.");
                            rBudgetLine.SetRange("Job Budget Name", rPSPLine."Job Budget Name");
                            rBudgetLine.SetRange("Version No.", rPSPLine."Version No.");
                            rBudgetLine.SetRange("PSP Line No.", rPSPLine."Line No.");
                            if rBudgetLine.FindLast then
                                NextLineNo := rBudgetLine."Line No." + 10000
                            else
                                NextLineNo := 10000;
                            rBudgetLine.Init;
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
                            //rBudgetLine.VALIDATE(Quantity,rEPlanBOM.Amount);
                            rBudgetLine."HISShip-to Customer No." := rEPlanBOM."Ship-to Customer No.";
                            rBudgetLine."HISShip-to Customer Address" := rEPlanBOM."Ship-to Customer Address";
                            rBudgetLine."HISShip-to Vendor No." := rEPlanBOM."Ship-to Vendor No.";
                            rBudgetLine."HISShip-to Vendor Address" := rEPlanBOM."Ship-to Vendor Address";
                            rBudgetLine."HISShip-to Job Address" := rEPlanBOM."Ship-to Job Address";
                            rBudgetLine.Modify(true);

                            JobBudgetEntryLoc.Reset;
                            Clear(JobBudgetEntryLoc);

                            if JobBudgetEntryLoc.Find('+') then
                                NextNoLoc := JobBudgetEntryLoc."Entry No." + 1
                            else
                                NextNoLoc := 1;

                            JobBudgetEntryLoc.Init;
                            JobBudgetEntryLoc."Entry No." := NextNoLoc;
                            JobBudgetEntryLoc."Job No." := rBudgetLine."Job No.";
                            JobBudgetEntryLoc."Job Budget Name" := rBudgetLine."Job Budget Name";
                            JobBudgetEntryLoc."Version No." := rBudgetLine."Version No.";
                            JobBudgetEntryLoc."PSP Line No." := rBudgetLine."PSP Line No.";
                            JobBudgetEntryLoc."Line No." := rBudgetLine."Line No.";
                            // ToDo : Job Status
                            //JobBudgetEntryLoc."PSP Status" := rBudgetLine."PSP Line Status";
                            JobBudgetEntryLoc.Date := WorkDate;
                            JobBudgetEntryLoc.Type := JobBudgetEntryLoc.Type::Item;
                            JobBudgetEntryLoc."No." := rEPlanBOM.ErpNumber;
                            JobBudgetEntryLoc."Variant Code" := rEPlanBOM."Variant Code";
                            //JobBudgetEntryLoc.VALIDATE(Quantity,(rEPlanBOM."Take Over Qty." * rEPlanBOM."Group Amount"));
                            JobBudgetEntryLoc.Validate(Quantity, rEPlanBOM."Take Over Qty.");
                            JobBudgetEntryLoc.Insert(true);

                            rBudgetLine.Validate("Progress %");
                            rBudgetLine.Modify;
                        end;
                        rEPlanBOM.Treated := true;
                        rEPlanBOM.Modify;
                        InsertLog(8, rEPlanBOM.ExternalMainName, CopyStr(CurrFileName, 1, 250), 0, rEPlanBOM.ExternalMainName, StrSubstNo('Projektbudget Aufgabe %1 aktualisiert', rBudgetLine."To-Do No."), true);
                    end else begin
                        InsertLog(9, rEPlanBOM.ExternalMainName, CurrFileName, 0, rEPlanBOM.ExternalMainName,
                            CopyStr(StrSubstNo('PSP-Zeile zu Projekt %1 mit Arbeitspaket %2 konnte nicht gefunden werden!', rEPlanBOM.ExternalMainName, rEPlanBOM."Work Package Code"), 1, 250), true);
                    end;
                end;
            until rEPlanBOM.Next = 0;
        if GuiAllowed then
            f.Close;

    end;

    local procedure ImportItemTranslation(pItemNo: Code[20]; pDescr1: Text[80]; pDescr2: Text[80])
    var
        rItemTrans: Record "Item Translation";
    begin
        rItemTrans.SetRange("Item No.", pItemNo);
        rItemTrans.SetRange("Language Code", 'ENU');
        if not rItemTrans.FindFirst then begin
            rItemTrans.Init;
            rItemTrans."Item No." := pItemNo;
            rItemTrans."Language Code" := 'ENU';
            rItemTrans.Description := CopyStr(pDescr1, 1, 50);
            rItemTrans."Description 2" := CopyStr(pDescr2, 1, 50);
            rItemTrans.Insert;
        end;
    end;

    local procedure CreateEPlanItemXMLFile_old(var pItem: Record Item)
    var
        FileMgtLoc: Codeunit "File Management";
        XMLFileNameLoc: Text;
        XMLOutStreamLoc: OutStream;
        FolderLoc: Text;
    begin
        /*
        CLEAR(XMLInStream);
        CLEAR(XMLOutStreamLoc);
        TempBlob.DELETEALL(FALSE);
        TempBlob.INIT;
        BuildEPlanItemXMLFile_old(TempBlob,pItem);
        TempBlob.Blob.CREATEINSTREAM(XMLInStream);
        XMLFileNameLoc := FileMgtLoc.ServerTempFileName('xml');
        FileMgtLoc.BLOBExportToServerFile(TempBlob,XMLFileNameLoc);
        FileMgtLoc.SelectFolderDialog('Save Request XML',FolderLoc);
        XMLFileNameLoc := FileMgtLoc.MoveAndRenameClientFile(FileMgtLoc.DownloadTempFile(XMLFileNameLoc),'Request.xml',FolderLoc);
        */

    end;
    /*
        local procedure BuildEPlanItemXMLFile_old(var TempBlobVar: Record TempBlob; var pItem: Record Item)
        var
            XMLMgtLoc: Codeunit "XML DOM Management";
            XMLOutStreamLoc: OutStream;
            XMLDocLoc: DotNet XmlDocument;
                           CurrNodeLoc: DotNet XmlNode;
                           CurrNodeLoc1: DotNet XmlNode;
                           CurrNodeLoc2: DotNet XmlNode;
                           NewChildLoc: DotNet XmlNode;
                           rVendor: Record Vendor;
                           rItemTrans: Record "Item Translation";
                           rItemSubst: Record "Item Substitution";
        begin
            /*
            XMLDocLoc := XMLDocLoc.XmlDocument;

            XMLMgtLoc.AddRootElementWithPrefix(XMLDocLoc,'Parts','','',CurrNodeLoc);
            XMLMgtLoc.AddDeclaration(XMLDocLoc,'1.0','utf-16','');
            IF pItem.FINDSET(FALSE) THEN BEGIN
              REPEAT
                IF NOT rVendor.GET(pItem."Vendor No.") THEN
                  rVendor.INIT;
                IF NOT rItemTrans.GET(pItem."No.",'','ENU') THEN
                  rItemTrans.INIT;
                rItemSubst.SETRANGE(Type,rItemSubst.Type::Item);
                rItemSubst.SETRANGE("Variant Code",'');
                rItemSubst.SETRANGE("No.",pItem."No.");
                rItemSubst.SETRANGE("Substitute Type",rItemSubst."Substitute Type"::Item);
                rItemSubst.SETRANGE("Substitute Variant Code",'');
                IF NOT rItemSubst.FINDFIRST THEN
                  rItemSubst.INIT;

                XMLMgtLoc.AddElement(CurrNodeLoc,'Part','','',NewChildLoc);
                CurrNodeLoc1 := CurrNodeLoc;
                CurrNodeLoc := NewChildLoc;
                XMLMgtLoc.AddElement(CurrNodeLoc,'Properties','','',NewChildLoc);
                CurrNodeLoc2 := NewChildLoc;
                // Fields -->
                XMLMgtLoc.AddElement(CurrNodeLoc2,'PartProperty',pItem."EPlan No.",'',NewChildLoc);
                XMLMgtLoc.AddAttribute(NewChildLoc,'PropertyIndex','1');
                XMLMgtLoc.AddElement(CurrNodeLoc2,'PartProperty',pItem."No.",'',NewChildLoc);
                XMLMgtLoc.AddAttribute(NewChildLoc,'PropertyIndex','2');
                XMLMgtLoc.AddElement(CurrNodeLoc2,'PartProperty',pItem."Vendor Item No.",'',NewChildLoc);
                XMLMgtLoc.AddAttribute(NewChildLoc,'PropertyIndex','3');
                XMLMgtLoc.AddElement(CurrNodeLoc2,'PartProperty',pItem."Description 2",'',NewChildLoc);
                XMLMgtLoc.AddAttribute(NewChildLoc,'PropertyIndex','4');
                XMLMgtLoc.AddElement(CurrNodeLoc2,'PartProperty',pItem."Vendor No.",'',NewChildLoc);
                XMLMgtLoc.AddAttribute(NewChildLoc,'PropertyIndex','5');
                XMLMgtLoc.AddElement(CurrNodeLoc2,'PartProperty',rVendor.Name,'',NewChildLoc);
                XMLMgtLoc.AddAttribute(NewChildLoc,'PropertyIndex','6');
                XMLMgtLoc.AddElement(CurrNodeLoc2,'PartProperty',pItem.Description,'',NewChildLoc);
                XMLMgtLoc.AddAttribute(NewChildLoc,'PropertyIndex','7');
                XMLMgtLoc.AddElement(CurrNodeLoc2,'PartProperty',rItemTrans.Description,'',NewChildLoc);
                XMLMgtLoc.AddAttribute(NewChildLoc,'PropertyIndex','8');
                XMLMgtLoc.AddElement(CurrNodeLoc2,'PartProperty',pItem."Description 2",'',NewChildLoc);
                XMLMgtLoc.AddAttribute(NewChildLoc,'PropertyIndex','9');
                XMLMgtLoc.AddElement(CurrNodeLoc2,'PartProperty',rItemTrans."Description 2",'',NewChildLoc);
                XMLMgtLoc.AddAttribute(NewChildLoc,'PropertyIndex','10');
                XMLMgtLoc.AddElement(CurrNodeLoc2,'PartProperty',rItemSubst."Substitute No.",'',NewChildLoc);
                XMLMgtLoc.AddAttribute(NewChildLoc,'PropertyIndex','11');
                XMLMgtLoc.AddElement(CurrNodeLoc2,'PartProperty',pItem."Base Unit of Measure",'',NewChildLoc);
                XMLMgtLoc.AddAttribute(NewChildLoc,'PropertyIndex','12');
                IF pItem.Blocked THEN BEGIN
                  XMLMgtLoc.AddElement(CurrNodeLoc2,'PartProperty','1','',NewChildLoc);
                  XMLMgtLoc.AddAttribute(NewChildLoc,'PropertyIndex','13');
                END ELSE BEGIN
                  XMLMgtLoc.AddElement(CurrNodeLoc2,'PartProperty','0','',NewChildLoc);
                  XMLMgtLoc.AddAttribute(NewChildLoc,'PropertyIndex','13');
                END;

                // Fields <--
                CurrNodeLoc := CurrNodeLoc1;
              UNTIL pItem.NEXT = 0;
              TempBlobVar.Blob.CREATEOUTSTREAM(XMLOutStreamLoc);
              XMLDocLoc.Save(XMLOutStreamLoc);
            END;


        end;
                */

    local procedure MapImportValue(SourceValue: Text[250]; Index: Integer) DestinationValue: Text[250]
    var
        EPlanMap: Record "HISEPlan Mapping";
    begin
        bLastMapWasFound := false;
        EPlanMap.SetRange(Type, EPlanMap.Type::Item);
        EPlanMap.SetRange("Field Index", Index);
        EPlanMap.SetRange("Field Value", UpperCase(SourceValue));
        if EPlanMap.FindFirst then begin
            DestinationValue := EPlanMap."New Field Value";
            bLastMapWasFound := true;
        end else
            DestinationValue := SourceValue;
    end;

    local procedure MapBOMImportValue(SourceValue: Text[250]; Index: Integer) DestinationValue: Text[250]
    var
        EPlanMap: Record "HISEPlan Mapping";
    begin
        bLastMapWasFound := false;
        EPlanMap.SetRange(Type, EPlanMap.Type::BOM);
        EPlanMap.SetRange("Field Index", Index);
        EPlanMap.SetRange("Field Value", UpperCase(SourceValue));
        if EPlanMap.FindFirst then begin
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
        if EPlanMap.FindFirst then
            DestinationValue := EPlanMap."Field Value"
        else
            DestinationValue := SourceValue;
    end;

    local procedure InsertLog(pType: Option " ","Item Import","Item Export","BOM Import","BOM Export","Item Created","BOM Created","Item modified","BOM modified",Error; "pNo.": Text[250]; pFilename: Text; pBOMFactor: Decimal; pEPlanNo: Text[100]; pDescription: Text[250]; IsBOM: Boolean)
    var
        rLog: Record "HISEPlan Log";
    begin
        rLog.Init;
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
        end else begin
            rLog.SetFilter(Type, '%1|%2', rLog.Type::"Item Import", rLog.Type::Error);
            //rLog.SETFILTER("Item No.",'<>%1','');
        end;
        rLog.DeleteAll;
    end;

    local procedure DeleteBOMLineLog(pEPlanBOM: Record "HISEPlan BOM Import")
    var
        rLog: Record "HISEPlan Log";
    begin
        rLog.SetRange(Type, rLog.Type::"BOM Import");
        rLog.SetRange("Import Entry No.", pEPlanBOM."Entry No.");
        rLog.SetRange(Type, rLog.Type::Error);
        rLog.DeleteAll;
    end;

    local procedure DeleteItemLineLog(var pEplan: Record "HISEPlan Item Im-/Export")
    var
        rLog: Record "HISEPlan Log";
    begin
        rLog.SetRange(Type, rLog.Type::"Item Import");
        rLog.SetRange("Import Entry No.", pEplan."Entry No.");
        rLog.SetRange(Type, rLog.Type::Error);
        rLog.DeleteAll;
    end;
}

