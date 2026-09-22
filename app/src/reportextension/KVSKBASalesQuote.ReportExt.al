reportextension 50004 HISKVSKBASalesQuote extends KVSKBASalesQuote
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
                SingleInstanceMgt.SetPrintListOfTotals(PrintListOfTotals);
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
                field(PrintListOfTotals; PrintListOfTotals)
                {
                    ApplicationArea = All;
                    Caption = 'Print List Of Totals', Comment = 'Titelzusammenstellung andrucken';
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
        SingleInstanceMgt.SetPrintListOfTotals(false);
        SingleInstanceMgt.SetHideBundleComponents(false);
    end;

    var
        SingleInstanceMgt: Codeunit HISMasterDocSingleInstMgt;
        PrintListOfTotals: Boolean;
        HideBundleComponents: Boolean;
        ShowHWSOptionFields: Boolean;
}