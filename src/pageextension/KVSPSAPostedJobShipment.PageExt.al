#pragma implicitwith disable
pageextension 50217 "HISKVSPSAPosted Job Shipment" extends "KVSPSAPosted Job Shipment"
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
                field("HISPurchaser Code"; Rec."HISPurchaser Code")
                {
                    ApplicationArea = All;
                    Description = 'KVS New';
                }
                field("HISShipping Agent Code"; Rec."Shipping Agent Code")
                {
                    ApplicationArea = All;
                    Description = 'KVS New';
                }
                field("HISShipping Contact"; Rec."HISShipping Contact")
                {
                    ApplicationArea = All;
                    Description = 'KVS New';
                }
                field("HISShipment Date"; Rec."Shipment Date")
                {
                    ApplicationArea = All;
                }
                field("HISYour order"; Rec."HISYour order")
                {
                    ApplicationArea = All;
                    Description = 'KVS New';
                }
                field("HISOrder No."; Rec."HISOrder No.")
                {
                    ApplicationArea = All;
                    Description = 'KVS New';
                }
                field("HISTotal Gross Weight"; Rec."HISTotal Gross Weight")
                {
                    ApplicationArea = All;
                    Description = 'KVS New';
                }
            }
            part("Pallet allocation"; "Post. Job Shipment Pallet Line")
            {
                ApplicationArea = All;
                Caption = 'Pallet allocation';
                Description = 'KVS New';
                SubPageLink = "Document Type" = field("Document Type"),
                              "Document No." = field("No.");
            }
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
                ApplicationArea = All;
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
        //PostedJobShipmentLoc.SetTypeOfPrint(ReportTypePar);
        PostedJobShipmentLoc.RunModal();
        CurrPage.Update(false);
        // STOP KVS001.stw
    end;
}

#pragma implicitwith restore
