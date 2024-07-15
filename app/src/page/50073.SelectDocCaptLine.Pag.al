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
                field("PurchaseLine.Type"; PurchaseLine.Type)
                {
                    CaptionClass = PurchaseLine.FieldCaption(Type);
                    ShowCaption = false;
                }
                field("PurchaseLine.""No."""; PurchaseLine."No.")
                {
                    CaptionClass = PurchaseLine.FieldCaption("No.");
                    ShowCaption = false;
                }
                field("PurchaseLine.Description"; PurchaseLine.Description)
                {
                    CaptionClass = PurchaseLine.FieldCaption(Description);
                    ShowCaption = false;
                }
                field("PurchaseLine.""Description 2"""; PurchaseLine."Description 2")
                {
                    CaptionClass = PurchaseLine.FieldCaption("Description 2");
                    ShowCaption = false;
                }
                field("PurchaseLine.Quantity"; PurchaseLine.Quantity)
                {
                    CaptionClass = PurchaseLine.FieldCaption(Quantity);
                    ShowCaption = false;
                }
                field("PurchaseLine.""Unit of Measure Code"""; PurchaseLine."Unit of Measure Code")
                {
                    CaptionClass = PurchaseLine.FieldCaption("Unit of Measure Code");
                    ShowCaption = false;
                }
                field("PurchaseLine.""Unit Price (LCY)"""; PurchaseLine."Unit Price (LCY)")
                {
                    CaptionClass = PurchaseLine.FieldCaption("Unit Price (LCY)");
                    ShowCaption = false;
                }
                field("PurchaseLine.""Line Amount"""; PurchaseLine."Line Amount")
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
        // TODO Document Capture
        // CurrPage.DocLines.PAGE.SetDocument(Document);
    end;

    internal procedure GetSelectedLineNo(): Integer
    var
        TempDocumentLineLoc: Record "CDC Temp. Document Line" temporary;
    begin
        CurrPage.DocLines.Page.GetRecord(TempDocumentLineLoc);
        exit(TempDocumentLineLoc."Line No.");
    end;
}
