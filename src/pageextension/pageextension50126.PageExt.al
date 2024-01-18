pageextension 50126 HISpageextension50126 extends "Insurance List"
{
    // #1..13
    // 
    // HIS: New Fields inserted
    layout
    {
        addafter("No.")
        {
            field("HISPolicy No."; "Policy No.")
            {
                Description = 'HIS';
            }
        }
        addafter("Insurance Vendor No.")
        {
            field("HISInsurance Vendor Name"; "Insurance Vendor Name")
            {
                Description = 'HIS';
            }
        }
        addafter("Search Description")
        {
            field("HISScope of Coverage Code"; "Scope of Coverage Code")
            {
                Description = 'HIS';
            }
            field("HISPeriod of Notice"; "Period of Notice")
            {
                Description = 'HIS';
            }
            field("HISScope of Coverage Description"; "Scope of Coverage Description")
            {
                Description = 'HIS';
            }
            field("HISInsurance Broker Contact No."; "Insurance Broker Contact No.")
            {
                Description = 'HIS';
            }
            field("HISInsurance Broker Name"; "Insurance Broker Name")
            {
                Description = 'HIS';
                Visible = false;
            }
            field("HISTransaction No. Broker"; "Transaction No. Broker")
            {
                Description = 'HIS';
            }
            field("HISResponsible Resource No."; "Responsible Resource No.")
            {
                Description = 'HIS';
            }
            field("HISResponsible Resource Name"; "Responsible Resource Name")
            {
                Description = 'HIS';
            }
            field("HISTime of Message"; "Time of Message")
            {
                Description = 'HIS';
            }
            field(HISStatus; Status)
            {
                Description = 'HIS';
            }
            field(HISPolicyholder; Policyholder)
            {
                Description = 'HIS';
            }
            field("HISPolicyholder Name"; "Policyholder Name")
            {
                Description = 'HIS';
            }
            field("HISTotal Value Insured"; "Total Value Insured")
            {
                Description = 'HIS';
            }
            field(HISBlocked; Blocked)
            {
                Description = 'HIS';
            }
            field("HISAnnual Premium"; "Annual Premium")
            {
                Description = 'HIS';
            }
            field("HISExpiration Date"; "Expiration Date")
            {
                Description = 'HIS';
            }
            field("HISEffective Date"; "Effective Date")
            {
                Description = 'HIS';
            }
        }
    }
}

