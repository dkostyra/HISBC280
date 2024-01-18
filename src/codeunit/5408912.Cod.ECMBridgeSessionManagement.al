codeunit 5408912 "ECMBridge Session Management"
{
    // ------------------------------------------------------------------------------
    // Henrichsen AG
    // Module : ECMBridge
    // ------------------------------------------------------------------------------
    // Codeunit to manage ECMBridge client sessions
    // ------------------------------------------------------------------------------
    // Dev       Name
    // ------------------------------------------------------------------------------
    // HAG/kh    Klaus Haslach
    // 
    // ------------------------------------------------------------------------------
    // No.       Date        Dev     ToDo        Description
    // ------------------------------------------------------------------------------
    // 000       2016-10-06  HAG/kh              Create codeunit
    // 
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-11-18  stw     1097         Add function SetPreview, GetPreview
    // 002 2023-02-09  HHX60   HOER46-61    Add function ClearWorkNo, AddWorkNo, GetWorkNo

    SingleInstance = true;

    trigger OnRun()
    begin
    end;

    var
        ClientSessionIdClient: Text;
        ClientSessionIdServer: Text;
        [RunOnClient]
        ClientFactoryClient: DotNet EcmBridgeClientFactory;
        ClientFactoryServer: DotNet EcmBridgeClientFactory;
        _KVSV_: Boolean;
        IsPreview: Boolean;
        WorkNo: Text;

    [Scope('Internal')]
    procedure CreateSession(): Text
    begin
        if ClientSessionIdClient = '' then
            ClientSessionIdClient := ClientFactoryClient.CreateSession();
        exit(ClientSessionIdClient);
    end;

    [Scope('Internal')]
    procedure CloseSession()
    begin
        if ClientSessionIdClient <> '' then
            ClientFactoryClient.CloseSession(ClientSessionIdClient);
        ClientSessionIdClient := '';
    end;

    [Scope('Internal')]
    procedure CreateSessionServer(): Text
    begin
        if ClientSessionIdServer = '' then
            ClientSessionIdServer := ClientFactoryServer.CreateSession();
        exit(ClientSessionIdServer);
    end;

    [Scope('Internal')]
    procedure CloseSessionServer()
    begin
        if ClientSessionIdServer <> '' then
            ClientFactoryServer.CloseSession(ClientSessionIdServer);
        ClientSessionIdServer := '';
    end;

    local procedure _KVSF_()
    begin
    end;

    [Scope('Internal')]
    procedure SetPreview(IsPreviewPar: Boolean)
    begin
        IsPreview := IsPreviewPar;
    end;

    [Scope('Internal')]
    procedure GetPreview(): Boolean
    begin
        exit(IsPreview);
    end;

    [Scope('Internal')]
    procedure AddWorkNo(No: Text[50])
    begin
        if WorkNo <> '' then
            WorkNo += ';';
        WorkNo += No;
    end;

    [Scope('Internal')]
    procedure GetWorkNo(): Text
    begin
        exit(WorkNo);
    end;

    [Scope('Internal')]
    procedure ClearWorkNo()
    begin
        WorkNo := ''
    end;
}

