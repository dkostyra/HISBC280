pageextension 50219 HISKVSPSAJobShipmentList extends "KVSPSAJob Shipment List"
{
    layout
    {
        addafter(JobNo)
        {
            field("HISJob Description"; Rec."Job Description")
            {
                ApplicationArea = All;
                DrillDown = false;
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
                    Rec.PrintUnpostedJobShipment(Enum::HISJobDocumentPrintingVariant::Shipment);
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
                    Rec.PrintUnpostedJobShipment(Enum::HISJobDocumentPrintingVariant::"Finishing Message");
                    CurrPage.Update(false);
                end;
            }
            action(HISPrintOrderConfirmation)
            {
                ApplicationArea = All;
                Caption = 'Print Order Confirmation';
                Ellipsis = true;
                Image = Print;

                trigger OnAction()

                begin
                    Rec.PrintUnpostedJobShipment(Enum::HISJobDocumentPrintingVariant::"Order Confirmation");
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
            actionref(HISPrintOrderConfirmation_Promoted; HISPrintOrderConfirmation)
            {
            }
        }
    }
}
