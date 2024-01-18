pageextension 50220 HISpageextension50220 extends "Posted Job Shipment List"
{
    // #1..19
    // 
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-11-26  stw     174          Insert new action "PrintShipment","PrintFinishingMessage"
    //                         932          Set action "Print" Visible=TRUE
    //                         1053         Insert field "Job Description"
    layout
    {
        addafter("Job No.")
        {
            field("HISJob Description"; "Job Description")
            {
                Description = 'KVS New';
                DrillDown = false;
            }
        }
    }
    actions
    {
        modify("&Print")
        {
            Description = 'KVS Moved';
        }
        addfirst(reporting)
        {
        }
        addafter("&Print")
        {
            action(HISPrintShipment)
            {
                Caption = 'Print Shipment';
                Description = 'KVS New';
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
        moveafter(ActionContainer5025868; "&Navigate")
    }

    local procedure _KVSF_()
    begin
    end;

    local procedure PrintReportType(ReportTypePar: Option Shipment,"Finishing Message")
    var
        PostedJobDocumentHeaderLoc: Record "Posted Job Document Header";
        PostedJobShipmentLoc: Report "HIS Posted Job - Shipment";
    begin
        // START KVS001.stw
        PostedJobDocumentHeaderLoc.SetRange("No.", "No.");
        PostedJobShipmentLoc.SetTableView(PostedJobDocumentHeaderLoc);
        PostedJobShipmentLoc.SetTypeOfPrint(ReportTypePar);
        PostedJobShipmentLoc.RunModal;
        CurrPage.Update(false);
        // STOP KVS001.stw
    end;
}

