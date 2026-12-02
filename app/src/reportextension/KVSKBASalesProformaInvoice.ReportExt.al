reportextension 50003 HISKVSKBASalesProformaInvoice extends KVSKBASalesProformainvoice
{
    dataset
    {
        modify(DocHeader)
        {
            trigger OnBeforePreDataItem()
            var
                SalesSetup: Record "Sales & Receivables Setup";
            begin
                if not SingleInstanceMgt.GetRequestPageInitialized() then begin
                    SalesSetup.Get();
                    if SalesSetup."HISShow Proforma Caption Bool" then
                        HideBundleComponents := true;
                end;
                SingleInstanceMgt.SetPrintInvoicedPositionsOnly(PrintInvoicedPositionsOnly);
                SingleInstanceMgt.SetQuantityType(GlobalQuantityType);
                SingleInstanceMgt.SetPrintCustomCaption(PrintStandardCaption);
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
                field(PrintInvoicedPositionsOnlyField; PrintInvoicedPositionsOnly)
                {
                    ApplicationArea = All;
                    Caption = 'Print invoiced positions only', Comment = 'Nur abgerechnete Positionen andrucken';
                    ToolTip = ' ', Locked = true;
                }
                field(PrintStandardCaption; PrintStandardCaption)
                {
                    ApplicationArea = All;
                    Caption = 'Print Standard Caption', Comment = 'Standard Caption andrucken';
                    ToolTip = ' ', Locked = true;
                    Visible = ShowHWSOptionFields;
                }
                field(HideBundleComponents; HideBundleComponents)
                {
                    ApplicationArea = All;
                    Caption = 'Hide Bundle Components', Comment = 'Bundlekomponenten ausblenden';
                    ToolTip = ' ', Locked = true;
                    Visible = ShowHWSOptionFields;
                }
            }
        }

        trigger OnOpenPage()
        var
            SalesSetup: Record "Sales & Receivables Setup";
        begin
            SalesSetup.Get();
            ShowHWSOptionFields := SalesSetup."HISShow Proforma Caption Bool";
            SingleInstanceMgt.SetRequestPageInitialized(true);
        end;
    }

    trigger OnPostReport()
    begin
        SingleInstanceMgt.SetPrintInvoicedPositionsOnly(false);
        SingleInstanceMgt.SetPrintCustomCaption(false);
        SingleInstanceMgt.SetHideBundleComponents(false);
    end;

    var
        SingleInstanceMgt: Codeunit HISMasterDocSingleInstMgt;
        PrintInvoicedPositionsOnly: Boolean;
        PrintStandardCaption: Boolean;
        HideBundleComponents: Boolean;
        ShowHWSOptionFields: Boolean;
}