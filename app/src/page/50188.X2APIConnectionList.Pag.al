page 50188 "HISX2API Connection List"
{
    ApplicationArea = All;
    Caption = 'X2API Connections';
    CardPageId = "HISX2API Connection Card";
    Editable = false;
    PageType = List;
    SourceTable = "HISX2API Connection";
    UsageCategory = Administration;

    layout
    {
        area(Content)
        {
            repeater(Lines)
            {
                field("Code"; Rec."Code")
                {
                    ApplicationArea = All;
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                }
                field(Enabled; Rec.Enabled)
                {
                    ApplicationArea = All;
                }
                field("Source Mapping No."; Rec."Source Mapping No.")
                {
                    ApplicationArea = All;
                }
                field("Target Mapping No."; Rec."Target Mapping No.")
                {
                    ApplicationArea = All;
                }
                field("Target Company"; Rec."Target Company")
                {
                    ApplicationArea = All;
                }
                field("Last Sync At"; Rec."Last Sync At")
                {
                    ApplicationArea = All;
                }
                field("Last Sync Status"; Rec."Last Sync Status")
                {
                    ApplicationArea = All;
                    StyleExpr = LastSyncStatusStyle;
                }
                field("Last Sync Message"; Rec."Last Sync Message")
                {
                    ApplicationArea = All;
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
                ToolTip = 'Runs the sync for the selected connection immediately.';

                trigger OnAction()
                var
                    SyncRunner: Codeunit HISX2APISyncRunner;
                begin
                    SyncRunner.RunSync(Rec."Code");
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
        LastSyncStatusStyle: Text;

    trigger OnAfterGetRecord()
    begin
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
