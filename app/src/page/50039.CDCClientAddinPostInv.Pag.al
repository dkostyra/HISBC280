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
        ParentPage := 0;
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
            Document.SetRange("Created Doc. Table No.", Database::"Purchase Header");
            Document.SetRange("Created Doc. No.", Rec."Pre-Assigned No.");
            //Document.SetFilter("File Type", '%1|%2', Document."File Type"::OCR, Document."File Type"::XML);
            //Document.SetFilter("Related Document No.", '=%1', '');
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
        NAVAppMgt: Codeunit "CDC NAV App Mgt.";
        TIFFMgt: Codeunit "CDC TIFF Management";
        WebClientMgt: Codeunit "CDC Web Client Management";
        CaptureXmlDoc: Codeunit "CSC XML Document";
        AddInReady: Boolean;
        SendAllPendingCommands: Boolean;
        ShowCaptureWebUI: Boolean;
        AddInPercentageWidth: Decimal;
        AddInPixelWidth, CurrZoom : Decimal;
        CurrentPageNo, ParentPage : Integer;
        PageText: Label ' of %1';
        CaptureUISource: Text;
        CurrentZoomText: Text[30];

    internal procedure ClearImage()
    begin
        CaptureAddinLib.BuildClearImageCommand(CaptureXmlDoc);
        UpdateCurrPageNo(0);
        SendCommand(CaptureXmlDoc);
        CurrPage.Update(false);
    end;

    internal procedure GetCaptureUIPercentageWidth(PageId: Integer): Decimal
    var
        AddinUserPersonalisation: Record "CDC Addin User Personalisation";
    begin
        if AddinUserPersonalisation.Get(UserSecurityId(), PageId) then
            exit(AddinUserPersonalisation."Add-In Width %");

        exit(0);
    end;

    internal procedure GetCaptureUIZoom(PageId: Integer): Decimal
    var
        AddinUserPersonalisation: Record "CDC Addin User Personalisation";
    begin
        if AddinUserPersonalisation.Get(UserSecurityId(), PageId) then
            exit(AddinUserPersonalisation."Add-In Zoom %");

        exit(0);
    end;

    internal procedure GetDecSep(): Text[1]
    begin
        exit(CopyStr(Format(1.1), 2, 1));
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

    internal procedure HasEmbeddedPdf(var DocumentAttachment: Record "CDC Document"; Doc: Record "CDC Document"): Boolean
    var
        DocumentLoc: Record "CDC Document";
    begin
        if ShowEmbeddedPdfAsDefault(Doc) then begin
            DocumentLoc.SetRange("Document Category Code", XmlAttachmentDocCatCode());
            if Doc.Status = Doc.Status::Registered then begin
                DocumentLoc.SetRange("Created Doc. Table No.", Doc."Created Doc. Table No.");
                DocumentLoc.SetRange("Created Doc. Subtype", Doc."Created Doc. Subtype");
                DocumentLoc.SetRange("Created Doc. No.", Doc."Created Doc. No.");
            end else begin
                DocumentLoc.SetRange("Created Doc. No.", Doc."No.");
                DocumentLoc.SetRange("Created Doc. Table No.", Database::"CDC Document");
            end;

            if DocumentLoc.FindSet() then
                repeat
                    DocumentAttachment.Get(DocumentLoc."No.");
                    if LowerCase(DocumentAttachment."File Extension") = 'pdf' then
                        exit(true);
                until DocumentLoc.Next() = 0;
        end;

        exit(false);
    end;

    internal procedure HasXmlAttachments(DocPar: Record "CDC Document"): Boolean
    var
        DocumentLoc: Record "CDC Document";
    begin
        DocumentLoc.SetRange("File Type", DocumentLoc."File Type"::Miscellaneous);
        DocumentLoc.SetRange("Document Category Code", 'XMLATTACH');
        if DocPar.Status = DocPar.Status::Registered then begin
            DocumentLoc.SetRange("Created Doc. Table No.", DocPar."Created Doc. Table No.");
            DocumentLoc.SetRange("Created Doc. Subtype", DocPar."Created Doc. Subtype");
            DocumentLoc.SetRange("Created Doc. No.", DocPar."Created Doc. No.");
        end else begin
            DocumentLoc.SetRange("Created Doc. Table No.", Database::"CDC Document");
            DocumentLoc.SetRange("Created Doc. No.", DocPar."No.");
        end;

        if not DocumentLoc.IsEmpty then
            exit(true);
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

    internal procedure SetCaptureUIPercentageWidth(NewWidth: Decimal; PageId: Integer)
    var
        AddinUserPersonalisation: Record "CDC Addin User Personalisation";
    begin
        if AddinUserPersonalisation.Get(UserSecurityId(), PageId) then begin
            AddinUserPersonalisation."Add-In Width %" := NewWidth;
            AddinUserPersonalisation.Modify();
        end else begin
            AddinUserPersonalisation."User SID" := UserSecurityId();
            AddinUserPersonalisation."Page ID" := PageId;
            AddinUserPersonalisation."Add-In Width %" := NewWidth;
            AddinUserPersonalisation.Insert();
        end;
    end;

    internal procedure SetCaptureUIZoom(NewZoom: Decimal; PageId: Integer)
    var
        AddinUserPersonalisation: Record "CDC Addin User Personalisation";
    begin
        if AddinUserPersonalisation.Get(UserSecurityId(), PageId) then begin
            AddinUserPersonalisation."Add-In Zoom %" := NewZoom;
            AddinUserPersonalisation.Modify();
        end else begin
            AddinUserPersonalisation."User SID" := UserSecurityId();
            AddinUserPersonalisation."Page ID" := PageId;
            AddinUserPersonalisation."Add-In Zoom %" := NewZoom;
            AddinUserPersonalisation.Insert();
        end;
    end;

    internal procedure ShowEmbeddedPdfAsDefault(DocumentPar: Record "CDC Document"): Boolean
    var
        Template: Record "CDC Template";
    begin
        if Template.Get(DocumentPar."Template No.") then
            if Template."Show Embedded PDF as Default" then
                if HasXmlAttachments(DocumentPar) then
                    exit(true);

        exit(false);
    end;

    internal procedure Text2Dec(Text: Text) Dec: Decimal
    begin
        if Text = '' then
            exit(0);

        Text := ConvertStr(Text, '.', GetDecSep());
        Evaluate(Dec, Text);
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

    internal procedure UpdateImage()
    var
        DocumentAttachment: Record "CDC Document";
        "Page": Record "CDC Document Page";
        TempFile: Record "CDC Temp File" temporary;
        HasImage: Boolean;
        FileName: Text[1024];
    begin
        if Document."No." = '' then
            if not WebClientMgt.IsWebClient() then
                CaptureAddinLib.BuildSetImageCommand(FileName, true, CaptureXmlDoc);
        //if Document."File Type" <> Document."File Type"::XML then // see below, this is a new line

        //TODO HIS Document Capture Event beantragen
        if Document."File Type" = Document."File Type"::XML then
            if HasEmbeddedPdf(DocumentAttachment, Document) then begin
                HasImage := DocumentAttachment.GetVisualFile(TempFile);
                CaptureAddinLib.BuildSetSelectedValueInDropdownCommand(CaptureXmlDoc, DocumentAttachment."No.");
            end else
                HasImage := Document.GetVisualFile(TempFile)

        else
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

    internal procedure UpdatePage()
    begin
        UpdateImage();
        CaptureAddinLib.BuildCaptureEnabledCommand(false, CaptureXmlDoc);
        SendCommand(CaptureXmlDoc);
        CurrPage.Update(false);
    end;

    internal procedure XmlAttachmentDocCatCode(): Code[10]
    begin
        exit('XMLATTACH');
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

    local procedure SetDropdownMenu()
    begin
        // TODO KVS DC
        //DocAttachMgt.GetAttachments(Document, TempDoc);
        CaptureAddinLib.BuildSetDropdownOptionValuesCommand(TempDoc, CaptureXmlDoc);
    end;
}
