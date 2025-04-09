reportextension 50006 HISKVSKBASalesInvoice extends KVSKBASalesInvoice
{
    dataset
    {
        modify(DocHeader)
        {
            trigger OnBeforePreDataItem()
            begin
                SingleInstanceMgt.SetPrintInvoicedPositionsOnly(PrintInvoicedPositionsOnly);
            end;
        }
    }

    requestpage
    {
        layout
        {
            addlast(Options)
            {
                field(PrintInvoicedPositionsOnlyField; PrintInvoicedPositionsOnly)
                {
                    ApplicationArea = All;
                    Caption = 'Print invoiced positions only', Comment = 'Nur abgerechnete Positionen andrucken';
                    ToolTip = ' ', Locked = true;
                    Visible = not GlobalShowZeroQuantityLines;

                    trigger OnValidate()
                    begin
                        if GlobalShowZeroQuantityLines and PrintInvoicedPositionsOnly then
                            Error(PrintInvoicedPositionsOnlyErr);
                    end;
                }
            }
        }

        trigger OnClosePage()
        begin
            if GlobalShowZeroQuantityLines and PrintInvoicedPositionsOnly then begin
                PrintInvoicedPositionsOnly := false;
                Error(PrintInvoicedPositionsOnlyErr);
            end;
        end;
    }

    trigger OnPostReport()
    begin
        SingleInstanceMgt.SetPrintInvoicedPositionsOnly(false);
    end;

    var
        SingleInstanceMgt: Codeunit HISMasterDocSingleInstMgt;
        PrintInvoicedPositionsOnly: Boolean;
        PrintInvoicedPositionsOnlyErr: Label 'Option print invoiced positions only cannot be combined with option print zero quantity lines.', Comment = 'Die Option nur abgerechnete Positionen andrucken kann nicht mit der Option Preise mit Menge 0 drucken kombiniert werden.';
}