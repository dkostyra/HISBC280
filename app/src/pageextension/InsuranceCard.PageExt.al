pageextension 50125 "HISInsurance Card" extends "Insurance Card"
{
    layout
    {

        modify("Insurance Vendor No.")
        {
            trigger OnAfterValidate()
            begin
                CurrPage.Update();
            end;
        }



        addafter("Insurance Vendor No.")
        {
            field("HISInsurance Vendor Name"; Rec."HISInsurance Vendor Name")
            {
                ApplicationArea = All;
                DrillDown = false;
            }
            field(HISInsuranceBrokerContactNo; Rec.HISInsuranceBrokerContactNo)
            {
                ApplicationArea = All;
                trigger OnValidate()
                begin
                    CurrPage.Update();
                end;
            }
            field("HISInsurance Broker Name"; Rec."HISInsurance Broker Name")
            {
                ApplicationArea = All;
                DrillDown = false;
            }
            field(HISPolicyholder; Rec.HISPolicyholder)
            {
                ApplicationArea = All;

                trigger OnValidate()
                begin
                    CurrPage.Update();
                end;
            }
            field("HISPolicyholder Name"; Rec."HISPolicyholder Name")
            {
                ApplicationArea = All;
                DrillDown = false;
            }
        }
        addafter("Expiration Date")
        {
            field("HISPeriod of Notice"; Rec."HISPeriod of Notice")
            {
                ApplicationArea = All;
            }
            field(HISStatus; Rec.HISStatus)
            {
                ApplicationArea = All;

            }
        }
        addbefore(Posting)
        {
            group(HISDetails)
            {
                Caption = 'Details';
            }
        }
        movefirst(HISDetails; "Insurance Type", "Policy No.", "Search Description", "Annual Premium", "Policy Coverage", Blocked, "Last Date Modified")
        addafter("Policy No.")
        {
            field("HISTransaction No. Broker"; Rec."HISTransaction No. Broker")
            {
                ApplicationArea = All;
            }
            field("HISNecessary Messages"; Rec."HISNecessary Messages")
            {
                ApplicationArea = All;
            }
        }
        addafter("Policy Coverage")
        {
            field("HISScope of Coverage Code"; Rec."HISScope of Coverage Code")
            {
                ApplicationArea = All;
            }
        }
        addafter("Last Date Modified")
        {
            field("HISResponsible Resource No."; Rec."HISResponsible Resource No.")
            {
                ApplicationArea = All;
            }
            field("HISResponsible Resource Name"; Rec."HISResponsible Resource Name")
            {
                ApplicationArea = All;
                DrillDown = false;
            }
            field("HISTime of Message"; Rec."HISTime of Message")
            {
                ApplicationArea = All;
                Visible = false;
            }
            field("HISTime of Message Text"; Rec."HISTime of Message Text")
            {
                ApplicationArea = All;
            }
            field(HISScopeofCoverageDescription; Rec.HISScopeofCoverageDescription)
            {
                ApplicationArea = All;
                Importance = Additional;
                MultiLine = true;
            }
        }
        addafter(Posting)
        {
            part("HISInsurance Scope of Cov. Sub"; "HISInsurance Scope of Cov. Sub")
            {
                ApplicationArea = All;
                SubPageLink = Code = field("No.");
                SubPageView = sorting(Code, "Line No.");
            }
            // TODO: Nicht kompilierbar
            //part("HISInsurance Text"; "HISInsurance Text")
            part(HISInsuranceTextPart; HISInsuranceTextPart)
            {
                ApplicationArea = All;
                SubPageLink = Code = field("No.");
                SubPageView = sorting("Table No.", Code, "Line No.")
                              where("Table No." = const(5628));
            }
        }

        addafter(Control1905767507)
        {
            part(VendorDetailsFactBox; "Vendor Details FactBox")
            {
                ApplicationArea = All;
                SubPageLink = "No." = field("Insurance Vendor No.");
                Visible = false;
            }
            part(VendorStatisticsFactBox; "Vendor Statistics FactBox")
            {
                ApplicationArea = All;
                SubPageLink = "No." = field("Insurance Vendor No.");
                Visible = true;
            }
            part(VendorHistBuyFromFactBox; "Vendor Hist. Buy-from FactBox")
            {
                ApplicationArea = All;
                SubPageLink = "No." = field("Insurance Vendor No.");
                Visible = true;
            }
        }
        addfirst(factboxes)
        {
            part(Preview; HISHtmlEditPrevInsuranceText)
            {
                ApplicationArea = All;
                Caption = 'Formatted Preview';
                ShowFilter = false;
                Provider = HISInsuranceTextPart;
                SubPageLink = "Table No." = const(5628),
                    Code = field(Code),
                    "Line No." = field("Line No.");
            }
        }
    }
}
