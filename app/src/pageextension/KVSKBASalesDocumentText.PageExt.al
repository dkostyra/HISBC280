pageextension 50308 HISKVSKBASalesDocumentText extends KVSKBASalesDocumentText
{
    layout
    {
        addafter("Prepayment Invoice")
        {
            field(His; Rec."HISTransfer Shipment Print") { ApplicationArea = All; }
        }
    }
}