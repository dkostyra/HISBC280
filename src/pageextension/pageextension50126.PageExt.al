#pragma implicitwith disable
pageextension 50126 HISpageextension50126 extends "Insurance List"
{
    // #1..13
    //
    // HIS: New Fields inserted
    layout
    {
        addafter("No.")
        {
            field("HISPolicy No."; Rec."Policy No.")
            {
                ApplicationArea = All;
                Description = 'HIS';
            }
        }
        addafter("Insurance Vendor No.")
        {
            field("HISInsurance Vendor Name"; Rec."HISInsurance Vendor Name")
            {
                ApplicationArea = All;
                Description = 'HIS';
            }
        }
        addafter("Search Description")
        {
            field("HISScope of Coverage Code"; Rec."HISScope of Coverage Code")
            {
                ApplicationArea = All;
                Description = 'HIS';
            }
            field("HISPeriod of Notice"; Rec."HISPeriod of Notice")
            {
                ApplicationArea = All;
                Description = 'HIS';
            }
            field("HISScope of Coverage Description"; Rec."HISScope of Coverage Description")
            {
                ApplicationArea = All;
                Description = 'HIS';
            }
            field("HISInsurance Broker Contact No."; Rec."HISInsurance Broker Contact No.")
            {
                ApplicationArea = All;
                Description = 'HIS';
            }
            field("HISInsurance Broker Name"; Rec."HISInsurance Broker Name")
            {
                ApplicationArea = All;
                Description = 'HIS';
                Visible = false;
            }
            field("HISTransaction No. Broker"; Rec."HISTransaction No. Broker")
            {
                ApplicationArea = All;
                Description = 'HIS';
            }
            field("HISResponsible Resource No."; Rec."HISResponsible Resource No.")
            {
                ApplicationArea = All;
                Description = 'HIS';
            }
            field("HISResponsible Resource Name"; Rec."HISResponsible Resource Name")
            {
                ApplicationArea = All;
                Description = 'HIS';
            }
            field("HISTime of Message"; Rec."HISTime of Message")
            {
                ApplicationArea = All;
                Description = 'HIS';
            }
            field(HISStatus; Rec.HISStatus)
            {
                ApplicationArea = All;
                Description = 'HIS';
            }
            field(HISPolicyholder; Rec.HISPolicyholder)
            {
                ApplicationArea = All;
                Description = 'HIS';
            }
            field("HISPolicyholder Name"; Rec."HISPolicyholder Name")
            {
                ApplicationArea = All;
                Description = 'HIS';
            }
            field("HISTotal Value Insured"; Rec."Total Value Insured")
            {
                ApplicationArea = All;
                Description = 'HIS';
            }
            field(HISBlocked; Rec.Blocked)
            {
                ApplicationArea = All;
                Description = 'HIS';
            }
            field("HISAnnual Premium"; Rec."Annual Premium")
            {
                ApplicationArea = All;
                Description = 'HIS';
            }
            field("HISExpiration Date"; Rec."Expiration Date")
            {
                ApplicationArea = All;
                Description = 'HIS';
            }
            field("HISEffective Date"; Rec."Effective Date")
            {
                ApplicationArea = All;
                Description = 'HIS';
            }
        }
    }
}

#pragma implicitwith restore
