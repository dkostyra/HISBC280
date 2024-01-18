tableextension 50055 HIStableextension50055 extends "Jobs Setup"
{
    // #1..54
    // 
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-11-09  stw     70           New Field "Ignore No. Series Job Template"
    //                         86           New Field Check Job Status Change
    //                         102          Changed Caption For Job Posting in Quote
    //                         154          New Field 50600 Def. Job Value Forecast Filter
    //                         174          New field 50000 "Item No. for Job Shipment" (Code20)
    //                         601          New Field: "Conf. rel. on close Job Card"
    //                         653          New Field "Allow Neg. Values in Forecast"
    //                         932          New field 50010 "Overhead surcharge %" (Decimal)
    // 014 2022-05-12  LUDU    1698         added Field "Absence repl. from last abs." ( (Inserted by DAKO)
    // 
    // ---------------------------------------------------------------
    // HÖRMANN INFORMATIONSSYSTEME GmbH
    // ---------------------------------------------------------------
    // No. Update  Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 HIS069  2020-XX-XX  DAKO    KVS1109      New Field "Upd. Unit Cost for Job Shipment"
    // 002 HIS336  2021-10-05  DAKO    HIS336       New Fields "Default Vendor Job Budget", "Default Ship-to Job Address"
    // 003 HIS376  2022-01-17  DAKO    HIS376       New Field "No. Ser. Job Shipment from SO"
    // 004 HIS378  2022-01-18  DAKO    HIS378       New Field "Fixed Budget on new PSP"
    // 005 HIS394  2022-03-25  DAKO    HIS394       New Field "Use HLG Job Fields"
    // 006 HIS     2023-01-05  DAKO                 New Field "GoldEd Job Template Code"
    // 007 HIS     2023-01-17  DAKO                 New Field "Adv. Payment Term from Job"
    // 008 HIS     2023-10-17  DAKO                 New Field "No Quote Check Job finish"
    fields
    {
        // modify("Job Posting in Quote")
        // {
        //     Caption = 'Default Job Posting in Status Quote';
        //     Description = 'KVS001: Changed Caption and Logic';
        // }
        field(50000; "HISItem No. for Job Shipment"; Code[20])
        {
            Caption = 'Item No. for Job Shipment';
            DataClassification = CustomerContent;
            Description = 'KVS001.stw';
            TableRelation = Item;
        }
        field(50001; "HISConf. Release Close Job Card"; Boolean)
        {
            Caption = 'Confirm Release On Close Job Card';
            DataClassification = CustomerContent;
            Description = 'KVS001.stw';
        }
        field(50002; "HISAllow Neg. Values in Forecast"; Boolean)
        {
            Caption = 'Allow Negative Values in Forecast';
            DataClassification = CustomerContent;
            Description = 'KVS001.stw';
        }
        field(50003; "HISAbsence repl. from last abs."; Boolean)
        {
            Caption = 'Absence replacement from last absence';
            DataClassification = CustomerContent;
            Description = 'KVS014.LUDU';
        }
        field(50010; "HISOverhead Surcharge %"; Decimal)
        {
            Caption = 'Overhead Surcharge %';
            DataClassification = CustomerContent;
            Description = 'KVS001.stw';
        }
        field(50020; "HISUpd. Unit Cost for Job Shipmt."; Boolean)
        {
            Caption = 'Upd. Unit Cost for Job Shipmt.';
            DataClassification = CustomerContent;
            Description = 'HIS069';
        }
        // field(50050; "HISGoldEd Job Template Code"; Code[20])
        // {
        //     Caption = 'GoldEd Job Template Code';
        //     DataClassification = ToBeClassified;
        //     Description = 'HIS';
        //     TableRelation = "Job Template".Code;
        // }
        field(50060; "HISAdv. Payment Term from Job"; Boolean)
        {
            Caption = 'Adv. Payment Term from Job';
            DataClassification = ToBeClassified;
            Description = 'HIS';
        }
        field(50070; "HISNo Quote Check Job finish"; Boolean)
        {
            Caption = 'No Quote Check Job finish';
            DataClassification = ToBeClassified;
            Description = 'HIS';
        }
        field(50100; "HISDefault Vendor Job Budget"; Code[20])
        {
            Caption = 'Default Vendor Job Budget';
            DataClassification = CustomerContent;
            Description = 'HIS336';
            TableRelation = Vendor;
        }
        field(50101; "HISDefault Ship-to Job Address"; Boolean)
        {
            Caption = 'Default Ship-to Job Address';
            DataClassification = CustomerContent;
            Description = 'HIS336';
        }
        field(50110; "HISNo. Ser. Job Shipment from SO"; Code[20])
        {
            Caption = 'No. Series for Job Shmpt. from Order';
            DataClassification = CustomerContent;
            Description = 'HIS376';
            TableRelation = "No. Series";
        }
        field(50111; "HISFixed Budget on new PSP"; Boolean)
        {
            Caption = 'Fixed Budget on New PSP';
            DataClassification = CustomerContent;
            Description = 'HIS378';
        }
        field(50112; "HISUse HLG Job Fields"; Boolean)
        {
            Caption = 'Use HLG Job Fields';
            DataClassification = CustomerContent;
            Description = 'HIS391';
        }
        field(50500; "HISIgnore No. Series Job Template"; Boolean)
        {
            Caption = 'Ignore No. Series Job Template';
            DataClassification = CustomerContent;
            Description = 'KVS001.stw';
        }
        field(50501; "HISBudget Block in Order"; Boolean)
        {
            Caption = 'Budget Block in Order';
            DataClassification = CustomerContent;
            Description = 'KVS001.stw';
        }
        field(50600; "HISDef. Job Value Forecast Filter"; Decimal)
        {
            AutoFormatExpression = '';
            AutoFormatType = 1;
            Caption = 'Default Job Order Value Forecast Filter';
            DataClassification = CustomerContent;
            Description = 'KVS006';
            MinValue = 0;
        }
    }
}

