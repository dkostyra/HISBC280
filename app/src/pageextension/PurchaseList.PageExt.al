pageextension 50030 HISPurchaseList extends "Purchase List"
{
    layout
    {
        addafter("Posting Date")
        {
            field("HISPosting Description"; Rec."Posting Description")
            {
                ApplicationArea = All;

                Visible = false;
            }
        }
        addafter("Currency Code")
        {
            field("HISCalc. Order No."; Rec."HISCalc. Order No.")
            {
                ApplicationArea = All;
            }
            field("HISaWF - Project No."; Rec."HISaWF - Project No.")
            {
                ApplicationArea = All;

                Visible = false;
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

                Visible = false;
            }
            field("HISaWF Part Project Leader"; Rec."HISaWF Part Project Leader")
            {
                ApplicationArea = All;

                Visible = false;
            }
            field("HISaWF Amount"; Rec."HISaWF Amount")
            {
                ApplicationArea = All;

                Visible = false;
            }
            field("HISaWF - Responsibility Center"; Rec."HISaWF - Responsibility Center")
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

