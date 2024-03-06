#pragma implicitwith disable
pageextension 50088 "HISJobs Setup" extends "Jobs Setup"
{
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-12-06  stw     70           New Field "Ignore No. Series Job Template"
    //                         86           New Field Check Job Status Change
    //                         154          New Field Def. Job Value Forecast Filter
    //                         174          New field "Item No. for Job Shipment"
    //                         601          New Field: "Conf. rel. on close Job Card"
    //                         653          New Field: "Allow Neg. Values in Forecast"
    //                         825          Action added: AutoDimMapping
    //                         932          New field "Overhead surcharge %"
    // 014 2022-05-12  LUDU    1698         Added Field "Absence repl. from last abs."
    //
    // ---------------------------------------------------------------
    // HÖRMANN INFORMATIONSSYSTEME GmbH
    // ---------------------------------------------------------------
    // No. Update  Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 HIS069  2020-04-07  DAKO    KVS1109      New Field "Upd. Unit Cost for Job Shipment"
    // 002 HIS101  2020-07-29  DAKO    HWS1112      New Page Action "KWP Work Package Mapping"
    // 003 HIS336  2021-10-05  DAKO    HIS336       New Fields "Default Vendor Job Budget", "Default Ship-to Job Address"
    // 004 HIS376  2022-01-17  DAKO    HIS376       New Field "No. Serie Job Shipment from SO"
    // 005 HIS378  2022-01-18  DAKO    HIS378       New Field "Fixed Budget on new PSP"
    // 006 HIS394  2022-03-25  DAKO    HIS394       New Field "Use HLG Job Fields"
    // 007 HIS     2023-01-05  DAKO                 New Field "GoldEd Job Template Code"
    // 008 HIS     2023-01-17  DAKO                 New Field "Adv. Payment Term from Job"
    // 009 HIS     2023-10-17  DAKO                 New Field "No Quote Check Job finish"
    layout
    {
        addafter("Job WIP Nos.")
        {
            group("Hörmann")

            {
                Caption = 'Hörmann';
                field("HISNo. Ser. Job Shipment from SO"; Rec."HISNoSerJob Shipment from SO")
                {
                    ApplicationArea = All;
                    Description = 'HIS';
                }
                field("HISJob Shipment Nos."; Rec."KVSPSAJob Shipment Nos.")
                {
                    ApplicationArea = All;
                }
                field("HISPost. Job Shipment Nos."; Rec."KVSPSAPost. Job Shipment Nos.")
                {
                    ApplicationArea = All;
                }
                field("HISIgnore No. Series Job Template"; Rec."HISIgnoreNoSeries Job Template")
                {
                    ApplicationArea = All;
                    Description = 'KVS New';
                }
                field("HISBudget Block in Order"; Rec."HISBudget Block in Order")
                {
                    ApplicationArea = All;
                    Description = 'KVS New';
                }
                field("HISDef. Job Value Forecast Filter"; Rec."HISDefJobValue Forecast Filter")
                {
                    ApplicationArea = All;
                    Description = 'KVS New';
                }
                field("HISItem No. for Job Shipment"; Rec."HISItem No. for Job Shipment")
                {
                    ApplicationArea = All;
                    Description = 'KVS New';
                }
                field("HISConf. Release Close Job Card"; Rec."HISConfRelease Close Job Card")
                {
                    ApplicationArea = All;
                    Description = 'KVS New';
                }
                field("HISAllow Neg. Values in Forecast"; Rec."HISAllowNegValues in Forecast")
                {
                    ApplicationArea = All;
                    Description = 'KVS New';
                }
                field("HISOverhead Surcharge %"; Rec."HISOverhead Surcharge %")
                {
                    ApplicationArea = All;
                    Description = 'KVS New';
                }
                field("HISUpd. Unit Cost for Job Shipmt."; Rec."HISUpdUnitCost for Job Shipmt.")
                {
                    ApplicationArea = All;
                    Description = 'HIS';
                }
                field("HISDefault Vendor Job Budget"; Rec."HISDefault Vendor Job Budget")
                {
                    ApplicationArea = All;
                    Description = 'HIS';
                }
                field("HISDefault Ship-to Job Address"; Rec."HISDefault Ship-to Job Address")
                {
                    ApplicationArea = All;
                    Description = 'HIS';
                }
                field("HISFixed Budget on new PSP"; Rec."HISFixed Budget on new PSP")
                {
                    ApplicationArea = All;
                    Description = 'HIS';
                }
                field("HISAdv. Payment Term from Job"; Rec."HISAdv. Payment Term from Job")
                {
                    ApplicationArea = All;
                }
                field("HISUse HLG Job Fields"; Rec."HISUse HLG Job Fields")
                {
                    ApplicationArea = All;
                    Description = 'HIS';
                }
                field("HISNo Quote Check Job finish"; Rec."HISNo Quote Check Job finish")
                {
                    ApplicationArea = All;
                }
                field("HISAbsence repl. from last abs."; Rec."HISAbsenceReplfrom last abs.")
                {
                    ApplicationArea = All;
                    Description = 'HIS';
                }
            }
        }
    }
    actions
    {
        addfirst(Navigation)
        {
            action(HISAutoDimMapping)
            {
                ApplicationArea = All;
                Caption = 'Job automatic Dimension Mapping';
                Description = 'KVS New';
                Image = LinkAccount;
                Promoted = true;
                PromotedCategory = Process;
                RunObject = page "Job Automatic Dimension Mappin";
            }
            action("HISKWP Work Package Mapping")
            {
                ApplicationArea = All;
                Caption = 'KWP Work Package Mapping';
                Description = 'HIS';
                Image = MapDimensions;
            }
        }
    }
}

#pragma implicitwith restore
