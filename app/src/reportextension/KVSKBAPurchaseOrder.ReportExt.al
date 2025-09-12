reportextension 50005 HISKVSKBAPurchaseOrder extends KVSKBAPurchaseOrder
{
    dataset
    {
        modify(DocHeader)
        {
            trigger OnBeforePreDataItem()
            begin
                if not SingleInstanceMgt.GetRequestPageInitialized() then begin
                    CompanyInformation.GetRecordOnce();
                    if CompanyInformation.HISMasterDocLayoutVariant = CompanyInformation.HISMasterDocLayoutVariant::Warnsysteme then
                        GlobalHidePrices := true;
                end;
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
        trigger OnOpenPage()
        begin
            if not SingleInstanceMgt.GetRequestPageInitialized() then begin
                CompanyInformation.GetRecordOnce();
                if CompanyInformation.HISMasterDocLayoutVariant = CompanyInformation.HISMasterDocLayoutVariant::Warnsysteme then
                    GlobalHidePrices := true;
            end;
            SingleInstanceMgt.SetRequestPageInitialized(true);
        end;
    }

    var
        CompanyInformation: Record "Company Information";
        SingleInstanceMgt: Codeunit HISMasterDocSingleInstMgt;
        GlobalHidePrices: Boolean;
        GlobalPrintAdvPaymentPlan: Boolean;
}