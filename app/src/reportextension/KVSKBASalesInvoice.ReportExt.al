reportextension 50006 HISKVSKBASalesInvoice extends KVSKBASalesInvoice
{
    dataset
    {
        modify(DocHeader)
        {
            trigger OnBeforePreDataItem()
            begin
                SingleInstanceMgt.SetPrintInvoicedPositionsOnly(HISPrintInvoicedPositionsOnly);
                SingleInstanceMgt.SetShowAdvance(HISShowAdvance);
            end;
        }
    }

    requestpage
    {
        layout
        {
            addlast(Options)
            {
                field(HISPrintInvoicedPositionsOnlyField; HISPrintInvoicedPositionsOnly)
                {
                    ApplicationArea = All;
                    Caption = 'Print invoiced positions only', Comment = 'Nur abgerechnete Positionen andrucken';
                    ToolTip = ' ', Locked = true;
                    Visible = not GlobalShowZeroQuantityLines;

                    trigger OnValidate()
                    begin
                        if GlobalShowZeroQuantityLines and HISPrintInvoicedPositionsOnly then
                            Error(PrintInvoicedPositionsOnlyErr);
                    end;
                }
                field(HISShowAdvanceField; HISShowAdvance)
                {
                    ApplicationArea = All;
                    Caption = 'Show Advance Entries', Comment = 'Anzahlungsposten anzeigen';
                    ToolTip = ' ', Locked = true;
                    Visible = HISShowAdvanceVisible;
                }
            }
        }

        trigger OnOpenPage()
        begin
            CompanyInformation.GetRecordOnce();
            HISShowAdvanceVisible := CompanyInformation.HISEnableAdvEntriesOnInv;
        end;

        trigger OnClosePage()
        begin
            if GlobalShowZeroQuantityLines and HISPrintInvoicedPositionsOnly then begin
                HISPrintInvoicedPositionsOnly := false;
                Error(PrintInvoicedPositionsOnlyErr);
            end;
        end;
    }

    trigger OnPostReport()
    begin
        SingleInstanceMgt.SetPrintInvoicedPositionsOnly(false);
    end;

    var
        CompanyInformation: Record "Company Information";
        SingleInstanceMgt: Codeunit HISMasterDocSingleInstMgt;
        HISPrintInvoicedPositionsOnly: Boolean;
        HISShowAdvance: Boolean;
        HISShowAdvanceVisible: Boolean;
        PrintInvoicedPositionsOnlyErr: Label 'Option print invoiced positions only cannot be combined with option print zero quantity lines.', Comment = 'Die Option nur abgerechnete Positionen andrucken kann nicht mit der Option Preise mit Menge 0 drucken kombiniert werden.';
}