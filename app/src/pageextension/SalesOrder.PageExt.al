pageextension 50021 "HISSales Order" extends "Sales Order"
{
    layout
    {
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
