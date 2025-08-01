pageextension 50021 "HISSales Order" extends "Sales Order"
{
    layout
    {
        modify(KVSKBADispatchPackageSubPage)
        {
            Visible = false;
        }

        addafter("VAT Bus. Posting Group")
        {
            field("HISPost ClosingInvoice"; Rec."KVSADVPost ClosingInvoice")
            {
                ApplicationArea = All;
                Visible = false;
            }
        }
        addafter("External Document No.")
        {
            field("HISFinish Entry"; Rec."HISFinish Entry")
            {
                ApplicationArea = All;
            }
        }
        addafter("Shipping and Billing")
        {
            group(HISShippinginformation)
            {
                Caption = 'Shippinginformation';
                group(HISContactGroup)
                {
                    ShowCaption = false;
                    field("HISShipping Contact"; Rec."HISShipping Contact")
                    {
                        ApplicationArea = All;
                    }
                }
                group(HISPalletLocation)
                {
                    Caption = 'Pallet allocation';
                    ShowCaption = false;
                    part(HISPalletallocation; "HISJob Shipment Pallet Line")
                    {
                        ApplicationArea = All;

                        SubPageLink = "Document Type" = const("Sales Order"),
                              "Document No." = field("No.");

                    }
                }
            }
        }
    }
    actions
    {
        addafter("Warehouse Shipment Lines")
        {
            action(HISCreateJobShipment)
            {
                ApplicationArea = All;
                Caption = 'Create Job Shipment';
                Image = CreateMovement;

                trigger OnAction()
                var
                    HISMgt: Codeunit "HIS Management";
                begin
                    HISMgt.CreateJobShipmentFromSalesOrder(Rec);
                end;
            }
        }
    }

}