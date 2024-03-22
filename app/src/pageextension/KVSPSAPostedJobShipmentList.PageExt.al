pageextension 50220 "HISKVSPSAPostedJobShipmentList" extends "KVSPSAPosted Job Shipment List"
{
    layout
    {
        addafter("Job No.")
        {

            // TODO Next PSA
            // field("HISJobDescription"; Rec."Job Description")
            // {
            //     ApplicationArea = All;
            //     DrillDown = false;
            // }
        }
    }
    actions
    {
        addafter(Print)
        {
            action(HISPrintShipment)
            {
                ApplicationArea = All;
                Caption = 'Print Shipment';

                Ellipsis = true;
                Image = Print;
                Promoted = true;
                PromotedCategory = "Report";

                trigger OnAction()
                var
                    ReportTypeLoc: Option Shipment,"Finishing Message";
                begin
                    // START KVS001.stw
                    PrintReportType(ReportTypeLoc::Shipment);
                    // STOP KVS001.stw
                end;
            }
            action(HISPrintFinishingMessage)
            {
                ApplicationArea = All;
                Caption = 'Print Finishing Message';
                Ellipsis = true;
                Image = Print;
                Promoted = true;
                PromotedCategory = "Report";

                trigger OnAction()
                var
                    ReportTypeLoc: Option Shipment,"Finishing Message";
                begin
                    // START KVS001.stw
                    PrintReportType(ReportTypeLoc::"Finishing Message");
                    // STOP KVS001.stw
                end;
            }
        }
    }

    local procedure _KVSF_()
    begin
    end;

    local procedure PrintReportType(ReportTypePar: Option Shipment,"Finishing Message")
    var
        PostedJobDocumentHeaderLoc: Record KVSPSAPostedJobDocumentHeader;
        PostedJobShipmentLoc: Report "KVSPSAPosted Job - Shipment";
    begin
        // START KVS001.stw
        PostedJobDocumentHeaderLoc.SetRange("No.", Rec."No.");
        PostedJobShipmentLoc.SetTableView(PostedJobDocumentHeaderLoc);
        // PostedJobShipmentLoc.SetTypeOfPrint(ReportTypePar);
        PostedJobShipmentLoc.RunModal();
        CurrPage.Update(false);
        // STOP KVS001.stw
    end;
}
