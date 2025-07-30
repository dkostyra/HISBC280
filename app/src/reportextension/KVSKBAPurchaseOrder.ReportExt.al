reportextension 50005 HISKVSKBAPurchaseOrder extends KVSKBAPurchaseOrder
{
    dataset
    {
        modify(DocHeader)
        {
            trigger OnBeforePreDataItem()
            begin
                SingleInstanceMgt.SetHidePrices(GlobalHidePrices);
                SingleInstanceMgt.SetPrintAdvancePaymentPlan(GlobalPrintAdvPaymentPlan);
            end;
        }
    }

    requestpage
    {
        layout
        {
            addlast(Options)
            {
                field(HISHidePrices; GlobalHidePrices)
                {
                    ApplicationArea = All;
                    Caption = 'Hide Prices', Comment = 'Preise nicht ausgeben';
                    ToolTip = ' ', Locked = true;
                    Visible = true;
                }
                field(HISPrintAdvPaymentPlan; GlobalPrintAdvPaymentPlan)
                {
                    ApplicationArea = All;
                    Caption = 'Print Advance Payment Plan', Comment = 'Anzahlungsplan drucken';
                    ToolTip = ' ', Locked = true;
                    Visible = true;
                }
            }
        }
    }

    trigger OnPostReport()
    begin
        SingleInstanceMgt.SetHidePrices(false);
    end;

    var
        SingleInstanceMgt: Codeunit HISMasterDocSingleInstMgt;
        GlobalHidePrices: Boolean;
        GlobalPrintAdvPaymentPlan: Boolean;
}