pageextension 50161 "HISPurchase Quotes" extends "Purchase Quotes"
{
    layout
    {
        addafter("Location Code")
        {
            field("HISResponsibility Center"; Rec."Responsibility Center")
            {
                ApplicationArea = All;
            }
        }
        addafter("Currency Code")
        {
            field("HISBid Deadline"; Rec."HISBid Deadline")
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
        addlast(Control1)
        {
            field("HISaWF - Project No."; Rec."HISaWF - Project No.")
            {
                ApplicationArea = All;
                Visible = false;
            }
            field("HISaWF - Responsibility Center"; Rec."HISaWF - Responsibility Center")
            {
                ApplicationArea = All;
                Visible = false;
            }
            field("HISaWF Amount"; Rec."HISaWF Amount")
            {
                ApplicationArea = All;
                Visible = false;
            }
            field("HISaWF Status Code"; Rec."HISaWF Status Code")
            {
                ApplicationArea = All;
                Visible = false;
            }
            field("HISaWF Status Name"; Rec."HISaWF Status Name")
            {
                ApplicationArea = All;
                Visible = false;
            }
            field("HISaWF Work Package Code"; Rec."HISaWF Work Package Code")
            {
                ApplicationArea = All;
                Visible = false;
            }
            field("HISaWF Part Project Leader"; Rec."HISaWF Part Project Leader")
            {
                ApplicationArea = All;
                Visible = false;
            }
            field("HISaWF Archive"; Rec."HISaWF Archive")
            {
                ApplicationArea = All;
                Visible = false;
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

