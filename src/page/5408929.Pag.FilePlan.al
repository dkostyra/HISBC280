page 5408929 HISFilePlan
{
    // ------------------------------------------------------------------------------
    // Henrichsen AG
    // Module : ECMBridge ()
    // ------------------------------------------------------------------------------
    // Page for FilePlan
    // ------------------------------------------------------------------------------
    // Dev       Name
    // ------------------------------------------------------------------------------
    // HAG/sr    Stefan Reck
    // HAG/kh    Klaus Haslach
    // ------------------------------------------------------------------------------
    // No.       Date        Dev     ToDo        Description
    // ------------------------------------------------------------------------------
    // 000       2012-12-17  HAG/sr              Create page for FilePlan
    // 001       2014-01-30  HAG/kh              refreh only if necessary
    // 002       2015-06-08  HAG/kh              Perform CLeanup only if Addin is initialized
    // 003       2015-08-10  HAG/kh              Perform Cleanup only on page close
    // 004       2016-02-16  HAG/kh              CreateDocument Event added
    // 005       2016-10-13  HAG/kh              Implement Client Session
    // 006       2017-03-14  KV/kh               Set Disassemble EMail switch
    // 
    // ---------------------------------------------------------------
    // KUMAVISION AG
    // Module : ECM
    // ---------------------------------------------------------------
    // Dev Name
    // ---------------------------------------------------------------
    // kha Klaus Haslach
    // ---------------------------------------------------------------
    // No. Date        Dev  ToDo         Description
    // ---------------------------------------------------------------
    // 001 2017-08-25  kha  J887         Check Setup-Flag "Archiving Active"
    // 002 2018-03-08  kha               suppress Refresh to avoid collapsing
    // 003 2018-07-02  kha  J988         set counter according to corresponding field in Fieldmapping Header
    // 004 2018-08-29  kha               set ClientSession moved to ArchiveActionFileplan
    // 005 2020-03-04  kha               avoid unforced collapsing (NAV Versionen 110 ff)
    // 
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-11-23  stw     620           Code commented out
    //                         991           Only check for external document number if the appropriate category has been selected
    //                         1594          Add some ECM Logic from KFW

    Caption = 'Fileplan';
    PageType = CardPart;
    SourceTable = "ECMBridge Setup";

    layout
    {
        area(content)
        {
            usercontrol(DocAddin; "EcmBridge4Nav.AddIn.RecordTree")
            {

                trigger AddInReady(sender: Variant; e: DotNet EventArgs)
                begin
                    EcmBridgeAddinInitialized := true;
                    //005.HAG/kh start
                    //ECM004.kha start
                    //CurrPage.DocAddin.ClientSession  := SessionManager.CreateSession();
                    //ECM004.kha end
                    //005.HAG/kh end
                end;

                trigger FilesReceived(sender: Variant; category: Text; fileNames: Text)
                var
                    ArchivingByFileplanLoc: Page ArchivingByFileplan;
                    _KVSLoc_: Boolean;
                    RecRefLoc: RecordRef;
                    FieldRefLoc: FieldRef;
                    DocTypeLoc: Option Quote,"Order",Invoice,"Credit Memo","Blanket Order","Return Order";
                begin
                    if CheckDefaultMapping then begin
                        // START KVS001.stw
                        if TableNames = 'Purchase Header' then begin
                            RecRefLoc.Open(ECMBridge.GetTableID(TableNames));
                            RecRefLoc.SetPosition(RecPosition);
                            if RecRefLoc.Get(RecRefLoc.RecordId) then begin
                                FieldRefLoc := RecRefLoc.Field(1);
                                DocTypeLoc := FieldRefLoc.Value;
                                case
                                  DocTypeLoc of
                                    DocTypeLoc::Invoice:
                                        begin
                                            if category = 'PSA/Einkauf/Einkaufsrechnungen' then begin
                                                FieldRefLoc := RecRefLoc.Field(68);
                                                if Format(FieldRefLoc.Value) = '' then
                                                    Error(C_MissingExtDocNoErr);
                                            end;
                                        end;
                                    DocTypeLoc::"Credit Memo":
                                        begin
                                            if category = 'PSA/Einkauf/Einkaufsgutschriften' then begin
                                                FieldRefLoc := RecRefLoc.Field(69);
                                                if Format(FieldRefLoc.Value) = '' then
                                                    Error(C_MissingExtDocNoErr);
                                            end;
                                        end;
                                end;
                            end;
                        end;
                        // STOP KVS001.stw
                        Clear(ArchivingByFileplanLoc);
                        ArchivingByFileplanLoc.InitECMBridge(TableNames, RecPosition, fileNames, category, FieldMapNoArc);
                        ArchivingByFileplanLoc.RunModal;
                    end;
                end;

                trigger QueryCategory(sender: Variant; category: Text)
                var
                    ECMBridgeQueryLoc: Page HitlistByFileplan;
                begin
                    Clear(ECMBridgeQueryLoc);
                    ECMBridgeQueryLoc.InitECMBridge(TableNames, RecPosition, category, FieldMapNoQuery, ContextId);
                    ECMBridgeQueryLoc.RunModal;
                end;

                trigger CreateDocument(sender: Variant; category: Text)
                var
                    ArchivingByFileplanLoc: Page ArchivingByFileplan;
                begin
                    if CheckDefaultMapping then begin
                        Clear(ArchivingByFileplanLoc);
                        ArchivingByFileplanLoc.InitECMBridge(TableNames, RecPosition, '', category, FieldMapNoArc);
                        ArchivingByFileplanLoc.RunModal;
                    end;
                end;
            }
        }
    }

    actions
    {
        area(processing)
        {
            action(refresh)
            {
                Caption = 'refresh';
                Image = Refresh;

                trigger OnAction()
                begin
                    if Initialised then CurrPage.DocAddin.Refresh;
                end;
            }
            action("count documents")
            {
                Caption = 'count documents';
                Image = NumberSetup;

                trigger OnAction()
                begin
                    //KVS003.kha start
                    if Initialised then begin
                        CurrPage.DocAddin.CountDocuments := true;
                        CurrPage.DocAddin.Refresh();
                    end;
                    //KVS003.kha stop
                end;
            }
        }
    }

    trigger OnAfterGetRecord()
    begin
        //ECM001, start
        //IF RecPosition <> '' THEN
        if (RecPosition <> '') and (EcmBridgeActive) then
            ArchiveActionFileplan;
        //ECM001, stop
    end;

    trigger OnClosePage()
    begin
        if EcmBridgeAddinInitialized then
            CurrPage.DocAddin.CleanUp;
    end;

    trigger OnInit()
    begin
        //ECM001, start
        EcmBridgeSetup.Get;
        EcmBridgeActive := EcmBridgeSetup."Archiving Active";
        //ECM001, stop
    end;

    trigger OnOpenPage()
    begin
        //ECM001, start
        //EcmBridgeSetup.GET;
        if not EcmBridgeActive then
            exit;
        //ECM001, stop
        ECMBridge.SendCompany;
    end;

    var
        TableNames: Text[250];
        RecPosition: Text[1024];
        ReturnValue: Text;
        ECMBridge: Codeunit ECMBridge;
        Text50001: Label 'No Default - Mapping for this table available! Please define a Default - Mapping.';
        FieldMapNoQuery: Integer;
        FieldMapNoArc: Integer;
        Initialised: Boolean;
        ContextId: Text;
        EcmBridgeAddinInitialized: Boolean;
        EcmBridgeSetup: Record "ECMBridge Setup";
        SessionManager: Codeunit "ECMBridge Session Management";
        EcmBridgeActive: Boolean;
        TableNameCurrent: Text;
        RecPositionCurrent: Text;
        _KVSV_: Integer;
        Category: Text;
        C_MissingExtDocNoErr: Label 'No external Document No. has been entered. So, the document cannot be archived to the posted invoice/credit memo. The external document no. must be entered before Drag&Drop.';

    [Scope('Internal')]
    procedure InitECMBridge(TableNamePar: Text[250]; RecPositionPar: Text[1024]; FieldMapNoQueryPar: Integer; FieldMapNoArcPar: Integer; ForceInit: Boolean; ContextIdPar: Text)
    var
        CategoryLoc: Text[250];
    begin
        //ECM001, start
        if not EcmBridgeActive then
            exit;
        //ECM001, stop
        TableNames := TableNamePar;
        RecPosition := RecPositionPar;
        FieldMapNoQuery := FieldMapNoQueryPar;
        FieldMapNoArc := FieldMapNoArcPar;
        ContextId := ContextIdPar;
        // Start ECM005.kha
        //IF ForceInit THEN
        if (ForceInit) and ((TableNamePar <> TableNameCurrent) or (RecPositionPar <> RecPositionCurrent)) then
            Initialised := false;
        // Stop ECM005.kha
    end;

    [Scope('Internal')]
    procedure ArchiveActionFileplan()
    var
        RecRefLoc: RecordRef;
        FieldMappingHeaderLoc: Record "Fieldmapping Header";
        FieldMapNoLoc: Integer;
        FieldMapNoLocString: Text[10];
        [RunOnClient]
        ParameterBuilderLoc: DotNet ParameterBuilder;
    begin
        //ECM001, start
        if not EcmBridgeActive then
            exit;
        //ECM001, stop
        RecRefLoc.Open(ECMBridge.GetTableID(TableNames));
        RecRefLoc.SetPosition(RecPosition);
        if RecRefLoc.Get(RecRefLoc.RecordId) then begin
            if FieldMapNoQuery = 0 then
                ReturnValue := ECMBridge.PerformDefaultMapping(2, RecRefLoc.Name, RecRefLoc.GetPosition(false))
            else
                ReturnValue := ECMBridge.PerformMapping(2, RecRefLoc.Name, RecRefLoc.GetPosition(false), FieldMapNoQuery);
            if EcmBridgeAddinInitialized then begin
                if not Initialised then begin
                    //ECM003.kha start
                    CurrPage.DocAddin.CountDocuments := EcmBridgeSetup."Fileplan Counter";
                    if EcmBridgeSetup."Fileplan Counter" then begin
                        ParameterBuilderLoc := ParameterBuilderLoc.ParameterBuilder;
                        ParameterBuilderLoc.ParseParameterString(ReturnValue);
                        FieldMapNoLocString := ParameterBuilderLoc.GetPropertyByName('FldMappingNo');
                        // START KVS001.stw
                        Category := ParameterBuilderLoc.Category;
                        // STOP KVS001.stw
                        Evaluate(FieldMapNoLoc, FieldMapNoLocString);
                        if FieldMappingHeaderLoc.Get(FieldMapNoLoc) then
                            CurrPage.DocAddin.CountDocuments := FieldMappingHeaderLoc."Fileplan Counter";
                    end;
                    //ECM003.kha stop
                    //006.KV/kh start
                    CurrPage.DocAddin.DisassembleEMail := EcmBridgeSetup.DisassembleEMail;
                    //006.KV/kh end
                    //ECM004.kha start
                    CurrPage.DocAddin.ClientSession := SessionManager.CreateSession();
                    //ECM004.kha end
                    CurrPage.DocAddin.SetFilter(ReturnValue);
                    // Start ECM005.kha
                    TableNameCurrent := TableNames;
                    RecPositionCurrent := RecPosition;
                    // Stop ECM005.kha
                    Initialised := true;
                    //ECM002, start
                    //    END ELSE
                    //      CurrPage.DocAddin.Refresh;
                end;
                //ECM002, stop
                //002.HAG/kh start
                //003.HAG/kh start
                //    CurrPage.DocAddin.CleanUp;
                //003.HAG/kh end
            end;
            //CurrPage.DocAddin.CleanUp;
            //002.HAG/kh end
        end;
    end;

    [Scope('Internal')]
    procedure CheckDefaultMapping(): Boolean
    var
        FldMapHeadLoc: Record "Fieldmapping Header";
        TableIDLoc: Integer;
        ArchivingSetupLoc: Record "ECMBridge Setup";
        CategoryLoc: Text[1024];
    begin
        TableIDLoc := ECMBridge.GetTableID(TableNames);
        FldMapHeadLoc.SetRange("Default Mapping", true);
        FldMapHeadLoc.SetRange(Hide, false);
        FldMapHeadLoc.SetRange("Table ID", TableIDLoc);
        FldMapHeadLoc.SetRange("Action Type", FldMapHeadLoc."Action Type"::Archive);
        if not FldMapHeadLoc.FindFirst then
            Error(Text50001, TableIDLoc, FldMapHeadLoc."Action Type"::Archive)
        else
            exit(true);
    end;

    [Scope('Internal')]
    procedure IsActive(): Boolean
    begin
        //ECM001, start
        exit(EcmBridgeActive);
        //ECM001, stop
    end;
}

