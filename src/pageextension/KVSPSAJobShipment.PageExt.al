#pragma implicitwith disable
pageextension 50215 "HISKVSPSAJob Shipment" extends "KVSPSAJob Shipment"
{
    // #1..30
    //
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-11-26  stw     174          Insert new action "PrintShipment","PrintFinishingMessage"
    //                         932          Insert new Group "Shippinginformation", Insert field "Language Code", "Shipping Contact"
    //                         1053         Insert field "Job Description"
    //                         1051         Update CurrPage if change language code
    //                         1109-1111    New Actions/Fields
    //
    // ---------------------------------------------------------------
    // HÖRMANN INFORMATIONSSYSTEME GmbH
    // ---------------------------------------------------------------
    // No. Update  Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 HIS067  2020-04-07  DAKO    KVS1111      New Field "Shipment Date"
    // 002 HIS068  2020-04-07  DAKO    KVS1110      New Field "Ship-to Contact No."
    // 003 HIS069  2020-04-07  DAKO    KVS1109      New Page Action "Update Unit Cost and Weight"
    // 004 HIS257  2021-05-17  DAKO    200043574    New Page Action "Print Packing List", "Update Job PSP Lines"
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
        addafter(DocumentDate)
        {
            field("HISShipment Date"; Rec."Shipment Date")
            {
                ApplicationArea = All;
                Description = 'HIS New';
            }
        }
        addafter(Status)
        {
            field("HISLanguage Code"; Rec."Language Code")
            {
                ApplicationArea = All;
                Description = 'KVS NEw';

                trigger OnValidate()
                begin
                    // START KVS001.stw
                    CurrPage.Update(true);
                    // STOP KVS001.stw
                end;
            }
        }
        addfirst(Shipment)
        {
            field("HISShip-to Contact No."; Rec."HISShip-to Contact No.")
            {
                ApplicationArea = All;
                Description = 'HIS New';
            }
        }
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
            part("Pallet allocation"; "HISJob Shipment Pallet Line")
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
        addafter(CarryOutPositionNumbering)
        {
            action("HISUpdate Unit Cost and Weight")
            {
                ApplicationArea = All;
                Caption = 'Update Unit Cost and Weight';
                Image = Recalculate;

                trigger OnAction()
                var
                    ExtJobDocumentHeaderLoc: Codeunit "HISExt. Job Document Header";
                begin
                    // HIS069.DAKO++
                    ExtJobDocumentHeaderLoc.UpdateUnitCostAndWeight(Rec);
                    // HIS069.DAKO--
                end;
            }
            action("HISUpdate Job Budget Lines")
            {
                ApplicationArea = All;
                Caption = 'Update Job Budget Lines';
                Image = UpdateShipment;
                //The property 'PromotedCategory' can only be set if the property 'Promoted' is set to 'true'
                //PromotedCategory = Process;

                trigger OnAction()
                begin
                    // HIS257.DAKO++
                    HISManagement.CheckBudgetLineForJobShipment(Rec);
                    // HIS257.DAKO--
                end;
            }
        }
        addfirst(Reporting)
        {
        }
        addafter(Print)
        {
            action(HISPrintPackingList)
            {
                ApplicationArea = All;
                Caption = 'Print Packing List';
                Ellipsis = true;
                Image = Print;
                Promoted = true;
                PromotedCategory = "Report";
                PromotedIsBig = true;

                trigger OnAction()
                var
                    UnpostedJobShipment: Report "HWS - Job Shipment Pack List";
                    ExtJobDocumentHeaderLoc: Codeunit "HISExt. Job Document Header";
                begin
                    // HIS257.DAKO++
                    ExtJobDocumentHeaderLoc.UpdateUnitCostAndWeight(Rec);
                    Rec.SetRange("No.", Rec."No.");
                    UnpostedJobShipment.SetTableView(Rec);
                    UnpostedJobShipment.RunModal();
                    // HIS257.DAKO--
                end;
            }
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

    var
        HISManagement: Codeunit "HIS Management";

    local procedure _KVSF_()
    begin
    end;

    local procedure PrintUnpostedJobShipment(TypeOfPrintPar: Option Shipment,"Finishing Message","Order Confirmation")
    var
        JobDocumentHeaderLoc: Record "KVSPSAJob Document Header";
        UnpostedJobShipmentLoc: Report "HIS Unposted Job - Shipment";
        ExtJobDocumentHeaderLoc: Codeunit "HISExt. Job Document Header";
    begin
        // START KVS001.stw
        // Report changed to 50084!
        ExtJobDocumentHeaderLoc.UpdateUnitCostAndWeight(Rec);
        JobDocumentHeaderLoc.SetRange("No.", Rec."No.");
        UnpostedJobShipmentLoc.SetTableView(JobDocumentHeaderLoc);
        // ToDo : Missing Function Unposted Job Shipment : "SetTypeOfPrint"
        //UnpostedJobShipmentLoc.SetTypeOfPrint(TypeOfPrintPar);
        UnpostedJobShipmentLoc.RunModal();
        CurrPage.Update(false);
        // STOP KVS001stw
    end;
}

#pragma implicitwith restore
