pageextension 50215 "HISKVSPSAJob Shipment" extends "KVSPSAJob Shipment"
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
        addafter(Status)
        {
            field("HISLanguage Code"; Rec."Language Code")
            {
                ApplicationArea = All;

                trigger OnValidate()
                begin
                    CurrPage.Update(true);
                end;
            }
        }
        addfirst(Shipment)
        {
            field("HISShip-to Contact No."; Rec."HISShip-to Contact No.")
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
            part(HISPalletallocation; "HISJob Shipment Pallet Line")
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
        addafter(CarryOutPositionNumbering)
        {
            action(HISUpdateUnitCostandWeight)
            {
                ApplicationArea = All;
                Caption = 'Update Unit Cost and Weight';
                Image = Recalculate;

                trigger OnAction()
                var
                    ExtJobDocumentHeaderLoc: Codeunit "HISExt. Job Document Header";
                begin
                    Rec.UpdateUnitCostAndWeight(false);
                end;
            }
            action(HISUpdateJobBudgetLines)
            {
                ApplicationArea = All;
                Caption = 'Update Job Budget Lines';
                Image = UpdateShipment;

                trigger OnAction()
                begin
                    HISManagement.CheckBudgetLineForJobShipment(Rec);
                end;
            }
        }
        movefirst(Processing; Print)
        addafter(Print)
        {
            action(HISPrintPackingList)
            {
                ApplicationArea = All;
                Caption = 'Print Packing List';
                Ellipsis = true;
                Image = Print;

                trigger OnAction()
                var
                    UnpostedJobShipment: Report "HWS - Job Shipment Pack List";
                    ExtJobDocumentHeaderLoc: Codeunit "HISExt. Job Document Header";
                begin
                    Rec.UpdateUnitCostAndWeight(true);
                    Rec.SetRange("No.", Rec."No.");
                    UnpostedJobShipment.SetTableView(Rec);
                    UnpostedJobShipment.RunModal();
                end;
            }
            action(HISPrintShipment)
            {
                ApplicationArea = All;
                Caption = 'Print Shipment';
                Ellipsis = true;
                Image = Print;

                trigger OnAction()
                begin
                    Rec.PrintUnpostedJobShipment(Enum::HISJobDocumentPrintingVariant::Shipment);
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
                end;
            }
        }
        addfirst(Category_Report)
        {
            actionref(HISPrintPackingList_Promoted; HISPrintPackingList)
            {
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

    var
        HISManagement: Codeunit "HIS Management";
}
