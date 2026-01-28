reportextension 50010 HISKVSKBACreditMemo extends KVSKBASalesCreditMemo
{
    dataset
    {
        modify(DocHeader)
        {
            trigger OnBeforePreDataItem()
            begin
                HISMasterDocSingleInsteMgt.SetAlternativeDocCaption(HISAlternativeDocCaption);
            end;
        }
    }

    requestpage
    {
        layout
        {
            addlast(Options)
            {
                field(HISAlternativeDocCaption; HISAlternativeDocCaption)
                {
                    ApplicationArea = All;
                    Caption = 'Alternative Document Caption', Comment = 'Alternative Belegbezeichnung';
                    ToolTip = ' ', Locked = true;
                }
            }
        }
    }

    var
        HISMasterDocSingleInsteMgt: Codeunit HISMasterDocSingleInstMgt;
        HISAlternativeDocCaption: Text[100];
}