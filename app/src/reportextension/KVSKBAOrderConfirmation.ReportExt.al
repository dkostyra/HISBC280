reportextension 50009 HISKVSKBAOrderConfirmation extends KVSKBAOrderConfirmation
{
    dataset
    {
        modify(DocHeader)
        {
            trigger OnBeforePreDataItem()
            begin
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