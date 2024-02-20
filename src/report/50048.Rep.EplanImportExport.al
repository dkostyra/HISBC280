report 50048 "HISEplan Import Export"
{
    ApplicationArea = All;
    Caption = 'HISEplan Import Export';
    // HIS
    DefaultLayout = RDLC;
    RDLCLayout = './src/layout/EplanImportExport.rdlc';
    dataset
    {
        dataitem("Integer"; "Integer")
        {
            trigger OnAfterGetRecord()
            begin
                case ImExType of
                    ImExType::"Item Import":
                        EPlanMgt.ImportEPlanItemXMLFile(ImExFileName);
                    ImExType::"Item Export":
                        EPlanMgt.CreateEplanItemXMLFile(ImExFileName);
                    ImExType::"BOM Import":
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
                field(ImExType; ImExType)
                {
                    ApplicationArea = All;
                    Caption = 'Import/Export';
                    OptionCaption = 'Item Import,Item Export,BOM Import';
                }
                field(ImExFileName; ImExFileName)
                {
                    ApplicationArea = All;
                    Caption = 'Filename';
                }
            }
        }
    }

    labels
    {
    }

    var
        EPlanMgt: Codeunit "HISEPlan Mgt";
        ImExType: Option "Item Import","Item Export","BOM Import";
        ImExFileName: Text[150];
}
