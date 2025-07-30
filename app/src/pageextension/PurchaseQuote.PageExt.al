pageextension 50026 "HISPurchase Quote" extends "Purchase Quote"
{
    layout
    {
        addafter(KVSKBAQuoteValidUntilDate)
        {
            field("HISBid Deadline"; Rec."HISBid Deadline")
            {
                ApplicationArea = All;
            }
        }
        addafter("Requested Receipt Date")
        {
            field("HISVendor Authorization No."; Rec."Vendor Authorization No.")
            {
                ApplicationArea = All;
            }
            field("HISVendor Quote No."; Rec."HISVendor Quote No.")
            {
                ApplicationArea = All;
            }
        }
        addafter(Status)
        {
            field("HISFinish Entry"; Rec.HISFinishEntry)
            {
                ApplicationArea = All;
            }
        }
        addafter("Payment Reference")
        {
            field("HISCustomer Reference"; Rec."HISCustomer Reference")
            {
                ApplicationArea = All;
            }
            field("HISYour Reference"; Rec."Your Reference")
            {
                ApplicationArea = All;
            }
        }
        addafter("Invoice Details")
        {
            group(HISWorkflow)
            {
                Caption = 'Workflow';

                field("HISaWF - Project No."; Rec."HISaWF - Project No.")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("HISaWF - Responsibility Center"; Rec."HISaWF - Responsibility Center")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("HISaWF Amount"; Rec."HISaWF Amount")
                {
                    ApplicationArea = All;
                }
                field("HISaWF Status Code"; Rec."HISaWF Status Code")
                {
                    ApplicationArea = All;
                }
                field("HISaWF Status Name"; Rec."HISaWF Status Name")
                {
                    ApplicationArea = All;
                }
                field("HISaWF Work Package Code"; Rec."HISaWF Work Package Code")
                {
                    ApplicationArea = All;
                }
                field("HISaWF Part Project Leader"; Rec."HISaWF Part Project Leader")
                {
                    ApplicationArea = All;
                }
            }
        }
        addfirst(Control57)
        {
            group(HISShipToVendorCustomAddress)
            {
                ShowCaption = false;
                Visible = ShipToOptions = ShipToOptions::"Custom Address";
                field("HISShip-to Vendor No."; Rec."HISShip-to Vendor No.")
                {
                    ApplicationArea = All;
                }
                field("HISShip-to Vendor Address Code"; Rec."HISShip-to Vendor Address Code")
                {
                    ApplicationArea = All;
                }
                field("HISSell-to Customer No."; Rec."Sell-to Customer No.")
                {
                    ApplicationArea = All;
                }
                field("HISShip-to Code"; Rec."Ship-to Code")
                {
                    ApplicationArea = All;
                }
            }
        }
    }

    trigger OnOpenPage()
    var
        VendorFilter: Codeunit HISVendorFilter;
    begin
        VendorFilter.SetVendorFilter(Rec);
    end;
}
