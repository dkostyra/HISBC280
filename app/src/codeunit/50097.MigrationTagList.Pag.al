page 50097 HISMigrationTagList
{
    ApplicationArea = All;
    Caption = 'MigrationTagList';
    PageType = List;
    SourceTable = HISMigrationTags;
    UsageCategory = Administration;
    InsertAllowed = false;

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field(Company; Rec.Company)
                {
                    ApplicationArea = all;
                    Editable = false;
                }
                field(Execute; Rec.Execute)
                {
                    ApplicationArea = all;
                }
                field(FunctionCall; Rec.FunctionCall)
                {
                    ApplicationArea = all;
                    Editable = false;
                    Visible = false;
                }
                field("Output Message"; Rec."Output Message")
                {
                    ApplicationArea = all;
                    Editable = false;
                }
                field(Pending; Rec.Pending)
                {
                    ApplicationArea = all;
                    Editable = false;

                }
                field(Processed; Rec.Processed)
                {
                    ApplicationArea = all;
                    Editable = false;

                }
                field(SystemCreatedAt; Rec.SystemCreatedAt)
                {
                    ApplicationArea = all;
                    Visible = false;
                }
                field(SystemCreatedBy; Rec.SystemCreatedBy)
                {
                    ApplicationArea = all;
                    Visible = false;
                }
                field(SystemId; Rec.SystemId)
                {
                    ApplicationArea = all;
                    Visible = false;
                }
                field(SystemModifiedAt; Rec.SystemModifiedAt)
                {
                    ApplicationArea = all;
                    Visible = false;
                }
                field(SystemModifiedBy; Rec.SystemModifiedBy)
                {
                    ApplicationArea = all;
                    Visible = false;
                }
                field("Tag Name"; Rec."Tag Name")
                {
                    ApplicationArea = all;
                    Editable = false;
                }
                field("Function Name"; Rec.FunctionCall)
                {
                    ApplicationArea = all;
                    Editable = false;
                }
                field("Entry No."; Rec."Entry No.")
                {
                    ApplicationArea = all;
                    Visible = false;
                }
            }
        }
    }
    actions
    {
        area(Processing)
        {
            action(ProcessUpgradeTags)
            {
                Caption = 'Process selected Upgrade Tags';
                Image = Process;
                trigger OnAction()
                var
                    UpgradeMgt: Codeunit HISUpgradeStep2;
                begin
                    UpgradeMgt.PerformUpgradeStep2(false);
                end;
            }
            action(UpdateUpgradeTags)
            {
                Caption = 'Update Upgrade Tags';
                Image = UpdateXML;
                trigger OnAction()
                var
                    UpgradeMgt: Codeunit HISUpgradeStep2;
                begin
                    UpgradeMgt.PerformUpgradeStep2(true);
                end;
            }
            action(SelectAll)
            {
                Caption = 'Select all';
                Image = SelectEntries;
                trigger OnAction()
                begin
                    if not Rec.IsEmpty then
                        Rec.ModifyAll(Execute, true);
                end;
            }
            action(DeSelectAll)
            {
                Caption = 'Deselect all';
                Image = Undo;
                trigger OnAction()
                begin
                    if not Rec.IsEmpty then
                        Rec.ModifyAll(Execute, false);
                end;
            }

        }
        area(Promoted)
        {
            actionref(Process_UpgradeTags; ProcessUpgradeTags) { }
            actionref(Update_UpgradeTags; UpdateUpgradeTags) { }
        }

    }

}
