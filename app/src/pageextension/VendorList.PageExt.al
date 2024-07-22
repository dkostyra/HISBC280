pageextension 50012 "HISVendor List" extends "Vendor List"
{
    layout
    {
        modify("Name 2")
        {
            Visible = true;
        }
        addafter("Balance (LCY)")
        {
            field(HISBalance; Rec.Balance)
            {
                ApplicationArea = All;
            }
        }
        addafter("Country/Region Code")
        {
            field(HISCounty; Rec.County)
            {
                ApplicationArea = All;
            }
        }
        addafter("Payments (LCY)")
        {
            field(HISAddress; Rec.Address)
            {
                ApplicationArea = All;
            }
            field("HISAddress 2"; Rec."Address 2")
            {
                ApplicationArea = All;
            }
            field(HISCity; Rec.City)
            {
                ApplicationArea = All;
            }

            field("HISRegistration No."; Rec."Registration Number")
            {
                ApplicationArea = All;
            }
            field("HISOur Account No."; Rec."Our Account No.")
            {
                ApplicationArea = All;
            }
            field("HISVAT Registration No."; Rec."VAT Registration No.")
            {
                ApplicationArea = All;
            }
            field("HISPayment Method Code"; Rec."Payment Method Code")
            {
                ApplicationArea = All;
            }
            field(HISGetAttributes; AttributeMgt.GetAttributes(Rec))
            {
                ApplicationArea = All;
                Caption = 'Assigned Attributes';
                Editable = false;
                ToolTip = 'Cannot be filtered';
            }
            field("HISE-Mail"; Rec."E-Mail")
            {
                ApplicationArea = All;
            }
            field("HISPurchases (LCY)"; Rec."Purchases (LCY)")
            {
                ApplicationArea = All;
            }
            field("HISNet Change (LCY)"; Rec."Net Change (LCY)")
            {
                ApplicationArea = All;
            }
            field("HISAudit Result"; Rec."HISAudit Result")
            {
                ApplicationArea = All;
            }
            field("HISNACE Code"; Rec."HISNACE Code")
            {
                ApplicationArea = All;
            }

        }
    }

    trigger OnOpenPage()
    var
        HISVendorFilter: Codeunit HISVendorFilter;
    begin
        HISVendorFilter.SetVendorFilter(Rec)
    end;

    var
        AttributeMgt: Codeunit HISAttributeMgt;
}
