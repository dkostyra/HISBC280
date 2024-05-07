pageextension 50057 "HISPosted Purchase Credit Memo" extends "Posted Purchase Credit Memo"
{
    layout
    {
        addafter("Document Date")
        {
            field("HISPosting Description"; Rec."Posting Description")
            {
                ApplicationArea = All;
                Editable = false;
            }
        }
        addafter(KVSKBAPurchaseOrderType)
        {
            field("HISCampaign No."; Rec."Campaign No.")
            {
                ApplicationArea = All;
                Editable = false;
            }
        }

        addafter(PurchCrMemoLines)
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
        addafter("Applies-to Doc. No.")
        {
            field("HISOrigin E-Mail Date"; Rec."HISOrigin E-Mail Date")
            {
                ApplicationArea = All;
                Importance = Additional;
            }
            field("HISOrigin E-Mail Subject"; Rec."HISOrigin E-Mail Subject")
            {
                ApplicationArea = All;
                Importance = Additional;
            }
            field("HISPayment Terms Code"; Rec."Payment Terms Code")
            {
                ApplicationArea = All;
                Editable = false;
            }
            field("HISOPP Mandate ID"; Rec."OPP Mandate ID")
            {
                ApplicationArea = All;
                Editable = false;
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
