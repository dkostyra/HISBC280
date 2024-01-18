codeunit 50052 "HISECM Management"
{
    // ---------------------------------------------------------------
    // KUMAVISION
    // ECMModule
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-12-09  stw     1594         Implemented ECM Back Again
    //                                      (From: General Lib)
    //                         1509         Subscriber OnAfterPostSalesDocAssignCertificateOfAchievement
    // 
    //       HIS.DAKO:  2014-09-25  mr   579          new function ECMActive
    //       HIS.DAKO:  2015-03-02  mr   682          new function ECMIsLicensed
    //       HIS.DAKO:  2015-03-16  mr   682          new function CreateBarcodeFlag
    //       HIS.DAKO:  2015-06-10  gg/hag            new function CreateBarcodeFlagIncDoc
    //       HIS.DAKO:  2015-06-25  jp   682          new function Reindex
    //       HIS.DAKO   2022-03-07                    LicPermission Check removed


    trigger OnRun()
    begin
    end;

    local procedure _ECM_()
    begin
    end;

    [Scope('Internal')]
    procedure ECMActive(TabNoPar: Integer; ActionTypePar: Option Archive,"Query",Category): Boolean
    var
        FilemappingHeaderLoc: Record "Fieldmapping Header";
        ECMSetup: Record "ECMBridge Setup";
    begin
        if not ECMSetup.Get then
            exit(false);

        if not ECMSetup."Archiving Active" then
            exit(false);

        if TabNoPar = 0 then
            exit(false);

        FilemappingHeaderLoc.SetRange("Action Type", ActionTypePar);
        FilemappingHeaderLoc.SetRange("Action Object", FilemappingHeaderLoc."Action Object"::Index);
        FilemappingHeaderLoc.SetRange("Table ID", TabNoPar);
        FilemappingHeaderLoc.SetRange("Default Mapping", true);
        FilemappingHeaderLoc.SetRange(Disabled, false);
        exit(FilemappingHeaderLoc.FindFirst);
    end;

    [Scope('Internal')]
    procedure ECMIsLicensed(): Boolean
    var
        LicensePermissionLoc: Record "License Permission";
        ecmBridgeSetupLoc: Record "ECMBridge Setup";
    begin
        if ecmBridgeSetupLoc.Get then
            exit(ecmBridgeSetupLoc."Archiving Active");

        exit(false);
    end;

    [Scope('Internal')]
    procedure CreateBarcodeFlag(var barcodePar: Text; tablenamePar: Text; positionPar: Text)
    var
        barcodeFlagRecLoc: Record "Barcode flag";
        ecmBridgeLoc: Codeunit ECMBridge;
        barcodeFlagPageLoc: Page "Barcode Flag";
        returnValueLoc: Text;
        [RunOnClient]
        ecmBridgeIndexArchLoc: DotNet IndexArchiving;
        C_KFW001Loc: Label 'Barcode may not be empty';
        C_KFW002Loc: Label 'Barcode flag was created';
        C_KFW004Loc: Label 'There is no connection to the ECMBridge';
        imDialog: Boolean;
    begin
        imDialog := (barcodePar = '');

        if barcodePar = '' then begin
            if barcodeFlagPageLoc.RunModal <> ACTION::OK then begin
                Error(C_KFW001Loc);
            end else begin
                barcodePar := barcodeFlagPageLoc.GetBarcodeFlag;
                if barcodePar = '' then begin
                    Error(C_KFW001Loc);
                end;
            end;
        end;

        if imDialog then begin
            barcodeFlagRecLoc.Init;
            barcodeFlagRecLoc.Barcode := barcodePar;
            barcodeFlagRecLoc.SessionID := SessionId;
            barcodeFlagRecLoc.TableID := ecmBridgeLoc.GetTableID(tablenamePar);
            barcodeFlagRecLoc.Position := positionPar;
            barcodeFlagRecLoc."Creation Date" := Today;
            barcodeFlagRecLoc.Insert;
        end;

        ecmBridgeIndexArchLoc := ecmBridgeIndexArchLoc.IndexArchiving(ecmBridgeLoc.SendCompany);

        if ecmBridgeIndexArchLoc.IsConnected then begin
            returnValueLoc := ecmBridgeLoc.PerformDefaultMapping(0, tablenamePar, positionPar);
            ecmBridgeIndexArchLoc.SetFieldValues(returnValueLoc);
            ecmBridgeIndexArchLoc.Save;
            if imDialog then begin
                Message(C_KFW002Loc);
            end;
        end else begin
            Error(C_KFW004Loc);
        end;
    end;

    [Scope('Internal')]
    procedure CreateBarcodeFlagIncDoc(barcodePar: Text; tablenamePar: Text; positionPar: Text; fieldmapPar: Integer)
    var
        barcodeFlagRecLoc: Record "Barcode flag";
        ecmBridgeLoc: Codeunit ECMBridge;
        barcodeFlagPageLoc: Page "Barcode Flag";
        returnValueLoc: Text;
        [RunOnClient]
        ecmBridgeIndexArchLoc: DotNet IndexArchiving;
        C_KFW001Loc: Label 'Barcode may not be empty';
        C_KFW002Loc: Label 'Barcode flag was created';
        C_KFW004Loc: Label 'There is no connection to the ECMBridge';
        imDialog: Boolean;
    begin
        imDialog := (barcodePar = '');

        if barcodePar = '' then begin
            if barcodeFlagPageLoc.RunModal <> ACTION::OK then begin
                exit;
            end else begin
                barcodePar := barcodeFlagPageLoc.GetBarcodeFlag;
                if barcodePar = '' then begin
                    Error(C_KFW001Loc);
                end;
            end;
        end;

        if imDialog then begin
            barcodeFlagRecLoc.Init;
            barcodeFlagRecLoc.Barcode := barcodePar;
            barcodeFlagRecLoc.SessionID := SessionId;
            barcodeFlagRecLoc.TableID := ecmBridgeLoc.GetTableID(tablenamePar);
            barcodeFlagRecLoc.Position := positionPar;
            barcodeFlagRecLoc."Creation Date" := Today;
            barcodeFlagRecLoc.Insert;
        end;

        ecmBridgeIndexArchLoc := ecmBridgeIndexArchLoc.IndexArchiving(ecmBridgeLoc.SendCompany);

        if ecmBridgeIndexArchLoc.IsConnected then begin
            returnValueLoc := ecmBridgeLoc.PerformMapping(0, tablenamePar, positionPar, fieldmapPar);
            ecmBridgeIndexArchLoc.SetFieldValues(returnValueLoc);
            ecmBridgeIndexArchLoc.Save;
            if imDialog then begin
                Message(C_KFW002Loc);
            end;
        end else begin
            Error(C_KFW004Loc);
        end;
    end;

    [Scope('Internal')]
    procedure CreateBarcodeFlagViaJobQeue(var barcodePar: Text; tablenamePar: Text; positionPar: Text)
    var
        barcodeFlagRecLoc: Record "Barcode flag";
        ecmBridgeLoc: Codeunit ECMBridge;
        barcodeFlagPageLoc: Page "Barcode Flag";
        returnValueLoc: Text;
        ecmBridgeIndexArchLoc: DotNet IndexArchiving;
        C_KFW001Loc: Label 'Barcode may not be empty';
        C_KFW002Loc: Label 'Barcode flag was created';
        C_KFW004Loc: Label 'There is no connection to the ECMBridge';
        imDialog: Boolean;
    begin
        // same as CreateBarcodeFlag
        // Difference: ecmBridgeIndexArchLoc RunOnClient FALSE

        imDialog := (barcodePar = '');

        if barcodePar = '' then begin
            if barcodeFlagPageLoc.RunModal <> ACTION::OK then begin
                Error(C_KFW001Loc);
            end else begin
                barcodePar := barcodeFlagPageLoc.GetBarcodeFlag;
                if barcodePar = '' then begin
                    Error(C_KFW001Loc);
                end;
            end;
        end;

        if imDialog then begin
            barcodeFlagRecLoc.Init;
            barcodeFlagRecLoc.Barcode := barcodePar;
            barcodeFlagRecLoc.SessionID := SessionId;
            barcodeFlagRecLoc.TableID := ecmBridgeLoc.GetTableID(tablenamePar);
            barcodeFlagRecLoc.Position := positionPar;
            barcodeFlagRecLoc."Creation Date" := Today;
            barcodeFlagRecLoc.Insert;
        end;

        ecmBridgeIndexArchLoc := ecmBridgeIndexArchLoc.IndexArchiving(ecmBridgeLoc.SendCompany);
        if ecmBridgeIndexArchLoc.IsConnected then begin
            returnValueLoc := ecmBridgeLoc.PerformDefaultMapping(0, tablenamePar, positionPar);
            ecmBridgeIndexArchLoc.SetFieldValues(returnValueLoc);
            ecmBridgeIndexArchLoc.Save;
            if imDialog then begin
                Message(C_KFW002Loc);
            end;
        end else begin
            Error(C_KFW004Loc);
        end;
    end;

    [Scope('Internal')]
    procedure Reindex(tableNameOldPar: Text; positionOldPar: Text; tableNameNewPar: Text; positionNewPar: Text; FiledMapNoPar: Integer; barcodePar: Text[30]; FieldMapNoPDFPar: Integer; FieldMapNoPDFPar2: Integer)
    var
        parameterLoc: Text;
        ecmBridgeLoc: Codeunit ECMBridge;
        [RunOnClient]
        queryLoc: DotNet Query;
        [RunOnClient]
        parameterBuilderLoc: DotNet ParameterBuilder;
        [RunOnClient]
        parameterBuilder2Loc: DotNet ParameterBuilder;
        parameter2Loc: Text;
    begin
        if barcodePar <> '' then begin
            parameterLoc := ecmBridgeLoc.PerformDefaultMapping(1, tableNameOldPar, positionOldPar);
            parameterBuilderLoc := parameterBuilderLoc.ParameterBuilder;
            parameterBuilderLoc.ParseParameterString(parameterLoc);
            parameterBuilder2Loc := parameterBuilder2Loc.ParameterBuilder;
            parameterBuilder2Loc.AddField('Barcode', barcodePar, true, true, 20000, false, 'String');
            parameter2Loc := parameterBuilder2Loc.GetParameterString;
            parameterLoc := parameterBuilder2Loc.Update(parameterLoc, parameter2Loc, false);
        end else
            parameterLoc := ecmBridgeLoc.PerformMapping(1, tableNameNewPar, positionNewPar, FieldMapNoPDFPar);

        queryLoc := queryLoc.Query(ecmBridgeLoc.SendCompany);
        queryLoc.SetFieldValues(parameterLoc);

        if queryLoc.Search > 0 then begin
            repeat
                if barcodePar <> '' then
                    parameterLoc := ecmBridgeLoc.PerformMapping(0, tableNameNewPar, positionNewPar, FiledMapNoPar)
                else
                    parameterLoc := ecmBridgeLoc.PerformMapping(0, tableNameNewPar, positionNewPar, FieldMapNoPDFPar2);
                queryLoc.SetIndexValues(parameterLoc);
                queryLoc.Update;
            until not queryLoc.Next;
        end;
    end;

    local procedure AssignCertificateOfAchievement(var SalesHeader: Record "Sales Header"; SalesInvHdrNo: Code[20])
    var
        ECMBridgeLoc: Codeunit "ECMBridge Serverside";
        queryLoc: DotNet Query;
        SalesInvHdrLoc: Record "Sales Invoice Header";
        FieldmappingQueryCOALoc: Integer;
        ECMBridgeSetupLoc: Record "ECMBridge Setup";
        parameterLoc: Text;
    begin
        ECMBridgeSetupLoc.Get;

        SalesInvHdrLoc.Reset;
        if SalesInvHdrLoc.Get(SalesInvHdrNo) then begin
            if SalesInvHdrLoc.FindFirst then begin
                SalesInvHdrLoc.SetRange("No.", SalesInvHdrNo);
                if SalesInvHdrLoc.FindFirst then begin
                    // Use Query-Fieldmapping
                    parameterLoc := ECMBridgeLoc.PerformMapping(1, SalesInvHdrLoc.TableName, SalesInvHdrLoc.GetPosition(false), ECMBridgeSetupLoc.FieldMapInvLedgerEntriesQry);
                    ECMBridgeLoc.InitECMBridge;
                    queryLoc := queryLoc.Query(ECMBridgeLoc.GetClientSession);
                    queryLoc.SetFieldValues(parameterLoc);
                    if queryLoc.Search > 0 then begin
                        repeat
                            // reindex with indexfieldmapping
                            parameterLoc := ECMBridgeLoc.PerformMapping(0, SalesInvHdrLoc.TableName, SalesInvHdrLoc.GetPosition(false), ECMBridgeSetupLoc.FieldMapInvLedgerEntries);
                            queryLoc.SetIndexValues(parameterLoc);
                            queryLoc.Update;
                        until not queryLoc.Next;
                    end;
                end;
            end;
        end;
    end;

    [EventSubscriber(ObjectType::Codeunit, 80, 'OnAfterPostSalesDoc', '', false, true)]
    [Scope('Internal')]
    procedure AssignCertificateOfAchievementAfterPostSalesDoc(var SalesHeader: Record "Sales Header"; SalesInvHdrNo: Code[20])
    begin
        // HIS.DAKO++
        if UpperCase(GetActivationStatus) = 'ACTIVATED' then
            // HIS.DAKO--
            AssignCertificateOfAchievement(SalesHeader, SalesInvHdrNo);
    end;

    local procedure GetActivationStatus(): Text[30]
    var
        AboutDC: Codeunit "CDC About Document Capture";
        ContiniaOnlineLicenseMgt: Codeunit "CDC Continia Online Licn. Mgt.";
    begin
        // HIS.DAKO++
        exit(ContiniaOnlineLicenseMgt.GetActivationStatusText(AboutDC.ProductCode));
        // HIS.DAKO--
    end;
}

