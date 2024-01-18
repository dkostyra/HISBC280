page 50039 "DC Client Addin - Post.-Inv."
{
    // ---------------------------------------------------------------
    // HÖRMANN INFORMATIONSSYSTEME GmbH
    // ---------------------------------------------------------------
    // No. Update  Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 000 ?       ?           DAKO    ?            ?

    Caption = 'Document Capture Client Addin';
    DeleteAllowed = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = ListPart;
    Permissions = TableData "CDC Continia User Property" = rimd;
    SourceTable = "Purch. Inv. Header";

    layout
    {
        area(content)
        {
            usercontrol(CaptureUI; "Akeyto.DocumentCapture.Dynamics.Nav.UI")
            {
                Visible = SHOWCAPTUREUI;
            }
            usercontrol(CaptureUIWeb; "Continia.DocumentCapture.Dynamics.Nav.Web.UI")
            {
                Visible = ShowCaptureWebUI;

                trigger OnControlAddIn(index: Integer; data: Variant)
                begin
                    OnControlAddInEvent(index, data)
                end;

                trigger AddInReady()
                begin
                    UpdatePage;
                end;
            }
        }
    }

    actions
    {
    }

    trigger OnAfterGetRecord()
    var
        PurchHeader: Record "Purchase Header";
    begin
        if ("No." <> xRec."No.") then begin
            Document.SetCurrentKey("Created Doc. Table No.", "Created Doc. Subtype", "Created Doc. No.", "Created Doc. Ref. No.");
            Document.SetRange("Created Doc. Table No.", DATABASE::"Purchase Header");
            Document.SetRange("Created Doc. Subtype", PurchHeader."Document Type"::Invoice);
            Document.SetRange("Created Doc. No.", "Pre-Assigned No.");
            Document.SetRange("File Type", Document."File Type"::OCR);
            if not Document.FindFirst then
                Clear(Document);
            UpdateImage;
            SendCommand(CaptureXMLDoc);
        end else
            if (SendAllPendingCommands and (not CaptureXMLDoc.IsEmpty)) then begin
                SendAllPendingCommands := false;
                SendCommand(CaptureXMLDoc);
            end;
        Clear(CaptureXMLDoc);
    end;

    trigger OnOpenPage()
    begin
        if ContiniaUserProp.Get(UserId) and (ContiniaUserProp."Image Zoom" > 0) then
            CurrZoom := ContiniaUserProp."Image Zoom"
        else
            CurrZoom := 50;

        ShowCaptureUI := not WebClientMgt.IsWebClient;
        ShowCaptureWebUI := WebClientMgt.IsWebClient;
    end;

    var
        Document: Record "CDC Document";
        ContiniaUserProp: Record "CDC Continia User Property";
        CaptureMgt: Codeunit "CDC Capture Management";
        CaptureAddinLib: Codeunit "CDC Capture RTC Library";
        WebClientMgt: Codeunit "CDC Web Client Management";
        TIFFMgt: Codeunit "CDC TIFF Management";
        CaptureXMLDoc: Codeunit "CSC XML Document";
        CaptureUISource: Text;
        Channel: Code[50];
        CurrentPageText: Text[250];
        CurrentZoomText: Text[30];
        HeaderFieldsFormName: Text[50];
        LineFieldsFormName: Text[50];
        MatchQty: Decimal;
        CurrZoom: Decimal;
        CurrentPageNo: Integer;
        Text001: Label '(%1 pages in total)';
        Text002: Label 'Page %1';
        SendAllPendingCommands: Boolean;
        DisableCapture: Boolean;
        [InDataSet]
        ShowCaptureUI: Boolean;
        ShowCaptureWebUI: Boolean;

    [Scope('Internal')]
    procedure UpdateImage()
    var
        TempDocFileInfo: Record "CDC Temp. Doc. File Info.";
        TempFile: Record "CDC Temp File" temporary;
        FileName: Text[1024];
    begin
        // IF Document."No." = '' THEN BEGIN
        //   IF CEDOProxy.IsCEDOEnabled THEN
        //     IF CEDOProxy.GetTempDocFilename(TempDocFileInfo,Rec) THEN
        //       FileName := 'file://' + TempDocFileInfo."Styled XML Filename";
        // END;

        if (FileName = '') and not Document.GetTiffFile(TempFile) then begin
            CaptureAddinLib.BuildClearImageCommand(CaptureXMLDoc);
            UpdateCurrPageNo(0);
            exit;
        end else
            if (FileName = '') and not WebClientMgt.IsWebClient then begin
                FileName := TempFile.GetClientFilePath;
                CaptureAddinLib.BuildSetImageCommand(FileName, true, CaptureXMLDoc);
            end;

        UpdateCurrPageNo(1);

        CaptureAddinLib.BuildScrollTopCommand(CaptureXMLDoc);

        Zoom(CurrZoom, false);

        CaptureAddinLib.BuildTotalNoOfPagesTextCommand(StrSubstNo(Text001, Document."No. of Pages"), CaptureXMLDoc);
    end;

    [Scope('Internal')]
    procedure UpdateCurrPageNo(PageNo: Integer)
    var
        TempFile: Record "CDC Temp File" temporary;
        ImageDataUrl: Text;
    begin
        Document.CalcFields("No. of Pages");
        Document.GetTiffFile(TempFile);

        CurrentPageNo := PageNo;
        CurrentPageText := StrSubstNo(Text002, CurrentPageNo);

        if WebClientMgt.IsWebClient then begin
            ImageDataUrl := TIFFMgt.GetPageAsDataUrl(TempFile, PageNo, false);
            CaptureAddinLib.BuildSetImageDataCommand(ImageDataUrl, true, CaptureXMLDoc);
        end;

        CaptureAddinLib.BuildSetActivePageCommand(PageNo, CurrentPageText, CaptureXMLDoc);
    end;

    [Scope('Internal')]
    procedure ParsePageText(PageText: Text[30])
    var
        NewPageNo: Integer;
    begin
        if StrPos(PageText, ' ') = 0 then begin
            if Evaluate(NewPageNo, PageText) then;
        end else
            if Evaluate(NewPageNo, CopyStr(PageText, StrPos(PageText, ' '))) then;

        Document.CalcFields("No. of Pages");
        if (NewPageNo <= 0) or (NewPageNo > Document."No. of Pages") then
            UpdateCurrPageNo(CurrentPageNo)
        else
            UpdateCurrPageNo(NewPageNo);
    end;

    [Scope('Internal')]
    procedure Zoom(ZoomPct: Decimal; UpdateUserProp: Boolean)
    begin
        if ZoomPct < 1 then
            ZoomPct := 1;
        CurrZoom := ZoomPct;
        CurrentZoomText := Format(CurrZoom) + '%';

        if UpdateUserProp then begin
            if not ContiniaUserProp.Get(UserId) then begin
                ContiniaUserProp."User ID" := UserId;
                ContiniaUserProp."Image Zoom" := CurrZoom;
                ContiniaUserProp.Insert;
            end else begin
                if ContiniaUserProp."Image Zoom" <> CurrZoom then begin
                    ContiniaUserProp."Image Zoom" := CurrZoom;
                    ContiniaUserProp.Modify;
                end;
            end;
        end;

        CaptureAddinLib.BuildZoomCommand(CurrZoom, CaptureXMLDoc);
        CaptureAddinLib.BuildZoomTextCommand(CurrentZoomText, CaptureXMLDoc);
    end;

    [Scope('Internal')]
    procedure SendCommand(var XmlDoc: Codeunit "CSC XML Document")
    var
        NewXmlDoc: Codeunit "CSC XML Document";
    begin
        CaptureAddinLib.XmlToText(XmlDoc, CaptureUISource);
        CaptureAddinLib.TextToXml(NewXmlDoc, CaptureUISource);

        if WebClientMgt.IsWebClient then
            CurrPage.CaptureUIWeb.SourceValueChanged(CaptureUISource);
    end;

    [Scope('Internal')]
    procedure SetConfig(NewHeaderFieldsFormName: Text[50]; NewLineFieldsFormName: Text[50]; NewChannel: Code[50])
    begin
        HeaderFieldsFormName := NewHeaderFieldsFormName;
        LineFieldsFormName := NewLineFieldsFormName;
        Channel := NewChannel;
    end;

    [Scope('Internal')]
    procedure HandleSimpleCommand(Command: Text[1024])
    begin
        case Command of
            'ZoomIn':
                Zoom(CurrZoom + 5, true);

            'ZoomOut':
                Zoom(CurrZoom - 5, true);

            'FirstPage':
                begin
                    Document.CalcFields("No. of Pages");
                    if Document."No. of Pages" > 0 then
                        UpdateCurrPageNo(1);
                end;

            'NextPage':
                begin
                    Document.CalcFields("No. of Pages");
                    if CurrentPageNo < Document."No. of Pages" then
                        UpdateCurrPageNo(CurrentPageNo + 1);
                end;

            'PrevPage':
                begin
                    if CurrentPageNo > 1 then
                        UpdateCurrPageNo(CurrentPageNo - 1);
                end;

            'LastPage':
                begin
                    Document.CalcFields("No. of Pages");
                    UpdateCurrPageNo(Document."No. of Pages");
                end;
        end;

        SendCommand(CaptureXMLDoc);
        Clear(CaptureXMLDoc);
    end;

    [Scope('Internal')]
    procedure HandleXmlCommand(Command: Text[1024]; var InXmlDoc: Codeunit "CSC XML Document")
    var
        XmlLib: Codeunit "CDC Xml Library";
        DocumentElement: Codeunit "CSC XML Node";
    begin
        InXmlDoc.GetDocumentElement(DocumentElement);
        case Command of
            'ZoomTextChanged':
                begin
                    CurrentZoomText := XmlLib.GetNodeText(DocumentElement, 'Text');
                    if Evaluate(CurrZoom, DelChr(CurrentZoomText, '=', '%')) then;
                    Zoom(CurrZoom, true);
                end;

            'PageTextChanged':
                begin
                    CurrentPageText := XmlLib.GetNodeText(DocumentElement, 'Text');
                    ParsePageText(CurrentPageText);
                end;

            'ChangePage':
                UpdateCurrPageNo(XmlLib.Text2Int(XmlLib.GetNodeText(DocumentElement, 'NewPageNo')));
        end;

        if not CaptureXMLDoc.IsEmpty then
            SendCommand(CaptureXMLDoc);
        Clear(CaptureXMLDoc);
    end;

    [Scope('Internal')]
    procedure SetSendAllPendingCommands(NewSendAllPendingCommands: Boolean)
    begin
        SendAllPendingCommands := NewSendAllPendingCommands;
    end;

    [Scope('Internal')]
    procedure SetDisableCapture(NewDisableCapture: Boolean)
    begin
        DisableCapture := NewDisableCapture;
    end;

    [Scope('Internal')]
    procedure ClearImage()
    var
        TempDocFileInfo: Record "CDC Temp. Doc. File Info.";
    begin
        CaptureAddinLib.BuildClearImageCommand(CaptureXMLDoc);
        UpdateCurrPageNo(0);
        SendCommand(CaptureXMLDoc);
        CurrPage.Update(false);
    end;

    [Scope('Internal')]
    procedure UpdatePage()
    begin
        UpdateImage;
        CaptureAddinLib.BuildCaptureEnabledCommand(false, CaptureXMLDoc);
        SendCommand(CaptureXMLDoc);
        CurrPage.Update(false);
    end;

    local procedure OnControlAddInEvent(Index: Integer; Data: Variant)
    var
        InXmlDoc: Codeunit "CSC XML Document";
        DocumentElement: Codeunit "CSC XML Node";
        XmlLib: Codeunit "CDC Xml Library";
    begin
        Clear(CaptureXMLDoc);
        if Index = 0 then
            HandleSimpleCommand(Data)
        else begin
            CaptureAddinLib.TextToXml(InXmlDoc, Data);
            InXmlDoc.GetDocumentElement(DocumentElement);
            if WebClientMgt.IsWebClient then
                HandleXmlCommand(XmlLib.GetNodeText(DocumentElement, 'Event'), InXmlDoc)
            else
                HandleXmlCommand(XmlLib.GetNodeText(DocumentElement, 'Command'), InXmlDoc);
        end;
    end;
}

