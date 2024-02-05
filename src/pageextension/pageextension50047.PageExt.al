#pragma implicitwith disable
pageextension 50047 HISpageextension50047 extends "User Setup"
{
    // #1..25
    //
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-12-06  stw     86           Job Status Change Allowance
    //                         102          New Field Allow Job Posting Quote Change
    //                         0131         Field shown: "SAP Interface Administrator"
    //                         283          New Fields: "Allow Sales Posting wo Job No.","Allow Purch Posting wo Job No."
    //                         209          New Field: "Compliance Officer"
    //                         906          New Field "Company Location Code"
    //                         922          new fields:
    //                                       - 50600 Edit Job Closing (Boolean)
    //                                       - 50601 Edit Job Sales Correction (Boolean)
    //                         922          new field:
    //                                      - 50602 Set Job Status to Completed (Boolean)
    //                         1306         New Field "Update Prices in Entries"
    //
    // ---------------------------------------------------------------
    // HÖRMANN INFORMATIONSSYSTEME GmbH
    // ---------------------------------------------------------------
    // No. Update  Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 HIS017  2019-11-04  DAKO    100044966    New Field "Allow Purch.-Order Release"
    //                                              New Field "Allow Purch. Inv. Release"
    // 002 HIS113  2020-08-18  DAKO    100058505    New Field "User Full Name"
    // 003 HIS194  2021-02-01  DAKO    200044074    New Field "Allow aWF To-do deletion"
    // 004 HIS308  2021-07-29  DAKO    200054345    New Field "Equipment Admin"
    // 005 HIS318  2021-08-04  DAKO    KT1508       New Field "Cost Center Filter ZDE"
    // 006 HIS432  2022-04-27  DAKO    200071870    New Field "Allow Equipment License"
    // 007 HIS434  2022-04-29  DAKO    200071870+   New Field "Allow Equipment OccSafety"
    // 008 HIS446  2022-06-13  DAKO    200073650    New Field "HISResponsibility Center Filter"
    // 009 HIS     2022-10-19  DAKO                 New Field "All Vendors visible"
    layout
    {
        addafter("User ID")
        {
            field("HISUser Full Name"; Rec."HISUser Full Name")
            {
                ApplicationArea = All;
                Description = 'HIS NEw';
                DrillDown = false;
            }
        }
        addafter("Allow Posting To")
        {
            field("HISAllow Purch. Order Release"; Rec."HISAllow Purch. Order Release")
            {
                ApplicationArea = All;
                Description = 'HIS NEw';
            }
            field("HISAllow Purch. Invoice Release"; Rec."HISAllow Purch. Invoice Release")
            {
                ApplicationArea = All;
                Description = 'HIS New';
            }
            field("HISAllow aWF To-Do deletion"; Rec."HISAllow aWF To-Do deletion")
            {
                ApplicationArea = All;
                Description = 'HIS New';
            }
        }
        addafter("Service Resp. Ctr. Filter")
        {
            field("HISResponsibility Center Filter"; Rec."HISResponsibility Center Filter")
            {
                ApplicationArea = All;
            }
        }
        addafter("Time Sheet Admin.")
        {
            field("HISCost Center Filter ZDE"; Rec."HISCost Center Filter ZDE")
            {
                ApplicationArea = All;
                Description = 'HIS New';
            }

            field("HISAllow Job Status Change"; Rec."HISAllow Job Status Change")
            {
                ApplicationArea = All;
                Description = 'KVS New';
            }
            field("HISAllow Job Posting Quote Change"; Rec."HISAllow Job Posting Quote Change")
            {
                ApplicationArea = All;
                Description = 'KVS New';
            }
            field("HISSAP Interface Administrator"; Rec."HISSAP Interface Administrator")
            {
                ApplicationArea = All;
                Description = 'KVS New';
            }
            field("HISAllow Sales Posting wo Job No."; Rec."HISAllow Sales Posting wo Job No.")
            {
                ApplicationArea = All;
                Description = 'KVS New';
            }
            field("HISAllow Purch Posting wo Job No."; Rec."HISAllow Purch Posting wo Job No.")
            {
                ApplicationArea = All;
                Description = 'KVS New';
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
            field("HISCompliance Officer"; Rec."HISCompliance Officer")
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
                Visible = false;
            }
            field("HISAll Vendors visible"; Rec."HISAll Vendors visible")
            {
                ApplicationArea = All;
            }
        }
    }
}

#pragma implicitwith restore
