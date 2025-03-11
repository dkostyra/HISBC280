page 50039 HISCDCClientAddinPostInv
{
    ApplicationArea = All;
    Caption = 'Document Capture Client Addin';
    DeleteAllowed = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = CardPart;
    Permissions = tabledata "CDC Continia User Property" = rimd;
    SourceTable = "Purch. Inv. Header";
    layout
    {
        area(Content)
        {
            usercontrol(CaptureUIWeb; "CDC Capture UI AddIn")
            {
                Visible = ShowCaptureWebUI;

                trigger OnControlAddIn(index: Integer; data: Text)
                begin
                    OnControlAddInEvent(index, data);
                end;

                trigger AddInReady()
                begin
                    AddInReady := true;
                    UpdatePage();
                end;
            }
        }
    }

    trigger OnOpenPage()
    var
        PercentageWidth: Decimal;
        ZoomDecimal: Decimal;
    begin
        ZoomDecimal := GetCaptureUIZoom(ParentPage);
        if ZoomDecimal > 0 then
            CurrZoom := ZoomDecimal
        else
            CurrZoom := 50;

        ShowCaptureWebUI := WebClientMgt.IsWebClient();

        if NAVAppMgt.IsInstalledAsAnApp() then begin
            PercentageWidth := GetCaptureUIPercentageWidth(ParentPage);
            if (PercentageWidth >= 1) and (PercentageWidth <= 100) then
                AddInPercentageWidth := PercentageWidth
            else
                AddInPercentageWidth := 25;

            CaptureAddinLib.BuildSetAddInPercentageWidthCommand(AddInPercentageWidth, CaptureXmlDoc);
        end else begin
            if ContiniaUserProp.Get(UserId) and (ContiniaUserProp."Add-In Min Width" > 0) then
                AddInPixelWidth := ContiniaUserProp."Add-In Min Width"
            else
                AddInPixelWidth := 725;

            CaptureAddinLib.BuildSetAddInWidthCommand(AddInPixelWidth, CaptureXmlDoc);
        end;
    end;

    trigger OnAfterGetRecord()
    begin
        if (Rec."No." <> xRec."No.") then begin
            Document.SetCurrentKey("Created Doc. Table No.", "Created Doc. Subtype", "Created Doc. No.", "Created Doc. Ref. No.");
            Document.SetRange("Created Doc. Table No.", Database::"Purch. Inv. Header");
            Document.SetRange("Created Doc. No.", Rec."No.");
            Document.SetFilter("File Type", '%1|%2', Document."File Type"::OCR, Document."File Type"::XML);
            Document.SetFilter("Related Document No.", '=%1', '');
            if not Document.FindFirst() then
                Clear(Document)
            else begin
                SetDropdownMenu();
                UpdateImage();
                SendCommand(CaptureXmlDoc);
            end;
        end else
            if (SendAllPendingCommands and (not CaptureXmlDoc.IsEmpty())) then begin
                SendAllPendingCommands := false;
                SendCommand(CaptureXmlDoc);
            end;
    end;

    var
        ContiniaUserProp: Record "CDC Continia User Property";
        Document: Record "CDC Document";
        TempDoc: Record "CDC Temp. Document" temporary;
        CaptureAddinLib: Codeunit "CDC Capture RTC Library";
        DocAttachMgt: Codeunit "CDC Document Attachment Mgt.";
        NAVAppMgt: Codeunit "CDC NAV App Mgt.";
        TIFFMgt: Codeunit "CDC TIFF Management";
        WebClientMgt: Codeunit "CDC Web Client Management";
        CaptureXmlDoc: Codeunit "CSC XML Document";
        AddInReady: Boolean;
        DisableCapture: Boolean;
        SendAllPendingCommands: Boolean;
        ShowCaptureWebUI: Boolean;
        Channel: Code[50];
        AddInPercentageWidth: Decimal;
        AddInPixelWidth: Decimal;
        CurrZoom: Decimal;
        CurrentPageNo: Integer;
        ParentPage: Integer;
        PageText: Label ' of %1';
        CaptureUISource: Text;
        CurrentZoomText: Text[30];
        HeaderFieldsFormName: Text[50];
        LineFieldsFormName: Text[50];

    internal procedure UpdateImage()
    var
        //DocumentAttachment: Record "CDC Document";
        "Page": Record "CDC Document Page";
        TempFile: Record "CDC Temp File" temporary;
        HasImage: Boolean;
        FileName: Text[1024];
    begin
        if Document."No." = '' then
            if not WebClientMgt.IsWebClient() then
                CaptureAddinLib.BuildSetImageCommand(FileName, true, CaptureXmlDoc);
        if Document."File Type" <> Document."File Type"::XML then // see below, this is a new line

            //TODO HIS Document Capture Event beantragen
            //if Document."File Type" = Document."File Type"::XML then

            // if DocAttachMgt.HasEmbeddedPdf(DocumentAttachment, Document) then begin
            //    HasImage := DocumentAttachment.GetVisualFile(TempFile);
            //    CaptureAddinLib.BuildSetSelectedValueInDropdownCommand(CaptureXmlDoc, DocumentAttachment."No.");
            // end else
            // HasImage := Document.GetVisualFile(TempFile)

            //else
            if WebClientMgt.IsWebClient() then begin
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
            if (FileName = '') and not WebClientMgt.IsWebClient() then begin
#pragma warning disable AA0139
                FileName := TempFile.GetClientFilePath();
#pragma warning restore AA0139
                CaptureAddinLib.BuildSetImageCommand(FileName, true, CaptureXmlDoc);
            end else
                if Document."File Type" = Document."File Type"::XML then
                    CaptureAddinLib.BuildSetImageDataCommand(TempFile.GetContentAsDataUrl(), true, CaptureXmlDoc);

        UpdateCurrPageNo(1);

        CaptureAddinLib.BuildScrollTopCommand(CaptureXmlDoc);

        if (GetCaptureUIZoom(ParentPage) = 0) and (Page.Get(Document."No.", 1)) and (Page.Width > 0) then begin
            if not NAVAppMgt.IsInstalledAsAnApp() then
                CurrZoom := Round(((AddInPixelWidth - 50) / Page.Width) * 100, 1, '<')
            else
                CurrZoom := 25;
        end else
            CurrZoom := GetCaptureUIZoom(ParentPage);

        Zoom(CurrZoom, false);

        CaptureAddinLib.BuildTotalNoOfPagesText2Command(StrSubstNo(PageText, Document."No. of Pages"), Document."No. of Pages", CaptureXmlDoc);
    end;

    internal procedure UpdateCurrPageNo(PageNo: Integer)
    var
        TempFile: Record "CDC Temp File" temporary;
        ImageManagement: Codeunit "CDC Image Management";
        ImageDataUrl: Text;
    begin
        Document.CalcFields("No. of Pages");

        CurrentPageNo := PageNo;

        if (WebClientMgt.IsWebClient() and (PageNo > 0)) then begin
            if Document.GetPngFile(TempFile, PageNo) then
                ImageDataUrl := ImageManagement.GetImageDataAsJpegDataUrl(TempFile, 100)
            else
                if Document.GetTiffFile(TempFile) then
                    ImageDataUrl := TIFFMgt.GetPageAsDataUrl(TempFile, PageNo, false);

            if ImageDataUrl <> '' then
                CaptureAddinLib.BuildSetImageDataCommand(ImageDataUrl, true, CaptureXmlDoc);
        end;

        CaptureAddinLib.BuildSetActivePageCommand(PageNo, Format(PageNo), CaptureXmlDoc);
    end;

    internal procedure ParsePageText(PageTextPar: Text[30])
    var
        NewPageNo: Integer;
    begin
        if Evaluate(NewPageNo, PageTextPar) then;

        Document.CalcFields("No. of Pages");
        if (NewPageNo <= 0) or (NewPageNo > Document."No. of Pages") then
            UpdateCurrPageNo(CurrentPageNo)
        else
            UpdateCurrPageNo(NewPageNo);
    end;

    internal procedure Zoom(ZoomPct: Decimal; UpdateUserProp: Boolean)
    begin
        if ZoomPct < 1 then
            ZoomPct := 1;
        CurrZoom := ZoomPct;
        CurrentZoomText := Format(CurrZoom) + '%';

        if UpdateUserProp then
            if GetCaptureUIZoom(ParentPage) <> CurrZoom then
                SetCaptureUIZoom(CurrZoom, ParentPage);

        CaptureAddinLib.BuildZoomCommand(CurrZoom, CaptureXmlDoc);
        CaptureAddinLib.BuildZoomTextCommand(CurrentZoomText, CaptureXmlDoc);
    end;

    internal procedure SendCommand(var XmlDoc: Codeunit "CSC XML Document")
    var
        NewXmlDoc: Codeunit "CSC XML Document";
    begin
        if not AddInReady and WebClientMgt.IsWebClient() then
            exit;

        CaptureAddinLib.XmlToText(XmlDoc, CaptureUISource);
        CaptureAddinLib.TextToXml(NewXmlDoc, CaptureUISource);

        if WebClientMgt.IsWebClient() then
            CurrPage.CaptureUIWeb.SourceValueChanged(CaptureUISource);

        Clear(CaptureXmlDoc);
    end;

    internal procedure SetConfig(NewHeaderFieldsFormName: Text[50]; NewLineFieldsFormName: Text[50]; NewChannel: Code[50])
    begin
        HeaderFieldsFormName := NewHeaderFieldsFormName;
        LineFieldsFormName := NewLineFieldsFormName;
        Channel := NewChannel;
    end;

    internal procedure HandleSimpleCommand(Command: Text[1024])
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

                if CurrentPageNo > 1 then
                    UpdateCurrPageNo(CurrentPageNo - 1);

            'LastPage':
                begin
                    Document.CalcFields("No. of Pages");
                    UpdateCurrPageNo(Document."No. of Pages");
                end;
        end;

        SendCommand(CaptureXmlDoc);
    end;

    internal procedure HandleXmlCommand(Command: Text; var InXmlDoc: Codeunit "CSC XML Document")
    var
        CDCDocument: Record "CDC Document";
        XmlLib: Codeunit "CDC Xml Library";
        DocumentElement: Codeunit "CSC XML Node";
        DocumentNo: Code[20];
        PercentageWidth: Decimal;
    begin
        InXmlDoc.GetDocumentElement(DocumentElement);
        case Command of
            'UpdateWidth':
                begin
                    PercentageWidth := Text2Dec(XmlLib.GetNodeText(DocumentElement, 'PercentageWidth'));
                    AddInPixelWidth := Text2Dec(XmlLib.GetNodeText(DocumentElement, 'PixelWidth'));

                    if (PercentageWidth >= 1) and (PercentageWidth <= 100) then
                        AddInPercentageWidth := PercentageWidth
                    else
                        AddInPercentageWidth := 25;

                    SetCaptureUIPercentageWidth(AddInPercentageWidth, ParentPage);
                end;

            'ZoomTextChanged':
                begin
#pragma warning disable AA0139
                    CurrentZoomText := XmlLib.GetNodeText(DocumentElement, 'Text');
#pragma warning restore AA0139
                    if Evaluate(CurrZoom, DelChr(CurrentZoomText, '=', '%')) then;
                    Zoom(CurrZoom, true);
                end;

            'PageTextChanged':
#pragma warning disable AA0139
                ParsePageText(XmlLib.GetNodeText(DocumentElement, 'Text'));
#pragma warning restore AA0139
            'ChangePage':
                UpdateCurrPageNo(XmlLib.Text2Int(XmlLib.GetNodeText(DocumentElement, 'NewPageNo')));

            'InfoPaneResized':
                AddInPixelWidth := Text2Dec(XmlLib.GetNodeText(DocumentElement, 'Width'));

            'DropdownOptionSelected':
                begin
#pragma warning disable AA0139
                    DocumentNo := XmlLib.GetNodeText(DocumentElement, 'File');
#pragma warning restore AA0139
                    CDCDocument.Get(DocumentNo);
                    DisplayDocument(CDCDocument);
                end;
        end;

        if not CaptureXmlDoc.IsEmpty() then
            SendCommand(CaptureXmlDoc);
    end;

    local procedure DisplayDocument(DocumentToDisplay: Record "CDC Document")
    var
        TempFile: Record "CDC Temp File" temporary;
        TemplateFieldRule: Record "CDC Template Field Rule";
        ImageMgt: Codeunit "CDC Image Management";
        PdfMgt: Codeunit "CDC PDF Management";
        PurchDocMgt: Codeunit "CDC Purch. Doc. - Management";
        ImageDataUrl: Text;
    begin
        if (DocumentToDisplay."File Type" = DocumentToDisplay."File Type"::OCR) then begin
            if PurchDocMgt.GetDocumentType(DocumentToDisplay) = TemplateFieldRule."Document Type"::Order then
                Document := DocumentToDisplay;
            UpdateImage();
        end else
            if (DocumentToDisplay."File Type" = DocumentToDisplay."File Type"::XML) then begin
                DocumentToDisplay.GetVisualFile(TempFile);
                ImageDataUrl := TempFile.GetContentAsDataUrl();
            end else begin
                DocumentToDisplay.GetMiscFile(TempFile);
                case true of
                    ImageMgt.FileIsTiff(TempFile):
                        ImageDataUrl := TIFFMgt.GetPageAsDataUrl(TempFile, 1, false);
                    ImageMgt.FileIsImage(TempFile) or PdfMgt.FileIsPDF(TempFile):
                        ImageDataUrl := TempFile.GetContentAsDataUrl();
                    else
                        // TODO KVS DC
                        /*
                        DocAttachMgt.DownloadAttachmentFiles(TempFile, DocumentToDisplay);

                        if WebClientMgt.IsWebClient() then begin
                            TempFile.Name := DocumentToDisplay.GetDocFileDescription + '.' + DocumentToDisplay."File Extension";
                            TempFile.Open;
                        end;
                        */
                        ;
                end;
            end;

        if ImageDataUrl <> '' then
            CaptureAddinLib.BuildSetImageDataCommand(ImageDataUrl, true, CaptureXmlDoc);
    end;

    internal procedure SetSendAllPendingCommands(NewSendAllPendingCommands: Boolean)
    begin
        SendAllPendingCommands := NewSendAllPendingCommands;
    end;

    internal procedure SetDisableCapture(NewDisableCapture: Boolean)
    begin
        DisableCapture := NewDisableCapture;
    end;

    internal procedure SetParentPage(ParentPageID: Text)
    begin
        Evaluate(ParentPage, CopyStr(ParentPageID, 6, StrLen(ParentPageID) - 5));
    end;

    internal procedure ClearImage()
    begin
        CaptureAddinLib.BuildClearImageCommand(CaptureXmlDoc);
        UpdateCurrPageNo(0);
        SendCommand(CaptureXmlDoc);
        CurrPage.Update(false);
    end;

    internal procedure UpdatePage()
    begin
        UpdateImage();
        CaptureAddinLib.BuildCaptureEnabledCommand(false, CaptureXmlDoc);
        SendCommand(CaptureXmlDoc);
        CurrPage.Update(false);
    end;

    local procedure SetDropdownMenu()
    begin
        // TODO KVS DC
        //DocAttachMgt.GetAttachments(Document, TempDoc);
        CaptureAddinLib.BuildSetDropdownOptionValuesCommand(TempDoc, CaptureXmlDoc);
    end;

    internal procedure Reload()
    begin
        SetDropdownMenu();
        UpdateImage();
        SendCommand(CaptureXmlDoc);
    end;

    local procedure OnControlAddInEvent(Index: Integer; Data: Variant)
    var
        XmlLib: Codeunit "CDC Xml Library";
        InXmlDoc: Codeunit "CSC XML Document";
        DocumentElement: Codeunit "CSC XML Node";
    begin
        if Index = 0 then
            HandleSimpleCommand(Data)
        else begin
            CaptureAddinLib.TextToXml(InXmlDoc, Data);
            InXmlDoc.GetDocumentElement(DocumentElement);
            if WebClientMgt.IsWebClient() then
                HandleXmlCommand(XmlLib.GetNodeText(DocumentElement, 'Event'), InXmlDoc)
            else
                HandleXmlCommand(XmlLib.GetNodeText(DocumentElement, 'Command'), InXmlDoc);
        end;
    end;

    internal procedure GetCaptureUIPercentageWidth(PageId: Integer): Decimal
    var
        AddinUserPersonalisation: Record "CDC Addin User Personalisation";
    begin
        IF AddinUserPersonalisation.GET(USERSECURITYID(), PageId) THEN
            EXIT(AddinUserPersonalisation."Add-In Width %");

        EXIT(0);
    end;

    internal procedure GetCaptureUIZoom(PageId: Integer): Decimal
    var
        AddinUserPersonalisation: Record "CDC Addin User Personalisation";
    begin
        IF AddinUserPersonalisation.GET(USERSECURITYID(), PageId) THEN
            EXIT(AddinUserPersonalisation."Add-In Zoom %");

        EXIT(0);
    end;

    internal procedure SetCaptureUIZoom(NewZoom: Decimal; PageId: Integer)
    var
        AddinUserPersonalisation: Record "CDC Addin User Personalisation";
    begin
        IF AddinUserPersonalisation.GET(USERSECURITYID(), PageId) THEN BEGIN
            AddinUserPersonalisation."Add-In Zoom %" := NewZoom;
            AddinUserPersonalisation.MODIFY();
        END ELSE BEGIN
            AddinUserPersonalisation."User SID" := USERSECURITYID();
            AddinUserPersonalisation."Page ID" := PageId;
            AddinUserPersonalisation."Add-In Zoom %" := NewZoom;
            AddinUserPersonalisation.INSERT();
        END;
    end;

    internal procedure SetCaptureUIPercentageWidth(NewWidth: Decimal; PageId: Integer)
    var
        AddinUserPersonalisation: Record "CDC Addin User Personalisation";
    begin
        IF AddinUserPersonalisation.GET(USERSECURITYID(), PageId) THEN BEGIN
            AddinUserPersonalisation."Add-In Width %" := NewWidth;
            AddinUserPersonalisation.MODIFY();
        END ELSE BEGIN
            AddinUserPersonalisation."User SID" := USERSECURITYID();
            AddinUserPersonalisation."Page ID" := PageId;
            AddinUserPersonalisation."Add-In Width %" := NewWidth;
            AddinUserPersonalisation.INSERT();
        END;
    end;

    internal procedure Text2Dec(Text: Text) Dec: Decimal
    begin
        IF Text = '' THEN
            EXIT(0);

        Text := CONVERTSTR(Text, '.', GetDecSep());
        EVALUATE(Dec, Text);
    end;

    internal procedure GetDecSep(): Text[1]
    begin
        EXIT(COPYSTR(FORMAT(1.1), 2, 1));
    end;
}
