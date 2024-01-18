pageextension 50217 HISpageextension50217 extends "Posted Job Shipment"
{
    // #1..24
    // 
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-11-26  stw     174          Insert new action "PrintShipment","PrintFinishingMessage"
    //                         932          Insert new Group "Shippinginformation", Insert field "Shipping Contact"
    // 
    // ---------------------------------------------------------------
    // Hörmann Informationssysteme GmbH
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2023-10-31  DAKO                 New Field "Shipment Date"
    layout
    {
        addafter(Shipment)
        {
            group(HISShippinginformation)
            {
                Caption = 'Shippinginformation';
                Description = 'KVS New';
                field("HISPurchaser Code"; "Purchaser Code")
                {
                    Description = 'KVS New';
                }
                field("HISShipping Agent Code"; "Shipping Agent Code")
                {
                    Description = 'KVS New';
                }
                field("HISShipping Contact"; "Shipping Contact")
                {
                    Description = 'KVS New';
                }
                field("HISShipment Date"; "Shipment Date")
                {
                }
                field("HISYour order"; "Your order")
                {
                    Description = 'KVS New';
                }
                field("HISOrder No."; "Order No.")
                {
                    Description = 'KVS New';
                }
                field("HISTotal Gross Weight"; "Total Gross Weight")
                {
                    Description = 'KVS New';
                }
            }
            part("Pallet allocation"; "Post. Job Shipment Pallet Line")
            {
                Caption = 'Pallet allocation';
                Description = 'KVS New';
                SubPageLink = "Document Type" = FIELD ("Document Type"),
                              "Document No." = FIELD ("No.");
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
                    PrintReportType(ReportTypeLoc::"Finishing Message");
                    // STOP KVS001.stw
                end;
            }
        }
        moveafter(ActionContainer5025880; "&Navigate")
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

