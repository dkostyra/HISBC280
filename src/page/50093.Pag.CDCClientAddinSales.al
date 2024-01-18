page 50093 "HISCDC Client Addin - Sales."
{
    Caption = 'Document Capture Client Addin';
    DeleteAllowed = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = ListPart;
    Permissions = TableData "CDC Continia User Property" = rimd;
    SourceTable = "Sales Header";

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
                    AddInReady := true;
                    if not CaptureXmlDoc.IsEmpty then
                        SendCommand(CaptureXmlDoc);
                end;
            }
        }
    }

    actions
    {
    }

    trigger OnAfterGetRecord()
    begin
        if ("Document Type" <> xRec."Document Type") or ("No." <> xRec."No.") then begin
            Document.SetCurrentKey("Created Doc. Table No.", "Created Doc. Subtype", "Created Doc. No.", "Created Doc. Ref. No.");
            Document.SetRange("Created Doc. Table No.", DATABASE::"Sales Header");
            Document.SetRange("Created Doc. Subtype", "Document Type");
            Document.SetRange("Created Doc. No.", "No.");
            Document.SetFilter("File Type", '%1|%2', Document."File Type"::OCR, Document."File Type"::XML);
            Document.SetFilter("Related Document No.", '=%1', '');
            if not Document.FindFirst then
                Clear(Document);
            UpdateImage;
            SendCommand(CaptureXmlDoc);
        end else
            if (SendAllPendingCommands and (not CaptureXmlDoc.IsEmpty)) then begin
                SendAllPendingCommands := false;
                SendCommand(CaptureXmlDoc);
            end;
    end;

    trigger OnOpenPage()
    begin
        if ContiniaUserProp.Get(UserId) and (ContiniaUserProp."Image Zoom" > 0) then
            CurrZoom := ContiniaUserProp."Image Zoom"
        else
            CurrZoom := 50;

        ShowCaptureUI := not WebClientMgt.IsWebClient;
        ShowCaptureWebUI := WebClientMgt.IsWebClient;

        if ContiniaUserProp.Get(UserId) and (ContiniaUserProp."Add-In Min Width" > 0) then
            AddInWidth := ContiniaUserProp."Add-In Min Width"
        else
            AddInWidth := 725;

        CaptureAddinLib.BuildSetAddInWidthCommand(AddInWidth, CaptureXmlDoc);
    end;

    var
        Document: Record "CDC Document";
        ContiniaUserProp: Record "CDC Continia User Property";
        CaptureMgt: Codeunit "CDC Capture Management";
        CaptureAddinLib: Codeunit "CDC Capture RTC Library";
        WebClientMgt: Codeunit "CDC Web Client Management";
        TIFFMgt: Codeunit "CDC TIFF Management";
        CaptureXmlDoc: Codeunit "CSC XML Document";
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
        AddInReady: Boolean;
        SendAllPendingCommands: Boolean;
        DisableCapture: Boolean;
        [InDataSet]
        ShowCaptureUI: Boolean;
        ShowCaptureWebUI: Boolean;
        Text003: Label '(1 page in total)';
        AddInWidth: Integer;

    [Scope('Internal')]
    procedure UpdateImage()
    var
        TempDocFileInfo: Record "CDC Temp. Doc. File Info.";
        TempFile: Record "CDC Temp File" temporary;
        "Page": Record "CDC Document Page";
        HasImage: Boolean;
        FileName: Text[1024];
    begin
        if Document."No." = '' then
            if not WebClientMgt.IsWebClient then
                CaptureAddinLib.BuildSetImageCommand(FileName, true, CaptureXmlDoc);

        if Document."File Type" = Document."File Type"::XML then
            HasImage := Document.GetVisualFile(TempFile)
        else
            if WebClientMgt.IsWebClient then begin
                HasImage := Document.GetPngFile(TempFile, 1);
                if not HasImage then
                    HasImage := Document.GetTiffFile(TempFile);
            end else
                HasImage := Document.GetTiffFile(TempFile);

        if (FileName = '') and not HasImage then begin
            CaptureAddinLib.BuildClearImageCommand(CaptureXmlDoc);
            UpdateCurrPageNo(0);
            exit;
        end else
            if (FileName = '') and not WebClientMgt.IsWebClient then begin
                FileName := TempFile.GetClientFilePath;
                CaptureAddinLib.BuildSetImageCommand(FileName, true, CaptureXmlDoc);
            end else
                if Document."File Type" = Document."File Type"::XML then
                    CaptureAddinLib.BuildSetImageDataCommand(TempFile.GetContentAsDataUrl, true, CaptureXmlDoc);

        UpdateCurrPageNo(1);

        CaptureAddinLib.BuildScrollTopCommand(CaptureXmlDoc);

        if (ContiniaUserProp."Image Zoom" = 0) and (Page.Get(Document."No.", 1)) and (Page.Width > 0) then begin
            if not WebClientMgt.IsWebClient then
                CurrZoom := Round(((AddInWidth - 50) / Page.Width) * 100, 1, '<')
            else
                CurrZoom := Round(((AddInWidth - 80) / Page.Width) * 100, 1, '<');
        end else
            CurrZoom := ContiniaUserProp."Image Zoom";

        Zoom(CurrZoom, false);

        if Document."No. of Pages" = 1 then
            CaptureAddinLib.BuildTotalNoOfPagesTextCommand(Text003, CaptureXmlDoc)
        else
            CaptureAddinLib.BuildTotalNoOfPagesTextCommand(StrSubstNo(Text001, Document."No. of Pages"), CaptureXmlDoc);
    end;

    [Scope('Internal')]
    procedure UpdateCurrPageNo(PageNo: Integer)
    var
        TempFile: Record "CDC Temp File" temporary;
        ImageManagement: Codeunit "CDC Image Management";
        ImageDataUrl: Text;
    begin
        Document.CalcFields("No. of Pages");

        CurrentPageNo := PageNo;
        CurrentPageText := StrSubstNo(Text002, CurrentPageNo);

        if (WebClientMgt.IsWebClient and (PageNo > 0)) then begin
            if Document.GetPngFile(TempFile, PageNo) then
                ImageDataUrl := ImageManagement.GetImageDataAsJpegDataUrl(TempFile, 100)
            else begin
                if Document.GetTiffFile(TempFile) then
                    ImageDataUrl := TIFFMgt.GetPageAsDataUrl(TempFile, PageNo, false);
            end;

            if ImageDataUrl <> '' then
                CaptureAddinLib.BuildSetImageDataCommand(ImageDataUrl, true, CaptureXmlDoc);
        end;

        CaptureAddinLib.BuildSetActivePageCommand(PageNo, CurrentPageText, CaptureXmlDoc);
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

        CaptureAddinLib.BuildZoomCommand(CurrZoom, CaptureXmlDoc);
        CaptureAddinLib.BuildZoomTextCommand(CurrentZoomText, CaptureXmlDoc);
    end;

    [Scope('Internal')]
    procedure SendCommand(var XmlDoc: Codeunit "CSC XML Document")
    var
        NewXmlDoc: Codeunit "CSC XML Document";
    begin
        if not AddInReady and WebClientMgt.IsWebClient then
            exit;

        CaptureAddinLib.XmlToText(XmlDoc, CaptureUISource);
        CaptureAddinLib.TextToXml(NewXmlDoc, CaptureUISource);

        if WebClientMgt.IsWebClient then
            CurrPage.CaptureUIWeb.SourceValueChanged(CaptureUISource);

        Clear(CaptureXmlDoc);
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
                Zoom(Round(CurrZoom, 5, '<') + 5, true);

            'ZoomOut':
                Zoom(Round(CurrZoom, 5, '>') - 5, true);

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

        SendCommand(CaptureXmlDoc);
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

            'InfoPaneResized':
                AddInWidth := XmlLib.Text2Int(XmlLib.GetNodeText(DocumentElement, 'Width'));
        end;

        if not CaptureXmlDoc.IsEmpty then
            SendCommand(CaptureXmlDoc);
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
        CaptureAddinLib.BuildClearImageCommand(CaptureXmlDoc);
        UpdateCurrPageNo(0);
        SendCommand(CaptureXmlDoc);
        CurrPage.Update(false);
    end;

    [Scope('Internal')]
    procedure UpdatePage()
    begin
        UpdateImage;
        CaptureAddinLib.BuildCaptureEnabledCommand(false, CaptureXmlDoc);
        SendCommand(CaptureXmlDoc);
        CurrPage.Update(false);
    end;

    local procedure OnControlAddInEvent(Index: Integer; Data: Variant)
    var
        InXmlDoc: Codeunit "CSC XML Document";
        DocumentElement: Codeunit "CSC XML Node";
        XmlLib: Codeunit "CDC Xml Library";
    begin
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

