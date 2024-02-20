#pragma implicitwith disable
pageextension 50280 HISpageextension50280 extends KVSKBAUserSetupCard
{
    // #1..27
    //
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-11-23  stw     86           Job Status Change Allowance
    //                         102          New Field Allow Job Posting Quote Change
    //                         131          Field shown: "SAP Interface Administrator"
    //                         283          New Fields: "Allow Sales Posting wo Job No.","Allow Purch Posting wo Job No."
    //                         209          New Field: "Compliance Officer"
    //                         906          new field: "Company Location Code"
    //                         922          new fields:
    //                                       - 50600 Edit Job Closing (Boolean)
    //                                       - 50601 Edit Job Sales Correction (Boolean)
    //                         922          new field:
    //                                       - 50602 Set Job Status to Completed (Boolean)
    //                         1306         New Field "Update Prices in Entries"
    //
    // ---------------------------------------------------------------
    // HÖRMANN INFORMATIONSSYSTEME GmbH
    // ---------------------------------------------------------------
    // No. Update  Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 HIS017  2019-11-04  DAKO  100044966      New Field "Allow Purch.-Order Release"
    //                                               New Field "Allow Purch. Inv. Release"
    layout
    {
        addafter(KUMAVISION)
        {
            group("Hörmann")
            {
                Caption = 'Hörmann';
                Description = 'KVS New';
                field("HISAllow Job Status Change"; Rec."HISAllow Job Status Change")
                {
                    ApplicationArea = All;
                    Description = 'KVS New';
                }
                field(HISAllowJobPostingQuoteChange; Rec.HISAllowJobPostingQuoteChange)
                {
                    ApplicationArea = All;
                    Description = 'KVS New';
                }
                field("HISSAP Interface Administrator"; Rec."HISSAP Interface Administrator")
                {
                    ApplicationArea = All;
                    Description = 'KVS New';
                }
                field(HISAllowSalesPostingwoJobNo; Rec.HISAllowSalesPostingwoJobNo)
                {
                    ApplicationArea = All;
                    Description = 'KVS New';
                }
                field("HISAllowPurchPostingwoJob No."; Rec."HISAllowPurchPostingwoJob No.")
                {
                    ApplicationArea = All;
                    Description = 'KVS New';
                }
                field("HISCompliance Officer"; Rec."HISCompliance Officer")
                {
                    ApplicationArea = All;
                    Description = 'KVS New';
                }
                field("HISAllow Purch. Order Release"; Rec."HISAllow Purch. Order Release")
                {
                    ApplicationArea = All;
                    Description = 'KVS New';
                }
                field(HISAllowPurchInvoiceRelease; Rec.HISAllowPurchInvoiceRelease)
                {
                    ApplicationArea = All;
                    Description = 'KVS New';
                }
                field("HISCompany Location Code"; Rec."HISCompany Location Code")
                {
                    ApplicationArea = All;
                    Description = 'KVS New';
                }
                field("HISEdit Job Closing"; Rec."HISEdit Job Closing")
                {
                    ApplicationArea = All;
                    Description = 'KVS New';
                }
                field("HISEdit Job Sales Correction"; Rec."HISEdit Job Sales Correction")
                {
                    ApplicationArea = All;
                    Description = 'KVS New';
                }
                field("HISSet Job Status to Completed"; Rec."HISSet Job Status to Completed")
                {
                    ApplicationArea = All;
                    Description = 'KVS New';
                }
                field("HISUpdate Prices In Entries"; Rec."HISUpdate Prices In Entries")
                {
                    ApplicationArea = All;
                    Description = 'KVS New';
                }
                field("HISAllow Equipment License"; Rec."HISAllow Equipment License")
                {
                    ApplicationArea = All;
                    Description = 'HIS';
                }
                field("HISAllow Equipment OccSafety"; Rec."HISAllow Equipment OccSafety")
                {
                    ApplicationArea = All;
                    Description = 'HIS';
                }
                field("HISEquipment Admin"; Rec."HISEquipment Admin")
                {
                    ApplicationArea = All;
                    Description = 'HIS';
                }
                field("HISAllow aWF To-Do deletion"; Rec."HISAllow aWF To-Do deletion")
                {
                    ApplicationArea = All;
                    Description = 'HIS';
                }
            }
        }
    }
}

#pragma implicitwith restore
