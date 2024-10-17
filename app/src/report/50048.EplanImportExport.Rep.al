report 50048 "HISEplan Import Export"
{
    ApplicationArea = All;
    Caption = 'Eplan Import Export';
    ProcessingOnly = true;
    UsageCategory = None;

    dataset
    {
        dataitem("Integer"; "Integer")
        {
            trigger OnAfterGetRecord()
            begin
                case ImExTypeVar of
                    ImExTypeVar::"Item Import":
                        EPlanMgt.ImportEPlanItemXMLFile(ImExFileNameVar);
                    ImExTypeVar::"Item Export":
                        EPlanMgt.CreateEplanItemXMLFile();
                    ImExTypeVar::"BOM Import":
                        ;
                end;
            end;
        }
    }

    requestpage
    {
        layout
        {
            area(Content)
            {
                field(ImExType; ImExTypeVar)
                {
                    ApplicationArea = All;
                    Caption = 'Import/Export';
                    OptionCaption = 'Item Import,Item Export,BOM Import';
                }
                field(ImExFileName; ImExFileNameVar)
                {
                    ApplicationArea = All;
                    Caption = 'Filename';
                }
            }
        }
    }

    labels { }

    var
        EPlanMgt: Codeunit "HISEPlan Mgt";
        ImExTypeVar: Option "Item Import","Item Export","BOM Import";
        ImExFileNameVar: Text[150];
}
