page 50109 "HISFilePlan Line"
{
    ApplicationArea = All;
    Caption = 'HISFilePlan Line';
    // ToDo : Check if Object still needed
    /*
    // ---------------------------------------------------------------
    // KUMAVISION Projekt KVS HIS
    // ---------------------------------------------------------------
    // Developer
    // ---------------------------------------------------------------
    // Code  Code(HIS) Name
    // ---------------------------------------------------------------
    // MFE   HHX24     Michael Feise
    //
    // ---------------------------------------------------------------
    // No.         Date        Dev       ToDo         Description
    // ---------------------------------------------------------------
    // 000         2022-02-10  MFE       KT1587       Create Page
    // 001         2022-04-12  MFE/HHX24              Check, if defaultmapping for table is configured.
    //
    // 000         2022-07-14  MFE/HHX24              Merged from NAV2016

    Caption = 'Fileplan Line';
    PageType = CardPart;
    PopulateAllFields = true;
    SourceTable = "DMS Fileplan Line Param";

    layout
    {
        area(content)
        {
            usercontrol(DocAddin; "EcmBridge4Nav.AddIn.RecordTree")
            {
                trigger AddInReady(sender: Variant; e: DotNet EventArgs)
                begin
                    EcmBridgeAddinInitialized := true;
                end;

                trigger FilesReceived(sender: Variant; category: Text; fileNames: Text)
                var
                    ArchivingByFileplanLoc: Page ArchivingByFileplan;
                begin
                    if CheckDefaultMapping then begin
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
                    //ECMBridgeQueryLoc.RUNMODAL;
                    ECMBridgeQueryLoc.Run;
                    // stop kfw001.mr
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
                    if Initialised then begin
                        CurrPage.DocAddin.CountDocuments := true;
                        CurrPage.DocAddin.Refresh();
                    end;
                end;
            }
        }
    }

    trigger OnAfterGetCurrRecord()
    var
        TextLoc: Text;
    begin
        RecPosition := BuildRecPosition();
        if (RecPosition <> '') and (EcmBridgeActive) then
            if RecPosition <> RecPositionOld then begin
                RecPositionOld := RecPosition;
                Initialised := false;
                ArchiveActionFileplan;
            end;
    end;

    trigger OnClosePage()
    begin
        if EcmBridgeAddinInitialized then
            CurrPage.DocAddin.CleanUp;
    end;

    trigger OnInit()
    begin
        EcmBridgeSetup.Get;
        EcmBridgeActive := EcmBridgeSetup."Archiving Active";
    end;

    trigger OnOpenPage()
    begin
        if not EcmBridgeActive then
            exit;
        ECMBridge.SendCompany;
    end;

    var
        TableNames: Text[250];
        RecPosition: Text[1024];
        ReturnValue: Text;
        ECMBridge: Codeunit HISECMBridge;
        Text50001: Label 'No Default - Mapping for this table available! Please define a Default - Mapping.';
        FieldMapNoQuery: Integer;
        FieldMapNoArc: Integer;
        Initialised: Boolean;
        ContextId: Text;
        EcmBridgeAddinInitialized: Boolean;
        EcmBridgeSetup: Record "ECMBridge Setup";
        SessionManager: Codeunit "ECMBridge Session Management";
        EcmBridgeActive: Boolean;
        __ECM__: Boolean;
        RecPositionOld: Text;
        Text50002: Label 'To create a new document, please drop a file onto recordtree';
        TableIDGlo: Integer;
        ECMManagement: Codeunit "ECM Management";
        FilePlanActive: Boolean;

    internal procedure InitECMBridge(TableNamePar: Text[250]; RecPositionPar: Text[1024]; FieldMapNoQueryPar: Integer; FieldMapNoArcPar: Integer; ForceInit: Boolean; ContextIdPar: Text)
    var
        CategoryLoc: Text[250];
    begin
        if not EcmBridgeActive then
            exit;
        TableNames := TableNamePar;
        FieldMapNoQuery := FieldMapNoQueryPar;
        FieldMapNoArc := FieldMapNoArcPar;
        ContextId := ContextIdPar;
        if ForceInit then
            Initialised := false;
    end;

    internal procedure ArchiveActionFileplan()
    var
        RecRefLoc: RecordRef;
        FieldMappingHeaderLoc: Record "Fieldmapping Header";
        FieldMapNoLoc: Integer;
        FieldMapNoLocString: Text[10];
        [RunOnClient]
        ParameterBuilderLoc: DotNet ParameterBuilder;
        FieldLoc: FieldRef;
    begin
        if not EcmBridgeActive then
            exit;
        // Start KVS001.HHX24
        if not ECMManagement.ECMActive("Table Id", 2) then
            exit;
        // Stop KVS001.HHX24
        RecRefLoc.Open("Table Id");
        RecRefLoc.SetPosition(RecPosition);
        if RecRefLoc.Get(RecRefLoc.RecordId) then begin
            if FieldMapNoQuery = 0 then
                ReturnValue := ECMBridge.PerformDefaultMapping(2, RecRefLoc.Name, RecRefLoc.GetPosition(false))
            else
                ReturnValue := ECMBridge.PerformMapping(2, RecRefLoc.Name, RecRefLoc.GetPosition(false), FieldMapNoQuery);
            if EcmBridgeAddinInitialized then begin
                if not Initialised then begin
                    CurrPage.DocAddin.CountDocuments := EcmBridgeSetup."Fileplan Counter";
                    if EcmBridgeSetup."Fileplan Counter" then begin
                        ParameterBuilderLoc := ParameterBuilderLoc.ParameterBuilder;
                        ParameterBuilderLoc.ParseParameterString(ReturnValue);
                        FieldMapNoLocString := ParameterBuilderLoc.GetPropertyByName('FldMappingNo');
                        Evaluate(FieldMapNoLoc, FieldMapNoLocString);
                        if FieldMappingHeaderLoc.Get(FieldMapNoLoc) then
                            CurrPage.DocAddin.CountDocuments := FieldMappingHeaderLoc."Fileplan Counter";
                    end;
                    CurrPage.DocAddin.DisassembleEMail := EcmBridgeSetup.DisassembleEMail;
                    CurrPage.DocAddin.ClientSession := SessionManager.CreateSession();
                    CurrPage.DocAddin.SetFilter(ReturnValue);
                    Initialised := true;
                end;
            end;
        end;
    end;

    internal procedure CheckDefaultMapping(): Boolean
    var
        FldMapHeadLoc: Record "Fieldmapping Header";
        TableIDLoc: Integer;
        ArchivingSetupLoc: Record "ECMBridge Setup";
        CategoryLoc: Text[1024];
    begin
        TableIDLoc := ECMBridge.GetTableID(TableNames);

        TableIDGlo := TableIDLoc;

        FldMapHeadLoc.SetRange("Default Mapping", true);
        FldMapHeadLoc.SetRange(Hide, false);
        FldMapHeadLoc.SetRange("Table ID", TableIDLoc);
        FldMapHeadLoc.SetRange("Action Type", FldMapHeadLoc."Action Type"::Archive);
        if not FldMapHeadLoc.FindFirst then
            Error(Text50001, TableIDLoc, FldMapHeadLoc."Action Type"::Archive)
        else
            exit(true);
    end;

    internal procedure IsActive(): Boolean
    begin
        exit(EcmBridgeActive);
    end;

    local procedure BuildRecPosition(): Text
    var
        RecPositionLoc: Text;
        FieldsLoc: DotNet Array;
        FieldStringLoc: DotNet String;
        SeparatorLoc: DotNet String;
        i: Integer;
        j: Integer;
        RecRefLoc: RecordRef;
        KeyRefLoc: KeyRef;
        FieldRefLoc: FieldRef;
        RecRef2Loc: RecordRef;
        FieldRef2Loc: FieldRef;
        ValueLoc: Text;
    begin
        if "Table Id" = 0 then
            exit;
        RecRefLoc.Open("Table Id");
        KeyRefLoc := RecRefLoc.KeyIndex(1);
        RecPositionLoc := '';
        SeparatorLoc := ',';
        FieldStringLoc := Template;
        FieldsLoc := FieldStringLoc.Split(SeparatorLoc.ToCharArray());
        for i := 0 to FieldsLoc.Length - 1 do begin
            if i < KeyRefLoc.FieldCount then begin
                FieldRefLoc := KeyRefLoc.FieldIndex(i + 1);

                RecRef2Loc.GetTable(Rec);
                for j := 10 to 99 do begin
                    if RecRef2Loc.FieldExist(j) then begin
                        FieldRef2Loc := RecRef2Loc.Field(j);
                        if FieldRef2Loc.Name = Format(FieldsLoc.GetValue(i)) then
                            ValueLoc := Format(FieldRef2Loc.Value);
                    end;
                end;

                if i > 0 then
                    RecPositionLoc := RecPositionLoc + ',';
                RecPositionLoc := RecPositionLoc + 'Field' + Format(FieldRefLoc.Number) + '=0(' + ValueLoc + ')';
            end;
        end;

        exit(RecPositionLoc);
    end;
    */
}
