page 50097 HISMigrationTagList
{
    /*
    ApplicationArea = All;
    Caption = 'MigrationTagList';
    InsertAllowed = false;
    PageType = List;
    SourceTable = HISMigrationTags;
    UsageCategory = Administration;

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field(Company; Rec.Company)
                {
                    Editable = false;
                }
                field(Execute; Rec.Execute) { }
                field(FunctionCall; Rec.FunctionCall)
                {
                    Editable = false;
                    Visible = false;
                }
                field("Output Message"; Rec."Output Message")
                {
                    Editable = false;
                }
                field(Pending; Rec.Pending)
                {
                    Editable = false;
                }
                field(Processed; Rec.Processed)
                {
                    Editable = false;
                }
                field(SystemCreatedAt; Rec.SystemCreatedAt)
                {
                    Visible = false;
                }
                field(SystemCreatedBy; Rec.SystemCreatedBy)
                {
                    Visible = false;
                }
                field(SystemId; Rec.SystemId)
                {
                    Visible = false;
                }
                field(SystemModifiedAt; Rec.SystemModifiedAt)
                {
                    Visible = false;
                }
                field(SystemModifiedBy; Rec.SystemModifiedBy)
                {
                    Visible = false;
                }
                field("Tag Name"; Rec."Tag Name")
                {
                    Editable = false;
                }
                field("Function Name"; Rec.FunctionCall)
                {
                    Editable = false;
                }
                field("Entry No."; Rec."Entry No.")
                {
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
    */
}
