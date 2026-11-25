page 50187 "HISX2API Connection Card"
{
    ApplicationArea = All;
    Caption = 'X2API Connection';
    PageType = Card;
    SourceTable = "HISX2API Connection";
    UsageCategory = None;

    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General';

                field("Code"; Rec."Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Unique code for this connection.';
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                    ToolTip = 'Short description of what this connection does.';
                }
                field(Enabled; Rec.Enabled)
                {
                    ApplicationArea = All;
                    ToolTip = 'When disabled this connection is skipped by the job queue but can still be triggered manually.';
                }
            }
            group(Transport)
            {
                Caption = 'Transport';

                field("Base URL"; Rec."Base URL")
                {
                    ApplicationArea = All;
                    ToolTip = 'Full URL of the target API endpoint. Leave empty for same-instance company-to-company transfers.';
                }
                field("Auth Type"; Rec."Auth Type")
                {
                    ApplicationArea = All;
                    ToolTip = 'Authentication method used when calling the target URL.';

                    trigger OnValidate()
                    begin
                        CurrPage.Update(false);
                    end;
                }
                field("Secret Name"; Rec."Secret Name")
                {
                    ApplicationArea = All;
                    ToolTip = 'Key name under which the credential is stored in Isolated Storage.';
                    Visible = Rec."Auth Type" <> Rec."Auth Type"::None;
                }
                field(SecretStored; GetSecretStatus())
                {
                    ApplicationArea = All;
                    Caption = 'Credential Stored';
                    Editable = false;
                    ToolTip = 'Shows whether a credential has been saved in Isolated Storage for the configured Secret Name.';
                    StyleExpr = SecretStatusStyle;
                }
                field("Target Company"; Rec."Target Company")
                {
                    ApplicationArea = All;
                    ToolTip = 'Target company for same-instance transfers. Leave empty when Base URL is set.';
                }
            }
            group(Mapping)
            {
                Caption = 'Mapping';

                field("Source Mapping No."; Rec."Source Mapping No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Mapping used to read data from the source (export side).';
                }
                field("Source Mapping Description"; Rec."Source Mapping Description")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Target Mapping No."; Rec."Target Mapping No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Mapping used to write data to the target (import side).';
                }
                field("Target Mapping Description"; Rec."Target Mapping Description")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
            }
            group(LastRun)
            {
                Caption = 'Last Run';

                field("Last Sync At"; Rec."Last Sync At")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Last Sync Status"; Rec."Last Sync Status")
                {
                    ApplicationArea = All;
                    Editable = false;
                    StyleExpr = LastSyncStatusStyle;
                }
                field("Last Sync Message"; Rec."Last Sync Message")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(RunNow)
            {
                ApplicationArea = All;
                Caption = 'Jetzt synchronisieren';
                Image = ExecuteBatch;
                ToolTip = 'Runs the sync for this connection immediately.';

                trigger OnAction()
                var
                    SyncRunner: Codeunit HISX2APISyncRunner;
                begin
                    SyncRunner.RunSync(Rec."Code");
                    CurrPage.Update(false);
                    Message(SyncDoneMsg, Rec."Last Sync Message");
                end;
            }
            action(SetCredential)
            {
                ApplicationArea = All;
                Caption = 'Zugangsdaten speichern';
                Image = EncryptionKeys;
                ToolTip = 'Stores a token or password in Isolated Storage for this connection.';
                Visible = Rec."Auth Type" <> Rec."Auth Type"::None;

                trigger OnAction()
                var
                    APIClient: Codeunit HISX2APIClient;
                    SecretDialog: Page "HISX2API Secret Dialog";
                    SecretValue: Text;
                begin
                    if Rec."Secret Name" = '' then
                        Error(NoSecretNameErr);
                    SecretDialog.LookupMode(true);
                    if SecretDialog.RunModal() <> Action::LookupOK then
                        exit;
                    SecretValue := SecretDialog.GetSecret();
                    if SecretValue = '' then
                        exit;
                    APIClient.StoreSecret(Rec."Secret Name", SecretValue);
                    CurrPage.Update(false);
                    Message(CredentialSavedMsg);
                end;
            }
            action(DeleteCredential)
            {
                ApplicationArea = All;
                Caption = 'Zugangsdaten löschen';
                Image = Delete;
                ToolTip = 'Removes the stored credential from Isolated Storage.';
                Visible = Rec."Auth Type" <> Rec."Auth Type"::None;

                trigger OnAction()
                var
                    APIClient: Codeunit HISX2APIClient;
                begin
                    if Rec."Secret Name" = '' then
                        exit;
                    if not Confirm(DeleteCredentialQst, false) then
                        exit;
                    APIClient.DeleteSecret(Rec."Secret Name");
                    CurrPage.Update(false);
                end;
            }
            action(ShowLog)
            {
                ApplicationArea = All;
                Caption = 'Log anzeigen';
                Image = Log;
                RunObject = page "HISX2API Log List";
                RunPageLink = "Connection Code" = field("Code");
                ToolTip = 'Shows the execution log for this connection.';
            }
        }
    }

    var
        SecretStatusStyle: Text;
        LastSyncStatusStyle: Text;
        SyncDoneMsg: Label 'Synchronisation abgeschlossen: %1';
        NoSecretNameErr: Label 'Bitte zuerst einen "Secret Name" eintragen.';
        CredentialSavedMsg: Label 'Zugangsdaten wurden gespeichert.';
        DeleteCredentialQst: Label 'Gespeicherte Zugangsdaten wirklich löschen?';

    trigger OnAfterGetRecord()
    begin
        UpdateStyles();
    end;

    local procedure GetSecretStatus(): Text
    var
        APIClient: Codeunit HISX2APIClient;
    begin
        if Rec."Secret Name" = '' then
            exit('–');
        if APIClient.HasSecret(Rec."Secret Name") then
            exit('✓ gespeichert')
        else
            exit('✗ nicht gespeichert');
    end;

    local procedure UpdateStyles()
    var
        APIClient: Codeunit HISX2APIClient;
    begin
        if Rec."Secret Name" <> '' then begin
            if APIClient.HasSecret(Rec."Secret Name") then
                SecretStatusStyle := 'Favorable'
            else
                SecretStatusStyle := 'Unfavorable';
        end else
            SecretStatusStyle := 'Standard';

        case Rec."Last Sync Status" of
            Rec."Last Sync Status"::Success:
                LastSyncStatusStyle := 'Favorable';
            Rec."Last Sync Status"::Error:
                LastSyncStatusStyle := 'Unfavorable';
            else
                LastSyncStatusStyle := 'Standard';
        end;
    end;
}
