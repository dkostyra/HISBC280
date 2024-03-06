#pragma implicitwith disable
pageextension 50219 "HISKVSPSAJob Shipment List" extends "KVSPSAJob Shipment List"
{
    // #1..16
    //
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-11-26  stw     174          Insert new action "PrintShipment","PrintFinishingMessage","PrintOrderConfirmation"
    //                         932          Set action "Print" Visible=TRUE
    //                         1053         Insert field "Job Description"
    layout
    {
        addafter(JobNo)
        {
            field("HISJob Description"; Rec."Job Description")
            {
                ApplicationArea = All;
                Description = 'KVS New';
                DrillDown = false;
            }
        }
    }
    actions
    {
        addfirst(Reporting)
        {
        }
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
                    TypeOfPrintLoc: Option Shipment,"Finishing Message","Order Confirmation";
                begin
                    // START KVS001.stw
                    PrintUnpostedJobShipment(TypeOfPrintLoc::Shipment);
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
                    TypeOfPrintLoc: Option Shipment,"Finishing Message","Order Confirmation";
                begin
                    // START KVS001.stw
                    PrintUnpostedJobShipment(TypeOfPrintLoc::"Finishing Message");
                    // STOP KVS001.stw
                end;
            }
            action(HISPrintOrderConfirmation)
            {
                ApplicationArea = All;
                Caption = 'Print Order Confirmation';
                Description = 'KVS New';
                Ellipsis = true;
                Image = Print;
                Promoted = true;
                PromotedCategory = "Report";

                trigger OnAction()
                var
                    TypeOfPrintLoc: Option Shipment,"Finishing Message","Order Confirmation";
                begin
                    // START KVS001.stw
                    PrintUnpostedJobShipment(TypeOfPrintLoc::"Order Confirmation");
                    // STOP KVS001.stw
                end;
            }
        }
    }

    local procedure _KVSF_()
    begin
    end;

    local procedure PrintUnpostedJobShipment(TypeOfPrintPar: Option Shipment,"Finishing Message","Order Confirmation")
    var
        JobDocumentHeaderLoc: Record "KVSPSAJob Document Header";
        UnpostedJobShipmentLoc: Report "HIS Unposted Job - Shipment";
    begin
        // START KVS001.stw
        // HIS.DAKO: Report changed to 50084!
        JobDocumentHeaderLoc.SetRange("No.", Rec."No.");
        UnpostedJobShipmentLoc.SetTableView(JobDocumentHeaderLoc);
        // ToDo : Report UnpostedJobShipment Review, Missing Function Unposted Job Shipment : "SetTypeOfPrint"
        //UnpostedJobShipmentLoc.SetTypeOfPrint(TypeOfPrintPar);
        UnpostedJobShipmentLoc.RunModal();
        CurrPage.Update(false);
        // STOP KVS001stw
    end;
}

#pragma implicitwith restore
