pageextension 50280 HISKVSKBAUserSetupCard extends KVSKBAUserSetupCard
{
    layout
    {
        addafter(KUMAVISION)
        {
            group("Hörmann")
            {
                Caption = 'Hörmann', Locked = true;

                field("HISAllow Job Status Change"; Rec."HISAllow Job Status Change")
                {
                    ApplicationArea = All;
                }
                field(HISAllowJobPostingQuoteChange; Rec.HISAllowJobPostingQuoteChange)
                {
                    ApplicationArea = All;
                }
                field("HISSAP Interface Administrator"; Rec."HISSAP Interface Administrator")
                {
                    ApplicationArea = All;
                }
                field(HISAllowSalesPostingwoJobNo; Rec.HISAllowSalesPostingwoJobNo)
                {
                    ApplicationArea = All;
                }
                field("HISAllowPurchPostingwoJob No."; Rec."HISAllowPurchPostingwoJob No.")
                {
                    ApplicationArea = All;
                }
                field("HISCompliance Officer"; Rec."HISCompliance Officer")
                {
                    ApplicationArea = All;
                }
                field("HISAllow Purch. Order Release"; Rec."HISAllow Purch. Order Release")
                {
                    ApplicationArea = All;
                }
                field(HISAllowPurchInvoiceRelease; Rec.HISAllowPurchInvoiceRelease)
                {
                    ApplicationArea = All;
                }
                field("HISCompany Location Code"; Rec."HISCompany Location Code")
                {
                    ApplicationArea = All;
                }
                field("HISEdit Job Closing"; Rec."HISEdit Job Closing")
                {
                    ApplicationArea = All;
                }
                field("HISEdit Job Sales Correction"; Rec."HISEdit Job Sales Correction")
                {
                    ApplicationArea = All;
                }
                field("HISSet Job Status to Completed"; Rec."HISSet Job Status to Completed")
                {
                    ApplicationArea = All;
                }
                field("HISUpdate Prices In Entries"; Rec."HISUpdate Prices In Entries")
                {
                    ApplicationArea = All;
                }
                field("HISAllow Equipment License"; Rec."HISAllow Equipment License")
                {
                    ApplicationArea = All;
                }
                field("HISAllow Equipment OccSafety"; Rec."HISAllow Equipment OccSafety")
                {
                    ApplicationArea = All;
                }
                field("HISEquipment Admin"; Rec."HISEquipment Admin")
                {
                    ApplicationArea = All;
                }
                field("HISAllow aWF To-Do deletion"; Rec."HISAllow aWF To-Do deletion")
                {
                    ApplicationArea = All;
                }
            }
        }
    }
}
