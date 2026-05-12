// ---------------------------------------------------------------
// HÖRMANN INFORMATIONSSYSTEME GmbH
// ---------------------------------------------------------------
// Date        Dev     Ticket      Description
// ---------------------------------------------------------------
// 2026-05-07  AnMa    200182120   Objekt neu erstellt, Druck KTR und Teil-Akt. der Umlagerungszeile
reportextension 50013 HISKVSKBATransferShipment extends KVSKBATransferShipment
{
    dataset
    {
        modify(DocHeader)
        {
            trigger OnBeforePreDataItem()
            begin
                SingleInstanceMgt.SetTransferOrderPrintAddInfoDocLine(PrintInternalOptions);
            end;
        }
    }
    requestpage
    {
        layout
        {
            addlast(Options)
            {
                field(PrintInternalOptions; PrintInternalOptions)
                {
                    ApplicationArea = All;
                    Caption = 'Print Add. Information', Comment = 'Zusätzliche Info drucken';
                    ToolTip = ' ', Locked = true;
                    Visible = true;
                }
            }
        }
    }
    trigger OnPostReport()
    begin
        SingleInstanceMgt.SetTransferOrderPrintAddInfoDocLine(false);
    end;

    var
        SingleInstanceMgt: Codeunit HISMasterDocSingleInstMgt;
        PrintInternalOptions: Boolean;
}
