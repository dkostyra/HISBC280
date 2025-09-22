pageextension 50222 HISTransferLines extends "Transfer Order Subform"
{
    layout
    {
        addbefore("Shipping Agent Code")
        {
            field(HISShipToCustomerNo; Rec."HISShip-to Customer No.")
            {
                ApplicationArea = All;
                Caption = 'Ship-to Customer No.';
            }
            field(HISShipToCustomerAddress; Rec."HISShip-to Address Code")
            {
                ApplicationArea = All;
                Caption = 'Ship-to Customer Address';
            }
            field("HISKVSPSATo-Do No."; Rec."HISKVSPSATo-Do No.")
            {
                ApplicationArea = All;
                Caption = 'To-Do No.';
            }
        }
    }
    actions
    {
        addfirst("&Line")
        {
            group(HISDocumentTextGrp)
            {
                Caption = 'Document Texts';

                action(HISDocumentTextBegin)
                {
                    ApplicationArea = All;
                    Caption = 'Beginning Text';
                    Image = Text;

                    trigger OnAction()
                    var
                        SalesDocText: Record KVSKBASalesDocumentText;
                        PageSalesDocText: page KVSKBASalesDocumentText;
                    begin
                        SalesDocText.SetRange("Document Type", SalesDocText."Document Type"::"HISTransfer Order");
                        SalesDocText.SetRange("Document No.", Rec."Document No.");
                        SalesDocText.SetRange("Document Line No.", Rec."Line No.");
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
                        SalesDocText: Record KVSKBASalesDocumentText;
                        PageSalesDocText: page KVSKBASalesDocumentText;
                    begin
                        SalesDocText.SetRange("Document Type", SalesDocText."Document Type"::"HISTransfer Order");
                        SalesDocText.SetRange("Document No.", Rec."Document No.");
                        SalesDocText.SetRange("Document Line No.", Rec."Line No.");
                        SalesDocText.SetRange(Position, SalesDocText.Position::"After Text");
                        PageSalesDocText.SetTableView(SalesDocText);
                        PageSalesDocText.RunModal();
                    end;
                }
            }
        }
    }
}