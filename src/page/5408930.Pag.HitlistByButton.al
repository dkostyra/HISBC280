page 5408930 HISHitlistByButton
{
    // ------------------------------------------------------------------------------
    // Henrichsen AG
    // Module : ECMBridge ()
    // ------------------------------------------------------------------------------
    // Page for HitlistByButton
    // ------------------------------------------------------------------------------
    // Dev       Name
    // ------------------------------------------------------------------------------
    // HAG/sr    Stefan Reck
    // HAG/kh    Klaus Haslach
    // HAG/mf    Michael Feise
    // ------------------------------------------------------------------------------
    // No.       Date        Dev     ToDo        Description
    // ------------------------------------------------------------------------------
    // 000       2012-12-17  HAG/sr              Create page HitlistByButton
    // 001       2014-05-20  HAG/kh              Implementing Document Filter
    // 002       2015-05-28  HAG/mf              Erase E-Mail-Attachments failed handling
    // 003       2015-08-27  HAG/kh              Implementing new Hitlist AddIn
    // 004       2016-06-08  HAG/kh              NAV2016: AddInReady-Event not handled, Work-Around
    // 005       2016-10-13  HAG/kh              Implement Client Session
    // 
    // ---------------------------------------------------------------
    // KUMAVISION AG
    // Module : KUMAVISION
    // ---------------------------------------------------------------
    // Dev Name
    // ---------------------------------------------------------------
    // kha Klaus Haslach
    // ---------------------------------------------------------------
    // No. Date        Dev  ToDo         Description
    // ---------------------------------------------------------------
    // 001 2017-08-23  kha
    // 002 2018-06-29  kha  J987         add Fieldmapping No to GetDynamicFilter call
    // 003 2023-03-10  mfe               For global search, set DocumentFilter to documentdate=WORKDATE, if DocumentFilter is ""

    Caption = 'ECM Documents';
    PageType = NavigatePage;
    PromotedActionCategories = 'New,Process,Report,Filter,Document,Export';
    ShowFilter = false;
    SourceTable = "ECMBridge Setup";

    layout
    {
        area(content)
        {
            usercontrol(NavBridgeAddin; "EcmBridge4Nav.AddIn.Hitlist")
            {

                trigger AddInReady(sender: Variant; e: DotNet EventArgs)
                begin
                    EcmBridgeAddinInitialized := true;
                    //005.HAG/kh start
                    CurrPage.NavBridgeAddin.ClientSession := SessionManager.CreateSession();
                    //005.HAG/kh end

                    if isFirst and (not isInitialized) then
                        QueryAction;
                    isFirst := false;
                    CompactViewVisible := not CurrPage.NavBridgeAddin.ShowFilePanel;
                    CompactViewVisible2 := CurrPage.NavBridgeAddin.ShowFilePanel;
                    FileListOnLeft := not CurrPage.NavBridgeAddin.FilePanelDockedLeft;
                    FileListOnRight := CurrPage.NavBridgeAddin.FilePanelDockedLeft;
                    GroupingViewVisible := not CurrPage.NavBridgeAddin.ShowGroupPanel;
                    GroupingViewVisible2 := CurrPage.NavBridgeAddin.ShowGroupPanel;
                    if isInitialized then begin
                        QueryParamsAction;
                        CurrPage.NavBridgeAddin.ShowSelectColumn := true;
                    end;
                    isInitialized := false;
                end;
            }
        }
    }

    actions
    {
        area(processing)
        {
            action("Refresh List")
            {
                Caption = 'Refresh List';
                Image = Reuse;
                Promoted = true;
                PromotedCategory = Category5;
                PromotedIsBig = true;

                trigger OnAction()
                begin
                    QueryAction;
                    EcmBridgeAddinInitialized := true;
                end;
            }
            group("&Document Filter")
            {
                Caption = '&Document Filter';
                Image = "Filter";
                action("Set Document Filter")
                {
                    Caption = 'Set Document Filter';
                    Image = "Filter";
                    Promoted = true;
                    PromotedCategory = Category4;
                    PromotedIsBig = true;

                    trigger OnAction()
                    var
                        [RunOnClient]
                        ParamBuilderLoc: DotNet ParameterBuilder;
                        RetValCancel: Label '''<?xml version="1.0"?>
                               <data xmlns:xsd="http://www.w3.org/2001/XMLSchema" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" expandLevel="0">
                                 <fields />
                                 <properties />
                                 <sortItems />
                               </data>''';
                    begin
                        //KVS002.kha start
                        if FieldMapNo = 0 then
                            FieldMapNo := ECMBridge.GetDefaultFieldmapNo(1, TableNames);
                        DocumentFilter := ECMBridge.GetDynamicFilter(DocumentFilter, FieldMapNo);
                        // start KVSxxx.mfe
                        if DocumentFilter = '' then begin
                            ParamBuilderLoc := ParamBuilderLoc.ParameterBuilder;
                            ParamBuilderLoc.AddField('BelegDatum', Format(WorkDate), false, false, 10000, false, 'String');
                            DocumentFilter := ParamBuilderLoc.GetParameterString;
                        end;
                        // stop KVSxxx.mfe
                        QueryAction();
                        //KVS002.kha stop
                    end;
                }
                action("Select Document Filter")
                {
                    Caption = 'Select Document Filter';
                    Enabled = false;
                    Image = SelectEntries;
                    Visible = false;

                    trigger OnAction()
                    var
                        FilterList: Page "ECMBridge Filter List";
                        [RunOnClient]
                        ParamBuilderLoc: DotNet ParameterBuilder;
                    begin
                        DocumentFilter := ECMBridge.GetDocumentFilter;

                        // start KVSxxx.mfe
                        if DocumentFilter = '' then begin
                            ParamBuilderLoc := ParamBuilderLoc.ParameterBuilder;
                            ParamBuilderLoc.AddField('BelegDatum', Format(WorkDate), false, false, 10000, false, 'String');
                            DocumentFilter := ParamBuilderLoc.GetParameterString;
                        end;
                        // stop KVSxxx.mfe
                        QueryAction();
                    end;
                }
                action("Modify Document Filter")
                {
                    Caption = 'Modify Document Filter';
                    Enabled = false;
                    Image = EditFilter;
                    Visible = false;

                    trigger OnAction()
                    var
                        FilterListLoc: Page "ECMBridge Filter List";
                    begin
                        FilterListLoc.SetUser;
                        FilterListLoc.RunModal;
                    end;
                }
                action("Reset Document Filter")
                {
                    Caption = 'Reset Document Filter';
                    Image = Delete;

                    trigger OnAction()
                    var
                        [RunOnClient]
                        ParamBuilderLoc: DotNet ParameterBuilder;
                    begin


                        // start KVSxxx.mfe
                        // DocumentFilter := '';
                        ParamBuilderLoc := ParamBuilderLoc.ParameterBuilder;
                        ParamBuilderLoc.AddField('BelegDatum', Format(WorkDate), false, false, 10000, false, 'String');
                        DocumentFilter := ParamBuilderLoc.GetParameterString;
                        // stop KVSxxx.mfe
                        QueryAction;
                    end;
                }
            }
            group("Do&kument")
            {
                Caption = 'Do&kument';
                Image = Document;
                action("Edit Document")
                {
                    Caption = 'Edit Document';
                    Image = EditAttachment;
                    Promoted = true;
                    PromotedCategory = Category5;
                    PromotedIsBig = true;

                    trigger OnAction()
                    var
                        [RunOnClient]
                        selectedDocsLoc: DotNet Array;
                        EditDocumentLoc: Page "Edit Document";
                        text001: Label 'Please select exactly one document to edit';
                    begin
                        //003.HAG/kh, start
                        selectedDocsLoc := CurrPage.NavBridgeAddin.SelectedDocuments;
                        if selectedDocsLoc.Length <> 1 then begin
                            Message(text001);
                        end else begin
                            Clear(EditDocumentLoc);
                            EditDocumentLoc.InitECMBridge(selectedDocsLoc.GetValue(0));
                            EditDocumentLoc.RunModal;
                        end;
                        //003.HAG/kh, end
                    end;
                }
                action("Archive Files")
                {
                    Caption = 'Archive Files';
                    Image = Archive;
                    Promoted = true;
                    PromotedCategory = Category5;
                    PromotedIsBig = true;

                    trigger OnAction()
                    var
                        ArchivingByButtonLoc: Page ArchivingByFileplan;
                        RecRefLoc: RecordRef;
                    begin
                        //004.HAG/mf start
                        RecRefLoc.Open(ECMBridge.GetTableID(TableNames));
                        RecRefLoc.SetPosition(RecPosition);

                        Clear(ArchivingByButtonLoc);
                        ArchivingByButtonLoc.InitECMBridge(RecRefLoc.Name, RecRefLoc.GetPosition(false), '', Categories, 0);
                        ArchivingByButtonLoc.RunModal;
                        //004.HAG/mf end
                    end;
                }
                action("Remove Documents")
                {
                    Caption = 'Remove Documents';
                    Image = DeleteExpiredComponents;

                    trigger OnAction()
                    begin
                        if not Confirm(Text0001, true) then
                            exit;
                        CurrPage.NavBridgeAddin.DeleteSelectedDocuments;
                    end;
                }
            }
            group("&Export")
            {
                Caption = '&Export';
                Image = ExportFile;
                action("Create Email")
                {
                    Caption = 'Create Email';
                    Image = Email;
                    Promoted = true;
                    PromotedCategory = Category6;
                    PromotedIsBig = true;

                    trigger OnAction()
                    var
                        EMailLoc: Codeunit "ECMBridge Mail";
                        [RunOnClient]
                        FilesLoc: DotNet Array;
                        i: Integer;
                        AttachFilenamesLoc: array[100] of Text;
                    begin
                        //003.HAG/kh, start
                        //FilesLoc := CurrPage.ECMBridgeAddin.SaveAttachmentsToDisc;
                        FilesLoc := CurrPage.NavBridgeAddin.SaveAttachmentsToEmail;
                        //003.HAG/kh, end
                        FilesLoc := CurrPage.NavBridgeAddin.SaveAttachmentsToEmail;
                        if FilesLoc.Length > 0 then
                            for i := 0 to FilesLoc.Length - 1 do
                                AttachFilenamesLoc[i + 1] := FilesLoc.GetValue(i);
                        EMailLoc.NewMessage('', '', '', '', AttachFilenamesLoc, true);
                        //002.HAG/mf start
                        for i := 0 to FilesLoc.Length - 1 do
                            if Exists(FilesLoc.GetValue(i)) then
                                if Erase(FilesLoc.GetValue(i)) then;
                        // ERROR(Text0002,FilesLoc.GetValue(i));
                        //002.HAG/mf end
                    end;
                }
                action("Save Attachments")
                {
                    Caption = 'Save Attachments';
                    Image = Save;
                    Promoted = true;
                    PromotedCategory = Category6;
                    PromotedIsBig = true;

                    trigger OnAction()
                    var
                        EMailLoc: Codeunit "ECMBridge Mail";
                        [RunOnClient]
                        FilesLoc: DotNet Array;
                        i: Integer;
                        AttachFilenamesLoc: array[100] of Text;
                    begin
                        //003.HAG/kh, start
                        FilesLoc := CurrPage.NavBridgeAddin.SaveAttachmentsToDisc;
                        //003.HAG/kh, end
                    end;
                }
            }
            group("F&unctions")
            {
                Caption = 'F&unctions';
                Image = "Action";
                action("Show File List")
                {
                    Caption = 'Show File List';
                    Visible = CompactViewVisible;

                    trigger OnAction()
                    begin
                        //003.HAG/kh start
                        CurrPage.NavBridgeAddin.ShowFilePanel := true;
                        CompactViewVisible := false;
                        CompactViewVisible2 := true;
                        CurrPage.Update;
                        //003.HAG/kh end
                    end;
                }
                action("Hide File List")
                {
                    Caption = 'Hide File List';
                    Visible = CompactViewVisible2;

                    trigger OnAction()
                    begin
                        //003.HAG/kh start
                        CurrPage.NavBridgeAddin.ShowFilePanel := false;
                        CompactViewVisible := true;
                        CompactViewVisible2 := false;
                        CurrPage.Update;
                        //003.HAG/kh end
                    end;
                }
                action("File List on left Side")
                {
                    Caption = 'File List on left Side';
                    Visible = FileListOnLeft;

                    trigger OnAction()
                    begin
                        //003.HAG/kh start
                        CurrPage.NavBridgeAddin.FilePanelDockedLeft := true;
                        FileListOnLeft := false;
                        FileListOnRight := true;
                        CurrPage.Update;
                        //003.HAG/kh end
                    end;
                }
                action("File List on right Side")
                {
                    Caption = 'File List on right Side';
                    Visible = FileListOnRight;

                    trigger OnAction()
                    begin
                        //003.HAG/kh start
                        CurrPage.NavBridgeAddin.FilePanelDockedLeft := false;
                        FileListOnLeft := true;
                        FileListOnRight := false;
                        CurrPage.Update;
                        //003.HAG/kh end
                    end;
                }
                action("Grouping Pane")
                {
                    Caption = 'Grouping Pane';
                    Visible = GroupingViewVisible;

                    trigger OnAction()
                    begin
                        //CurrPage.NavBridgeAddin.ShowGroupPanel := NOT CurrPage.NavBridgeAddin.ShowGroupPanel;
                        CurrPage.NavBridgeAddin.ShowGroupPanel := true;
                        GroupingViewVisible := false;
                        GroupingViewVisible2 := true;
                        CurrPage.Update;
                    end;
                }
                action("Hide Grouping Pane")
                {
                    Caption = 'Hide Grouping Pane';
                    Visible = GroupingViewVisible2;

                    trigger OnAction()
                    begin
                        //CurrPage.NavBridgeAddin.ShowGroupPanel := NOT CurrPage.NavBridgeAddin.ShowGroupPanel;
                        CurrPage.NavBridgeAddin.ShowGroupPanel := false;
                        GroupingViewVisible := true;
                        GroupingViewVisible2 := false;
                        CurrPage.Update;
                    end;
                }
                action("Document Selection")
                {
                    Caption = 'Document Selection';
                    Visible = false;

                    trigger OnAction()
                    begin
                        CurrPage.NavBridgeAddin.ShowSelectColumn := not CurrPage.NavBridgeAddin.ShowSelectColumn;
                    end;
                }
            }
            group("&Settings")
            {
                Caption = '&Settings';
                Image = Setup;
                action("Save current Settings")
                {
                    Caption = 'Save current Settings';

                    trigger OnAction()
                    begin
                        CurrPage.NavBridgeAddin.SaveSettings;
                        CurrPage.Update;
                    end;
                }
                action("Reset Settings")
                {
                    Caption = 'Reset Settings';

                    trigger OnAction()
                    begin
                        CurrPage.NavBridgeAddin.ResetSettings;
                        CurrPage.Update;
                    end;
                }
            }
        }
    }

    trigger OnAfterGetRecord()
    begin
        // 004+
        // IF UpdateHitlist THEN
        if (UpdateHitlist = true) or (TableNames = '') then
            QueryAction;
        // 004-
    end;

    trigger OnClosePage()
    begin
        // KVS001.kha start
        SelectedDocsArray := CurrPage.NavBridgeAddin.SelectedDocuments;
        //IF (EcmBridgeAddinInitialized = TRUE) AND  (TableNames = '') THEN BEGIN
        if (EcmBridgeAddinInitialized = true) and (TableNames = '') and (JobNo <> 0) then begin
            ECMBridge.SetLinkedDocs(JobNo, SelectedDocsArray);
        end;
        // KVS001.kha stop
    end;

    trigger OnInit()
    begin
        isFirst := true;
    end;

    trigger OnOpenPage()
    var
        [RunOnClient]
        ParamBuilderLoc: DotNet ParameterBuilder;
    begin
        ECMBridge.SendCompany;
        CompactViewVisible2 := true;
        GroupingViewVisible2 := true;
        // start KVS003.mfe
        if FieldMapNo = 0 then
            FieldMapNo := ECMBridge.GetDefaultFieldmapNo(1, TableNames);
        DocumentFilter := ECMBridge.GetDynamicFilter(DocumentFilter, FieldMapNo);
        if DocumentFilter = '' then begin
            ParamBuilderLoc := ParamBuilderLoc.ParameterBuilder;
            ParamBuilderLoc.AddField('BelegDatum', Format(WorkDate), false, false, 10000, false, 'String');
            DocumentFilter := ParamBuilderLoc.GetParameterString;
        end;
        // stop KVS003.mfe
    end;

    var
        TableNames: Text[250];
        RecPosition: Text[1024];
        BridgeAddin: Boolean;
        CompactViewVisible: Boolean;
        CompactViewVisible2: Boolean;
        GroupingViewVisible: Boolean;
        GroupingViewVisible2: Boolean;
        isFirst: Boolean;
        Categories: Text[1024];
        QueryParams: Text;
        JobNo: Integer;
        isInitialized: Boolean;
        ECMBridge: Codeunit ECMBridge;
        FieldMapNo: Integer;
        ContextId: Text;
        DocumentFilter: Text;
        Text0001: Label 'Please confirm all marked documents to be deleted';
        EcmBridgeAddinInitialized: Boolean;
        Text0002: Label 'Cannot remove temporary file %1';
        FileListOnLeft: Boolean;
        FileListOnRight: Boolean;
        UpdateHitlist: Boolean;
        SessionManager: Codeunit "ECMBridge Session Management";
        [RunOnClient]
        SelectedDocsArray: DotNet Array;

    [Scope('Internal')]
    procedure InitECMBridge(TableNamePar: Text[250]; RecPositionPar: Text[1024]; FieldMapNoPar: Integer)
    begin
        TableNames := TableNamePar;
        RecPosition := RecPositionPar;
        FieldMapNo := FieldMapNoPar;
    end;

    [Scope('Internal')]
    procedure QueryAction()
    var
        RecRefLoc: RecordRef;
        ReturnValueLoc: Text;
        [RunOnClient]
        ParamBuilderLoc: DotNet ParameterBuilder;
    begin
        // 004+
        if TableNames = '' then begin
            CompactViewVisible := not CurrPage.NavBridgeAddin.ShowFilePanel;
            CompactViewVisible2 := CurrPage.NavBridgeAddin.ShowFilePanel;
            FileListOnLeft := not CurrPage.NavBridgeAddin.FilePanelDockedLeft;
            FileListOnRight := CurrPage.NavBridgeAddin.FilePanelDockedLeft;
            GroupingViewVisible := not CurrPage.NavBridgeAddin.ShowGroupPanel;
            GroupingViewVisible2 := CurrPage.NavBridgeAddin.ShowGroupPanel;
            QueryParamsAction;
            CurrPage.NavBridgeAddin.ShowSelectColumn := true;
            exit;
        end;
        /*
        IF TableNames = '' THEN BEGIN
          QueryParamsAction;
          EXIT;
        END;
        */
        // 004-

        RecRefLoc.Open(ECMBridge.GetTableID(TableNames));
        RecRefLoc.SetPosition(RecPosition);
        if RecRefLoc.Get(RecRefLoc.RecordId) then begin
            if FieldMapNo = 0 then
                ReturnValueLoc := ECMBridge.PerformDefaultMapping(1, RecRefLoc.Name, RecRefLoc.GetPosition(false))
            else
                ReturnValueLoc := ECMBridge.PerformMapping(1, RecRefLoc.Name, RecRefLoc.GetPosition(false), FieldMapNo);
            if DocumentFilter <> '' then begin
                ParamBuilderLoc := ParamBuilderLoc.ParameterBuilder;
                ReturnValueLoc := ParamBuilderLoc.Merge(ReturnValueLoc, DocumentFilter, false);
            end;
            if EcmBridgeAddinInitialized then begin
                CurrPage.NavBridgeAddin.ContextId := ECMBridge.GetContextId(ContextId);
                CurrPage.NavBridgeAddin.Search(ReturnValueLoc);
                CurrPage.Activate;
            end;
            UpdateHitlist := false;
        end;

    end;

    [Scope('Internal')]
    procedure InitECMBridgeQueryParams(QueryParamsPar: Text; JobNoPar: Integer; isInitializedPar: Boolean; ContextIdPar: Text)
    begin
        QueryParams := QueryParamsPar;
        JobNo := JobNoPar;
        isInitialized := isInitializedPar;
        ContextId := ContextIdPar;
    end;

    [Scope('Internal')]
    procedure QueryParamsAction()
    begin
        CurrPage.NavBridgeAddin.Search(QueryParams);
    end;

    [Scope('Internal')]
    procedure GetIdOfFirstSelected(): Text
    begin
        if SelectedDocsArray.Length() = 0 then
            exit('');
        exit(SelectedDocsArray.GetValue(0));
    end;
}

