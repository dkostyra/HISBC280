pageextension 50088 HISpageextension50088 extends "Jobs Setup"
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
            field("HISNo. Ser. Job Shipment from SO"; "No. Ser. Job Shipment from SO")
            {
                Description = 'HIS';
            }
            field("HISJob Shipment Nos."; "Job Shipment Nos.")
            {
            }
            field("HISPost. Job Shipment Nos."; "Post. Job Shipment Nos.")
            {
            }
            group("Hörmann")
            {
                Caption = 'Hörmann';
                field("HISIgnore No. Series Job Template"; "Ignore No. Series Job Template")
                {
                    Description = 'KVS New';
                }
                field("HISBudget Block in Order"; "Budget Block in Order")
                {
                    Description = 'KVS New';
                }
                field("HISDef. Job Value Forecast Filter"; "Def. Job Value Forecast Filter")
                {
                    Description = 'KVS New';
                }
                field("HISItem No. for Job Shipment"; "Item No. for Job Shipment")
                {
                    Description = 'KVS New';
                }
                field("HISConf. Release Close Job Card"; "Conf. Release Close Job Card")
                {
                    Description = 'KVS New';
                }
                field("HISAllow Neg. Values in Forecast"; "Allow Neg. Values in Forecast")
                {
                    Description = 'KVS New';
                }
                field("HISOverhead Surcharge %"; "Overhead Surcharge %")
                {
                    Description = 'KVS New';
                }
                field("HISUpd. Unit Cost for Job Shipmt."; "Upd. Unit Cost for Job Shipmt.")
                {
                    Description = 'HIS';
                }
                field("HISDefault Vendor Job Budget"; "Default Vendor Job Budget")
                {
                    Description = 'HIS';
                }
                field("HISDefault Ship-to Job Address"; "Default Ship-to Job Address")
                {
                    Description = 'HIS';
                }
                field("HISFixed Budget on new PSP"; "Fixed Budget on new PSP")
                {
                    Description = 'HIS';
                }
                field("HISAdv. Payment Term from Job"; "Adv. Payment Term from Job")
                {
                }
                field("HISUse HLG Job Fields"; "Use HLG Job Fields")
                {
                    Description = 'HIS';
                }
                field("HISNo Quote Check Job finish"; "No Quote Check Job finish")
                {
                }
                field("HISAbsence repl. from last abs."; "Absence repl. from last abs.")
                {
                    Description = 'HIS';
                }
                field("HISGoldEd Job Template Code"; "GoldEd Job Template Code")
                {
                }
            }
        }
    }
    actions
    {

        addfirst(navigation)
        {
            action(HISAutoDimMapping)
            {
                Caption = 'Job automatic Dimension Mapping';
                Description = 'KVS New';
                Image = LinkAccount;
                Promoted = true;
                PromotedCategory = Process;
                RunObject = Page "Job Automatic Dimension Mappin";
            }
            action("HISKWP Work Package Mapping")
            {
                Caption = 'KWP Work Package Mapping';
                Description = 'HIS';
                Image = MapDimensions;
            }
        }
    }
}

