pageextension 50233 HISDMSDocumentStorageSetup extends KVSDMSDocumentStorageSetup
{
    actions
    {
        addlast(Processing)
        {
            group(HISPostMigration)
            {
                Caption = 'Post Migration';
                action(HISUpdateAdvanceTags)
                {
                    Caption = 'Update Advance Tags Current Company';
                    Image = Import;
                    ApplicationArea = All;
                    RunObject = codeunit HISUpdateTagsAdvancePlaningEnt;
                    ToolTip = ' ', Locked = true;
                }
                action(HISUpdateAdvanceTagsAllCompanies)
                {
                    Caption = 'Update Advance Tags All Company';
                    Image = Import;
                    ApplicationArea = All;
                    RunObject = codeunit "HISConvert Advance Tags";
                    ToolTip = ' ', Locked = true;
                }
            }
        }
    }
}
