pageextension 50220 HISKVSPSAPostedJobShipmentList extends "KVSPSAPosted Job Shipment List"
{
    layout
    {
        addafter("Job No.")
        {
            // TODO Next PSA
            // field(HISJobDescription; Rec."Job Description")
            // {
            //     ApplicationArea = All;
            //     DrillDown = false;
            // }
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
            actionref(HISPrintShipmentPromoted; HISPrintShipment) { }
            actionref(HISPrintFinishingMessagePromoted; HISPrintFinishingMessage) { }
        }
    }
}
