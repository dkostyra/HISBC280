page 5408932 HISHitlistByFileplan
{
    // ------------------------------------------------------------------------------
    // Henrichsen AG
    // Module : ECMBridge ()
    // ------------------------------------------------------------------------------
    // Page for HitlistByFileplan
    // ------------------------------------------------------------------------------
    // Dev       Name
    // ------------------------------------------------------------------------------
    // HAG/sr    Stefan Reck
    // HAG/kh    Klaus Haslach
    // HAG/mf    Michael Feise
    // ------------------------------------------------------------------------------
    // No.       Date        Dev     ToDo        Description
    // ------------------------------------------------------------------------------
    // 000       2012-12-17  HAG/sr              Create page for HitlistByFileplan
    // 001       2014-05-20  HAG/kh              Implementing Document Filter
    // 002       2015-05-28  HAG/mf              Erase E-Mail-Attachments failure handling
    // 003       2015-08-27  HAG/kh              Implementing new Hitlist AddIn
    // 004       2016-02-08  HAF/mf              Add Button "Archive File"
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
    // 001 2018-06-29  kha  J987         add Fieldmapping No to GetDynamicFilter call

    Caption = 'DMS-Documents Fileplan';
    PageType = NavigatePage;
    PromotedActionCategories = 'New,Process,Report,Filter,Document,Export';
    ShowFilter = true;
    SourceTable = "ECMBridge Filter";

    layout
    {
        area(content)
        {
            usercontrol(ECMBridgeAddin; "EcmBridge4Nav.AddIn.Hitlist")
            {

                trigger AddInReady(sender: Variant; e: DotNet EventArgs)
                begin
                    EcmBridgeAddinInitialized := true;
                    //005.HAG/kh start
                    CurrPage.ECMBridgeAddin.ClientSession := SessionManager.CreateSession();
                    //005.HAG/kh end
                    QueryActionFileplan;
                    CompactViewVisible := not CurrPage.ECMBridgeAddin.ShowFilePanel;
                    CompactViewVisible2 := CurrPage.ECMBridgeAddin.ShowFilePanel;
                    FileListOnLeft := not CurrPage.ECMBridgeAddin.FilePanelDockedLeft;
                    FileListOnRight := CurrPage.ECMBridgeAddin.FilePanelDockedLeft;
                    GroupingViewVisible := not CurrPage.ECMBridgeAddin.ShowGroupPanel;
                    GroupingViewVisible2 := CurrPage.ECMBridgeAddin.ShowGroupPanel;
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
                    QueryActionFileplan;
                end;
            }
            group("&Document filter")
            {
                Caption = '&Document filter';
                Image = "Filter";
                action("Set Document Filter")
                {
                    Caption = 'Set Document Filter';
                    Image = "Filter";
                    Promoted = true;
                    PromotedCategory = Category4;
                    PromotedIsBig = true;

                    trigger OnAction()
                    begin
                        //KVS001.kha start
                        if FieldMapNo = 0 then
                            FieldMapNo := ECMBridge.GetDefaultFieldmapNo(2, TableNames);
                        DocumentFilter := ECMBridge.GetDynamicFilter(DocumentFilter, FieldMapNo);
                        //KVS001.kha stop

                        //003.HAG/kh start
                        //UpdateHitlist := FALSE;
                        //003.HAG/kh end
                        QueryActionFileplan;
                    end;
                }
                action("Select Document Filter")
                {
                    Caption = 'Select Document Filter';
                    Enabled = false;
                    Image = SelectEntries;
                    Promoted = false;
                    //The property 'PromotedCategory' can only be set if the property 'Promoted' is set to 'true'
                    //PromotedCategory = Category4;
                    //The property 'PromotedIsBig' can only be set if the property 'Promoted' is set to 'true'
                    //PromotedIsBig = false;
                    Visible = false;

                    trigger OnAction()
                    var
                        FilterList: Page "ECMBridge Filter List";
                    begin
                        DocumentFilter := ECMBridge.GetDocumentFilter;

                        //003.HAG/kh start
                        //UpdateHitlist := FALSE;
                        //003.HAG/kh end

                        QueryActionFileplan;
                    end;
                }
                action("Modify Document Filter")
                {
                    Caption = 'Modify Document Filter';
                    Enabled = false;
                    Image = EditFilter;
                    Promoted = false;
                    //The property 'PromotedCategory' can only be set if the property 'Promoted' is set to 'true'
                    //PromotedCategory = Category4;
                    //The property 'PromotedIsBig' can only be set if the property 'Promoted' is set to 'true'
                    //PromotedIsBig = false;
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
                    Promoted = false;
                    //The property 'PromotedCategory' can only be set if the property 'Promoted' is set to 'true'
                    //PromotedCategory = Category4;
                    //The property 'PromotedIsBig' can only be set if the property 'Promoted' is set to 'true'
                    //PromotedIsBig = false;

                    trigger OnAction()
                    begin
                        DocumentFilter := '';

                        //003.HAG/kh start
                        //UpdateHitlist := FALSE;
                        //003.HAG/kh end
                        QueryActionFileplan;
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
                        selectedDocsLoc := CurrPage.ECMBridgeAddin.SelectedDocuments;
                        if selectedDocsLoc.Length <> 1 then begin
                            Message(text001);
                        end else begin
                            Clear(EditDocumentLoc);
                            EditDocumentLoc.InitECMBridge(selectedDocsLoc.GetValue(0));
                            EditDocumentLoc.RunModal;
                        end;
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
                        CurrPage.ECMBridgeAddin.DeleteSelectedDocuments;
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
                        FilesLoc := CurrPage.ECMBridgeAddin.SaveAttachmentsToEmail;
                        //003.HAG/kh, end
                        if FilesLoc.Length > 0 then
                            for i := 0 to FilesLoc.Length - 1 do
                                AttachFilenamesLoc[i + 1] := FilesLoc.GetValue(i);
                        EMailLoc.NewMessage('', '', '', '', AttachFilenamesLoc, true);
                        //002.HAG/mf start
                        for i := 0 to FilesLoc.Length - 1 do
                            if Exists(FilesLoc.GetValue(i)) then
                                if Erase(FilesLoc.GetValue(i)) then;
                        // ERROR('Die Datei ''%1'' konnte nicht gel”scht werden.',FilesLoc.GetValue(i));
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
                        FilesLoc := CurrPage.ECMBridgeAddin.SaveAttachmentsToDisc;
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
                        CurrPage.ECMBridgeAddin.ShowFilePanel := true;
                        //003.HAG/kh end
                        CompactViewVisible := false;
                        CompactViewVisible2 := true;
                        CurrPage.Update;

                        //003.HAG/kh start
                        //UpdateHitlist := FALSE;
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
                        CurrPage.ECMBridgeAddin.ShowFilePanel := false;
                        //003.HAG/kh end
                        CompactViewVisible := true;
                        CompactViewVisible2 := false;
                        CurrPage.Update;

                        //003.HAG/kh start
                        //UpdateHitlist := FALSE;
                        //003.HAG/kh end
                    end;
                }
                action("File List on left Side")
                {
                    Caption = 'File List on left Side';
                    Visible = FileListOnLeft;

                    trigger OnAction()
                    begin
                        CurrPage.ECMBridgeAddin.FilePanelDockedLeft := true;
                        FileListOnLeft := false;
                        FileListOnRight := true;
                        CurrPage.Update;
                        //003.HAG/kh start
                        //UpdateHitlist := FALSE;
                        //003.HAG/kh end
                    end;
                }
                action("File List on right Side")
                {
                    Caption = 'File List on right Side';
                    Visible = FileListOnRight;

                    trigger OnAction()
                    begin
                        CurrPage.ECMBridgeAddin.FilePanelDockedLeft := false;
                        FileListOnLeft := true;
                        FileListOnRight := false;
                        CurrPage.Update;
                        //003.HAG/kh start
                        //UpdateHitlist := FALSE;
                        //003.HAG/kh end
                    end;
                }
                action("Grouping Pane")
                {
                    Caption = 'Grouping Pane';
                    Visible = GroupingViewVisible;

                    trigger OnAction()
                    begin
                        CurrPage.ECMBridgeAddin.ShowGroupPanel := true;
                        GroupingViewVisible := false;
                        GroupingViewVisible2 := true;
                        CurrPage.Update;

                        //003.HAG/kh start
                        //UpdateHitlist := FALSE;
                        //003.HAG/kh end
                    end;
                }
                action("Hide Grouping Pane")
                {
                    Caption = 'Hide Grouping Pane';
                    Visible = GroupingViewVisible2;

                    trigger OnAction()
                    begin
                        CurrPage.ECMBridgeAddin.ShowGroupPanel := false;
                        GroupingViewVisible := true;
                        GroupingViewVisible2 := false;
                        CurrPage.Update;

                        //003.HAG/kh start
                        //UpdateHitlist := FALSE;
                        //003.HAG/kh, end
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
                        CurrPage.ECMBridgeAddin.SaveSettings;
                        CurrPage.Update;
                    end;
                }
                action("Reset Settings")
                {
                    Caption = 'Reset Settings';

                    trigger OnAction()
                    begin
                        CurrPage.ECMBridgeAddin.ResetSettings;
                        CurrPage.Update;
                    end;
                }
            }
        }
    }

    trigger OnAfterGetCurrRecord()
    begin
        if UpdateHitlist then
            QueryActionFileplan;
        //003.HAG/kh, start
        //UpdateHitlist := TRUE;
        //003.HAG/kh, end
    end;

    trigger OnAfterGetRecord()
    begin
        //003.HAG/kh, start
        //IF isFirst THEN
        //  isFirst := FALSE;
        //003.HAG/kh, end
    end;

    trigger OnInit()
    begin
        //003.HAG/kh, start
        isFirst := true;
        //003.HAG/kh, end
        UpdateHitlist := true;
    end;

    trigger OnOpenPage()
    begin
        ECMBridge.SendCompany;
        CompactViewVisible2 := true;
        GroupingViewVisible2 := true;
        //003.HAG/kh start
        FileListOnRight := true;
        //003.HAG/kh end
        Clear(DocumentFilter);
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
        UpdateHitlist: Boolean;
        ECMBridge: Codeunit ECMBridge;
        FieldMapNo: Integer;
        Context: Text;
        DocumentFilter: Text;
        Text0001: Label 'Please confirm all marked documents to be deleted';
        EcmBridgeAddinInitialized: Boolean;
        FileListOnLeft: Boolean;
        FileListOnRight: Boolean;
        SessionManager: Codeunit "ECMBridge Session Management";

    [Scope('Internal')]
    procedure InitECMBridge(TableNamePar: Text[250]; RecPositionPar: Text[1024]; CategoryPar: Text[1024]; FieldMapNoPar: Integer; ContextIdPar: Text)
    begin
        TableNames := TableNamePar;
        RecPosition := RecPositionPar;
        Categories := CategoryPar;
        FieldMapNo := FieldMapNoPar;
        Context := ContextIdPar;
    end;

    [Scope('Internal')]
    procedure QueryActionFileplan()
    var
        RecRefLoc: RecordRef;
        ReturnValueLoc: Text;
        [RunOnClient]
        ParamBuilderLoc: DotNet ParameterBuilder;
    begin
        RecRefLoc.Open(ECMBridge.GetTableID(TableNames));
        RecRefLoc.SetPosition(RecPosition);
        if RecRefLoc.Get(RecRefLoc.RecordId) then begin
            if FieldMapNo = 0 then
                ReturnValueLoc := ECMBridge.PerformDefaultMappingAktenplan(2, RecRefLoc.Name, RecRefLoc.GetPosition(false), Categories)
            else
                ReturnValueLoc := ECMBridge.PerformMappingAktenplan(2, RecRefLoc.Name, RecRefLoc.GetPosition(false), FieldMapNo, Categories);
            if DocumentFilter <> '' then begin
                ParamBuilderLoc := ParamBuilderLoc.ParameterBuilder;
                ReturnValueLoc := ParamBuilderLoc.Merge(ReturnValueLoc, DocumentFilter, false);
            end;
            if EcmBridgeAddinInitialized then begin
                CurrPage.ECMBridgeAddin.ContextId := ECMBridge.GetContextId(Context);
                CurrPage.ECMBridgeAddin.Search(ReturnValueLoc);
                CurrPage.Activate;
            end;
        end;
        //003.HAG/kh, Start
        UpdateHitlist := false;
        //003.HAG/kh, end
    end;
}

