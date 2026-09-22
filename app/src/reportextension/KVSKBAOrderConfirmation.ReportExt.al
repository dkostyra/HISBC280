reportextension 50009 HISKVSKBAOrderConfirmation extends KVSKBAOrderConfirmation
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
            SingleInstanceMgt.SetRequestPageInitialized(true);
        end;
    }

    trigger OnPostReport()
    begin
        SingleInstanceMgt.SetHideBundleComponents(false);
    end;

    var
        SingleInstanceMgt: Codeunit HISMasterDocSingleInstMgt;
        HideBundleComponents: Boolean;
        ShowHideBundleComponents: Boolean;
}