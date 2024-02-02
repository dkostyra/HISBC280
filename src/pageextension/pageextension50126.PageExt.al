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
                Description = 'HIS';
            }
        }
        addafter("Insurance Vendor No.")
        {
            field("HISInsurance Vendor Name"; Rec."HISInsurance Vendor Name")
            {
                Description = 'HIS';
            }
        }
        addafter("Search Description")
        {
            field("HISScope of Coverage Code"; Rec."HISScope of Coverage Code")
            {
                Description = 'HIS';
            }
            field("HISPeriod of Notice"; Rec."HISPeriod of Notice")
            {
                Description = 'HIS';
            }
            field("HISScope of Coverage Description"; Rec."HISScope of Coverage Description")
            {
                Description = 'HIS';
            }
            field("HISInsurance Broker Contact No."; Rec."HISInsurance Broker Contact No.")
            {
                Description = 'HIS';
            }
            field("HISInsurance Broker Name"; Rec."HISInsurance Broker Name")
            {
                Description = 'HIS';
                Visible = false;
            }
            field("HISTransaction No. Broker"; Rec."HISTransaction No. Broker")
            {
                Description = 'HIS';
            }
            field("HISResponsible Resource No."; Rec."HISResponsible Resource No.")
            {
                Description = 'HIS';
            }
            field("HISResponsible Resource Name"; Rec."HISResponsible Resource Name")
            {
                Description = 'HIS';
            }
            field("HISTime of Message"; Rec."HISTime of Message")
            {
                Description = 'HIS';
            }
            field(HISStatus; Rec.HISStatus)
            {
                Description = 'HIS';
            }
            field(HISPolicyholder; Rec.HISPolicyholder)
            {
                Description = 'HIS';
            }
            field("HISPolicyholder Name"; Rec."HISPolicyholder Name")
            {
                Description = 'HIS';
            }
            field("HISTotal Value Insured"; Rec."Total Value Insured")
            {
                Description = 'HIS';
            }
            field(HISBlocked; Rec.Blocked)
            {
                Description = 'HIS';
            }
            field("HISAnnual Premium"; Rec."Annual Premium")
            {
                Description = 'HIS';
            }
            field("HISExpiration Date"; Rec."Expiration Date")
            {
                Description = 'HIS';
            }
            field("HISEffective Date"; Rec."Effective Date")
            {
                Description = 'HIS';
            }
        }
    }
}

#pragma implicitwith restore

