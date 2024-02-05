report 50048 "HISEplan Import Export"
{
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
                        begin
                        end;
                end;
            end;
        }
    }

    requestpage
    {

        layout
        {
            area(content)
            {
                field(ImExType; ImExType)
                {
                    Caption = 'Import/Export';
                    OptionCaption = 'Item Import,Item Export,BOM Import';
                }
                field(ImExFileName; ImExFileName)
                {
                    Caption = 'Filename';
                }
            }
        }

        actions
        {
        }
    }

    labels
    {
    }

    var
        ImExType: Option "Item Import","Item Export","BOM Import";
        ImExFileName: Text[150];
        Text001: Label 'Please enter a Filename.';
        EPlanMgt: Codeunit "HISEPlan Mgt";
}

