page 5408958 "HISECMBridge Faulted Documents"
{
    // ------------------------------------------------------------------------------
    // Henrichsen AG
    // Module : ECMBridge ()
    // ------------------------------------------------------------------------------
    // Page for HitlistByDefaultCategory
    // ------------------------------------------------------------------------------
    // Dev       Name
    // ------------------------------------------------------------------------------
    // HAG/kh    Klaus Haslach
    // ------------------------------------------------------------------------------
    // No.       Date        Dev     ToDo        Description
    // ------------------------------------------------------------------------------
    // 000       2014-05-20  HAG/kh              Create page ...
    // 003       2015-08-27  HAG/kh              Implementing new Hitlist AddIn
    // 004       2016-10-13  HAG/kh              Implement Client Session

    Caption = 'Faulted DMS-Documents';
    PageType = NavigatePage;
    PromotedActionCategories = 'New,Process,Report,Filter,Document,Export';
    ShowFilter = false;
    SourceTable = "ECMBridge Setup";

    layout
    {
        area(content)
        {
            usercontrol(ECMBridgeAddin; "EcmBridge4Nav.AddIn.Hitlist")
            {

                trigger AddInReady(sender: Variant; e: DotNet EventArgs)
                begin
                    EcmBridgeAddinInitialized := true;
                    QueryAction;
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
                    QueryAction;
                end;
            }
            group("Do&kumente")
            {
                Caption = 'Do&kumente';
                action("Edit Document")
                {
                    Caption = 'Edit Document';
                    Image = EditAttachment;
                    Promoted = true;
                    PromotedCategory = Category5;
                    PromotedIsBig = true;
                    Visible = false;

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
                action("Remove Documents")
                {
                    Caption = 'Remove Documents';
                    Image = DeleteExpiredComponents;
                    Promoted = true;
                    PromotedCategory = Category5;
                    PromotedIsBig = true;
                    Visible = false;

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
                        FilesLoc := CurrPage.ECMBridgeAddin.SaveAttachmentsToEmail;
                        if FilesLoc.Length > 0 then
                            for i := 0 to FilesLoc.Length - 1 do
                                AttachFilenamesLoc[i + 1] := FilesLoc.GetValue(i);
                        EMailLoc.NewMessage('', '', '', '', AttachFilenamesLoc, true);
                        for i := 0 to FilesLoc.Length - 1 do
                            if Exists(FilesLoc.GetValue(i)) then
                                if Erase(FilesLoc.GetValue(i)) then;
                        //003.HAG/kh, end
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
                        CurrPage.ECMBridgeAddin.ShowFilePanel := false;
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
                        CurrPage.ECMBridgeAddin.FilePanelDockedLeft := true;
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
                        CurrPage.ECMBridgeAddin.FilePanelDockedLeft := false;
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
                        //003.HAG/kh end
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
            QueryAction;
        //003.HAG/kh, start
        //UpdateHitlist := TRUE;
        //003.HAG/kh, end
    end;

    trigger OnInit()
    begin
        //003.HAG/kh, start
        UpdateHitlist := true;
        //003.HAG/kh, end
    end;

    trigger OnOpenPage()
    begin
        Get;
        ECMBridge.SendCompany;
        CompactViewVisible2 := true;
        GroupingViewVisible2 := true;
        //003.HAG/kh start
        FileListOnRight := true;
        //003.HAG/kh end
    end;

    var
        TableNames: Text[250];
        RecPosition: Text[1024];
        BridgeAddin: Boolean;
        CompactViewVisible: Boolean;
        CompactViewVisible2: Boolean;
        GroupingViewVisible: Boolean;
        GroupingViewVisible2: Boolean;
        Categories: Text[1024];
        UpdateHitlist: Boolean;
        ECMBridge: Codeunit ECMBridge;
        FieldMapNo: Integer;
        ContextId: Text;
        EcmBridgeAddinInitialized: Boolean;
        FileListOnLeft: Boolean;
        FileListOnRight: Boolean;
        Text0001: Label 'Please confirm all marked documents to be deleted';
        SessionManager: Codeunit "ECMBridge Session Management";

    [Scope('Internal')]
    procedure QueryAction()
    var
        RecRefLoc: RecordRef;
        ReturnValueLoc: Text;
        [RunOnClient]
        ParameterBuilderLoc: DotNet ParameterBuilder;
    begin
        if EcmBridgeAddinInitialized then begin
            ParameterBuilderLoc := ParameterBuilderLoc.ParameterBuilder;
            ParameterBuilderLoc.AddField('$State', 'Faulted', false, false, 1, true, 'String');
            ReturnValueLoc := ParameterBuilderLoc.GetParameterString();
            CurrPage.ECMBridgeAddin.ContextId := ECMBridge.GetContextId(ContextId);
            CurrPage.ECMBridgeAddin.ClientSession := SessionManager.CreateSession();
            CurrPage.ECMBridgeAddin.Search(ReturnValueLoc);
        end;
        UpdateHitlist := false;
    end;
}

