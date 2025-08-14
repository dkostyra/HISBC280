pageextension 50217 HISKVSPSAPostedJobShipment extends "KVSPSAPosted Job Shipment"
{
    layout
    {
        addafter("Shortcut Dimension 1 Code")
        {
            field(HISLanguageCode; Rec."Language Code")
            {
                ApplicationArea = All;
            }
            field(HISSalespersonCode; Rec."Salesperson Code")
            {
                ApplicationArea = All;
            }
        }
        addafter(Shipment)
        {
            group(HISShippinginformation)
            {
                Caption = 'Shippinginformation';

                field("HISPurchaser Code"; Rec."HISPurchaser Code")
                {
                    ApplicationArea = All;
                }
                field("HISShipping Agent Code"; Rec."Shipping Agent Code")
                {
                    ApplicationArea = All;
                }
                field("HISShipping Contact"; Rec."HISShipping Contact")
                {
                    ApplicationArea = All;
                }
                field("HISShipment Date"; Rec."Shipment Date")
                {
                    ApplicationArea = All;
                }
                field("HISYour order"; Rec."HISYour order")
                {
                    ApplicationArea = All;
                }
                field("HISOrder No."; Rec."HISOrder No.")
                {
                    ApplicationArea = All;
                }
                field("HISTotal Gross Weight"; Rec."HISTotal Gross Weight")
                {
                    ApplicationArea = All;
                }
            }
            part(HISPostJobShipmentPalletLine; HISPostJobShipmentPalletLine)
            {
                ApplicationArea = All;
                Caption = 'Pallet allocation';
                SubPageLink = "Document Type" = field("Document Type"),
                              "Document No." = field("No.");
            }
        }
    }
    actions
    {
        movefirst(Reporting; Print)
        addafter(Print)
        {
            action(HISPrintShipment)
            {
                ApplicationArea = All;
                Caption = 'Print Shipment';
                Ellipsis = true;
                Image = Print;

                trigger OnAction()
                begin
                    Rec.PrintReportType(Enum::HISJobDocumentPrintingVariant::Shipment);
                    CurrPage.Update(false);
                end;
            }
            action(HISPrintFinishingMessage)
            {
                ApplicationArea = All;
                Caption = 'Print Finishing Message';
                Ellipsis = true;
                Image = Print;

                trigger OnAction()
                begin
                    Rec.PrintReportType(Enum::HISJobDocumentPrintingVariant::"Finishing Message");
                    CurrPage.Update(false);
                end;
            }
        }
        addlast(Category_Report)
        {
            actionref(HISPrintShipment_Promoted; HISPrintShipment)
            {
            }
            actionref(HISPrintFinishingMessage_Promoted; HISPrintFinishingMessage)
            {
            }
        }
    }
}
