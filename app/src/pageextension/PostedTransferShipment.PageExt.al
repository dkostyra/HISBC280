pageextension 50310 "HISPosted Transfer Shipment" extends "Posted Transfer Shipment"
{
    layout
    {
        addlast(General)
        {
            field(HISWorkStatus; Rec.HISWorkStatus) { ApplicationArea = All; }
        }
        addafter("Transfer-to Contact")
        {
            field("HISShip-to Customer No."; Rec."HISShip-to Customer No.")
            {
                ApplicationArea = All;
                Caption = 'Ship-to Customer No.';
            }
            field("HISShip-to Customer Address"; Rec."HISShip-to Customer Address")
            {
                ApplicationArea = All;
                Caption = 'Ship-to Code';
            }
            field("HISShipping Contact"; Rec."HISShipping Contact")
            {
                ApplicationArea = All;
                Caption = 'Shipping Contact';
            }
        }

        addafter(Shipment)
        {
            group(HISShippinginformation)
            {
                Caption = 'Shippinginformation';
                ShowCaption = false;
                group(HISPalletLocation)
                {
                    ShowCaption = false;
                    part(HISPostPalletallocation; HISPostJobShipmentPalletLine)
                    {
                        ApplicationArea = All;
                        Caption = 'Pallet allocation';
                        SubPageLink = "Document Type" = const("Transfer Shipment"),
                              "Document No." = field("No.");
                    }
                }
            }
        }
    }
    actions
    {
        addlast("&Shipment")
        {
            group(HISDocumentTextGrp)
            {
                Caption = 'Beginning Text';

                action(HISDocumentTextBegin)
                {
                    ApplicationArea = All;
                    Caption = 'Beginning Text';
                    Image = Text;

                    trigger OnAction()
                    var
                        SalesDocText: Record KVSKBAPostedSalesDocumentText;
                        PageSalesDocText: page KVSKBAPostedSalesDocumentText;
                    begin
                        SalesDocText.SetRange("Document Type", SalesDocText."Document Type"::Shipment);
                        SalesDocText.SetRange("Document No.", Rec."No.");
                        SalesDocText.SetRange("Document Line No.", 0);
                        SalesDocText.SetRange(Position, SalesDocText.Position::"Previous Text");
                        PageSalesDocText.SetTableView(SalesDocText);
                        PageSalesDocText.RunModal();
                    end;
                }
                action(HISDocumentTextEnd)
                {
                    ApplicationArea = All;
                    Caption = 'After Text';
                    Image = Text;

                    trigger OnAction()
                    var
                        SalesDocText: Record KVSKBAPostedSalesDocumentText;
                        PageSalesDocText: page KVSKBAPostedSalesDocumentText;
                    begin
                        SalesDocText.SetRange("Document Type", SalesDocText."Document Type"::Shipment);
                        SalesDocText.SetRange("Document No.", Rec."No.");
                        SalesDocText.SetRange("Document Line No.", 0);
                        SalesDocText.SetRange(Position, SalesDocText.Position::"After Text");
                        PageSalesDocText.SetTableView(SalesDocText);
                        PageSalesDocText.RunModal();
                    end;
                }
            }
        }
    }
}
