pageextension 50280 HISpageextension50280 extends "User Setup Card"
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
                field("HISAllow Job Status Change"; "Allow Job Status Change")
                {
                    Description = 'KVS New';
                }
                field("HISAllow Job Posting Quote Change"; "Allow Job Posting Quote Change")
                {
                    Description = 'KVS New';
                }
                field("HISSAP Interface Administrator"; "SAP Interface Administrator")
                {
                    Description = 'KVS New';
                }
                field("HISAllow Sales Posting wo Job No."; "Allow Sales Posting wo Job No.")
                {
                    Description = 'KVS New';
                }
                field("HISAllow Purch Posting wo Job No."; "Allow Purch Posting wo Job No.")
                {
                    Description = 'KVS New';
                }
                field("HISCompliance Officer"; "Compliance Officer")
                {
                    Description = 'KVS New';
                }
                field("HISAllow Purch. Order Release"; "Allow Purch. Order Release")
                {
                    Description = 'KVS New';
                }
                field("HISAllow Purch. Invoice Release"; "Allow Purch. Invoice Release")
                {
                    Description = 'KVS New';
                }
                field("HISCompany Location Code"; "Company Location Code")
                {
                    Description = 'KVS New';
                }
                field("HISEdit Job Closing"; "Edit Job Closing")
                {
                    Description = 'KVS New';
                }
                field("HISEdit Job Sales Correction"; "Edit Job Sales Correction")
                {
                    Description = 'KVS New';
                }
                field("HISSet Job Status to Completed"; "Set Job Status to Completed")
                {
                    Description = 'KVS New';
                }
                field("HISUpdate Prices In Entries"; "Update Prices In Entries")
                {
                    Description = 'KVS New';
                }
                field("HISAllow Equipment License"; "Allow Equipment License")
                {
                    Description = 'HIS';
                }
                field("HISAllow Equipment OccSafety"; "Allow Equipment OccSafety")
                {
                    Description = 'HIS';
                }
                field("HISEquipment Admin"; "Equipment Admin")
                {
                    Description = 'HIS';
                }
                field("HISAllow aWF To-Do deletion"; "Allow aWF To-Do deletion")
                {
                    Description = 'HIS';
                }
            }
        }
    }
}

