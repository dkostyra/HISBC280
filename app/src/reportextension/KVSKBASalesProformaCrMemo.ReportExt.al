// ---------------------------------------------------------------
// HÖRMANN INFORMATIONSSYSTEME GmbH
// ---------------------------------------------------------------
// Date        Dev     Ticket      Description
// ---------------------------------------------------------------
// 2026-02-11  AnMa    200169576   Proforma-Gutschrift, neu erstellt

reportextension 50011 HISKVSKBASalesProformaCrMemo extends KVSKBASalesProformaCrMemo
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
