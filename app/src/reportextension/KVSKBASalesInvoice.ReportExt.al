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
                SingleInstanceMgt.SetHideBundleComponents(HideBundleComponents);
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
                field(HideBundleComponents; HideBundleComponents)
                {
                    ApplicationArea = All;
                    Caption = 'Hide Bundle Components', Comment = 'Bundlekomponenten ausblenden';
                    ToolTip = ' ', Locked = true;
                    Visible = ShowHideBundleComponents;
                }
            }
        }

        trigger OnOpenPage()
        var
            SalesSetup: Record "Sales & Receivables Setup";
        begin
            SalesSetup.Get();
            ShowHideBundleComponents := SalesSetup."HISShow Proforma Caption Bool";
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
        SingleInstanceMgt.SetHideBundleComponents(false);
    end;

    var
        CompanyInformation: Record "Company Information";
        SingleInstanceMgt: Codeunit HISMasterDocSingleInstMgt;
        HISPrintInvoicedPositionsOnly: Boolean;
        HISShowAdvance: Boolean;
        HISShowAdvanceVisible: Boolean;
        HideBundleComponents: Boolean;
        ShowHideBundleComponents: Boolean;
        PrintInvoicedPositionsOnlyErr: Label 'Option print invoiced positions only cannot be combined with option print zero quantity lines.', Comment = 'Die Option nur abgerechnete Positionen andrucken kann nicht mit der Option Preise mit Menge 0 drucken kombiniert werden.';
}