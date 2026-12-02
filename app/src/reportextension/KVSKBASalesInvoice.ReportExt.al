reportextension 50006 HISKVSKBASalesInvoice extends KVSKBASalesInvoice
{
    dataset
    {
        modify(DocHeader)
        {
            trigger OnBeforePreDataItem()
            var
                SalesSetup: Record "Sales & Receivables Setup";
            begin
                if not HISMasterDocSingleInsteMgt.GetRequestPageInitialized() then begin
                    SalesSetup.Get();
                    if SalesSetup."HISShow Proforma Caption Bool" then
                        HISHideBundleComponents := true;
                end;
                HISMasterDocSingleInsteMgt.SetPrintInvoicedPositionsOnly(HISPrintInvoicedPositionsOnly);
                HISMasterDocSingleInsteMgt.SetShowAdvance(HISShowAdvance);
                HISMasterDocSingleInsteMgt.SetHideBundleComponents(HISHideBundleComponents);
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
                field(HISHideBundleComponents; HISHideBundleComponents)
                {
                    ApplicationArea = All;
                    Caption = 'Hide Bundle Components', Comment = 'Bundlekomponenten ausblenden';
                    ToolTip = ' ', Locked = true;
                    Visible = ShowHideBundleComponents;
                }
                field(HISAlternativeDocCaption; HISAlternativeDocCaption)
                {
                    ApplicationArea = All;
                    Caption = 'Alternative Document Caption', Comment = 'Alternative Belegbezeichnung';
                    ToolTip = ' ', Locked = true;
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
            HISMasterDocSingleInsteMgt.SetRequestPageInitialized(true);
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
        HISMasterDocSingleInsteMgt.SetPrintInvoicedPositionsOnly(false);
        HISMasterDocSingleInsteMgt.SetHideBundleComponents(false);
    end;

    var
        CompanyInformation: Record "Company Information";
        HISMasterDocSingleInsteMgt: Codeunit HISMasterDocSingleInstMgt;
        HISPrintInvoicedPositionsOnly: Boolean;
        HISShowAdvance: Boolean;
        HISShowAdvanceVisible: Boolean;
        HISHideBundleComponents: Boolean;
        ShowHideBundleComponents: Boolean;
        HISAlternativeDocCaption: Text[100];
        PrintInvoicedPositionsOnlyErr: Label 'Option print invoiced positions only cannot be combined with option print zero quantity lines.', Comment = 'Die Option nur abgerechnete Positionen andrucken kann nicht mit der Option Preise mit Menge 0 drucken kombiniert werden.';
}