pageextension 50126 "HISInsurance List" extends "Insurance List"
{
    layout
    {
        addafter("No.")
        {
            field("HISPolicy No."; Rec."Policy No.")
            {
                ApplicationArea = All;
            }
        }
        addafter("Insurance Vendor No.")
        {
            field("HISInsurance Vendor Name"; Rec."HISInsurance Vendor Name")
            {
                ApplicationArea = All;
            }
        }
        addlast(Control1)
        {
            field("HISScope of Coverage Code"; Rec."HISScope of Coverage Code")
            {
                ApplicationArea = All;
            }
            field("HISPeriod of Notice"; Rec."HISPeriod of Notice")
            {
                ApplicationArea = All;
            }
            field(HISScopeofCoverageDescription; Rec.HISScopeofCoverageDescription)
            {
                ApplicationArea = All;
            }
            field(HISInsuranceBrokerContactNo; Rec.HISInsuranceBrokerContactNo)
            {
                ApplicationArea = All;
            }
            field("HISInsurance Broker Name"; Rec."HISInsurance Broker Name")
            {
                ApplicationArea = All;
                Visible = false;
            }
            field("HISTransaction No. Broker"; Rec."HISTransaction No. Broker")
            {
                ApplicationArea = All;
            }
            field("HISResponsible Resource No."; Rec."HISResponsible Resource No.")
            {
                ApplicationArea = All;
            }
            field("HISResponsible Resource Name"; Rec."HISResponsible Resource Name")
            {
                ApplicationArea = All;
            }
            field("HISTime of Message"; Rec."HISTime of Message")
            {
                ApplicationArea = All;
            }
            field(HISStatus; Rec.HISStatus)
            {
                ApplicationArea = All;
            }
            field(HISPolicyholder; Rec.HISPolicyholder)
            {
                ApplicationArea = All;
            }
            field("HISPolicyholder Name"; Rec."HISPolicyholder Name")
            {
                ApplicationArea = All;
            }
            field("HISTotal Value Insured"; Rec."Total Value Insured")
            {
                ApplicationArea = All;
            }
            field(HISBlocked; Rec.Blocked)
            {
                ApplicationArea = All;
            }
            field("HISAnnual Premium"; Rec."Annual Premium")
            {
                ApplicationArea = All;
            }
            field("HISExpiration Date"; Rec."Expiration Date")
            {
                ApplicationArea = All;
            }
            field("HISEffective Date"; Rec."Effective Date")
            {
                ApplicationArea = All;
            }
        }
    }
}
