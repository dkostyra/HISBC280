page 50073 "HISSelect Doc. Capt. Line"
{
    ApplicationArea = All;
    UsageCategory = None;
    Caption = 'Select Doc. Capt. Line';
    Editable = false;
    ShowFilter = false;

    layout
    {
        area(Content)
        {
            fixed(Control50001)
            {
                ShowCaption = false;
                field(SelectLineLbl; SelectLineLbl)
                {
                    Editable = false;
                    ShowCaption = false;

                    trigger OnDrillDown()
                    begin
                        ;
                    end;
                }
            }
            group("Order Line")
            {
                Caption = 'Order Line';
                field(PurchaseLineType; PurchaseLine.Type)
                {
                    CaptionClass = PurchaseLine.FieldCaption(Type);
                    ShowCaption = false;
                }
                field(PurchaseLineNo; PurchaseLine."No.")
                {
                    CaptionClass = PurchaseLine.FieldCaption("No.");
                    ShowCaption = false;
                }
                field(PurchaseLineDescription; PurchaseLine.Description)
                {
                    CaptionClass = PurchaseLine.FieldCaption(Description);
                    ShowCaption = false;
                }
                field(PurchaseLineDescription2; PurchaseLine."Description 2")
                {
                    CaptionClass = PurchaseLine.FieldCaption("Description 2");
                    ShowCaption = false;
                }
                field(PurchaseLineQuantity; PurchaseLine.Quantity)
                {
                    CaptionClass = PurchaseLine.FieldCaption(Quantity);
                    ShowCaption = false;
                }
                field(PurchaseLineUnitofMeasureCode; PurchaseLine."Unit of Measure Code")
                {
                    CaptionClass = PurchaseLine.FieldCaption("Unit of Measure Code");
                    ShowCaption = false;
                }
                field(PurchaseLineUnitPriceLCY; PurchaseLine."Unit Price (LCY)")
                {
                    CaptionClass = PurchaseLine.FieldCaption("Unit Price (LCY)");
                    ShowCaption = false;
                }
                field(PurchaseLineLineAmount; PurchaseLine."Line Amount")
                {
                    CaptionClass = PurchaseLine.FieldCaption("Line Amount");
                    ShowCaption = false;
                }
            }
            part(DocLines; "CDC Document Lines ListPart 2")
            {
                Caption = 'Lines';
            }
        }
    }

    var
        PurchaseLine: Record "Purchase Line";
        SelectLineLbl: Label 'Select the Document Line of the Order Confirmation to which the order line relates.';

    internal procedure SetVariables(NewPurchaseLine: Record "Purchase Line"; NewDocument: Record "CDC Document")
    var
        Document: Record "CDC Document";
    begin
        PurchaseLine := NewPurchaseLine;
        Document := NewDocument;
        // TODO DC
        //CurrPage.DocLines.PAGE.SetDocument(Document);
    end;

    internal procedure GetSelectedLineNo(): Integer
    var
        TempDocumentLineLoc: Record "CDC Temp. Document Line" temporary;
    begin
        CurrPage.DocLines.Page.GetRecord(TempDocumentLineLoc);
        exit(TempDocumentLineLoc."Line No.");
    end;
}
