pageextension 50638 "HISCDC Template Card" extends "CDC Template Card"
{
    layout
    {
        addafter("Purch. Validate VAT Calc.")
        {
            field("HISUpdate Adv. Plan on Register"; Rec."KVSADVDCUpd. Adv. Plan on Reg.")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies whether registering Advance Invoices leads to an update of the corresponding advance plan.';
            }
            field("HISAllow Create Adv. Entry"; Rec."KVSADVDCAllow create Adv.Entr.")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies whether new Advance Planning Entries can be created while registering a document.';
            }
            group(HISKVSOrderConfirmation)
            {
                Caption = 'Order Confirmations';

                field("HISArch. Order on Register"; Rec."HISArch. Order on Register")
                {
                    ApplicationArea = All;
                }
                field(HISHintForUnmatchedOrderLines; Rec.HISHintForUnmatchedOrderLines)
                {
                    ApplicationArea = All;
                }
                field("HISUpdate Order Lines on Reg."; Rec."HISUpdate Order Lines on Reg.")
                {
                    ApplicationArea = All;
                }
                field(HISTransferPricestoOrderLines; Rec.HISTransferPricestoOrderLines)
                {
                    ApplicationArea = All;
                }
                field(HISTransferQtyfromOrderConf; Rec.HISTransferQtyfromOrderConf)
                {
                    ApplicationArea = All;
                }
            }
        }
    }
}
