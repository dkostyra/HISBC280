#pragma implicitwith disable
pageextension 50125 HISpageextension50125 extends "Insurance Card"
{
    // #1..13
    //
    // ---------------------------------------------------------------
    // HÖRMANN INFORMATIONSSYSTEME GmbH
    // ---------------------------------------------------------------
    // No. Update  Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 HIS370  2021-12-16  DAKO    200062997    New Fields
    //                                              - 50000Scope of Coverage Code
    //                                              - 50001Period of Notice
    //                                              - 50002Scope of Coverage Description
    //                                              - 50003Insurance Broker Contact No.
    //                                              - 50004Insurance Broker Name
    //                                              - 50005Transaction No. Broker
    //                                              - 50006Necessary Messages
    //                                              - 50007Responsible Resource No.
    //                                              - 50008  Insurance Vendor Name
    //
    // ---------------------------------------------------------------
    // KUMAVISION AG
    // ---------------------------------------------------------------
    // No. Date        Dev  ToDo         Description
    // ---------------------------------------------------------------
    // 001 2022-04-08  MFE  1695         FilePlan added
    // 000 2022-07-14  MFE               Merged from NAV2016
    layout
    {
        //Unsupported feature: Code Insertion on ""Insurance Vendor No."(Control 8)".

        //trigger OnValidate()
        //Parameters and return type have not been exported.
        //begin
        /*
        // HIS370.DAKO++
        CurrPage.Update;
        // HIS370.DAKO--
        */
        //end;
        addafter("Insurance Vendor No.")
        {
            field("HISInsurance Vendor Name"; Rec."HISInsurance Vendor Name")
            {
                ApplicationArea = All;
                Description = 'HIS';
            }
            field("HISInsurance Broker Contact No."; Rec."HISInsurance Broker Contact No.")
            {
                ApplicationArea = All;
                Description = 'HIS';

                trigger OnValidate()
                begin
                    // HIS370.DAKO++
                    CurrPage.Update();
                    // HIS370.DAKO--
                end;
            }
            field("HISInsurance Broker Name"; Rec."HISInsurance Broker Name")
            {
                ApplicationArea = All;
                Description = 'HIS';
            }
            field(HISPolicyholder; Rec.HISPolicyholder)
            {
                ApplicationArea = All;
                Description = 'HIS';

                trigger OnValidate()
                begin
                    // HIS370.DAKO++
                    CurrPage.Update();
                    // HIS370.DAKO--
                end;
            }
            field("HISPolicyholder Name"; Rec."HISPolicyholder Name")
            {
                ApplicationArea = All;
                Description = 'HIS';
            }
        }
        addafter("Expiration Date")
        {
            field("HISPeriod of Notice"; Rec."HISPeriod of Notice")
            {
                ApplicationArea = All;
                Description = 'HIS';
            }
            field(HISStatus; Rec.HISStatus)
            {
                ApplicationArea = All;
                Description = 'HIS';
            }
            group(HISDetails)
            {
                Caption = 'Details';
            }
        }
        addafter("Policy No.")
        {
            field("HISTransaction No. Broker"; Rec."HISTransaction No. Broker")
            {
                ApplicationArea = All;
                Description = 'HIS';
            }
            field("HISNecessary Messages"; Rec."HISNecessary Messages")
            {
                ApplicationArea = All;
                Description = 'HIS';
            }
        }
        addafter("Policy Coverage")
        {
            field("HISScope of Coverage Code"; Rec."HISScope of Coverage Code")
            {
                ApplicationArea = All;
            }
        }
        addafter("Last Date Modified")
        {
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
                Visible = false;
            }
            field("HISTime of Message Text"; Rec."HISTime of Message Text")
            {
                ApplicationArea = All;
                Description = 'HIS';
            }
            field("HISScope of Coverage Description"; Rec."HISScope of Coverage Description")
            {
                ApplicationArea = All;
                Description = 'HIS';
                Importance = Additional;
                MultiLine = true;
            }
        }
        addafter(Posting)
        {
            part(Control50017; "HISInsurance Scope of Cov. Sub")
            {
                ApplicationArea = All;
                SubPageLink = Code = field("No.");
                SubPageView = sorting(Code, "Line No.");
            }
            part(Control50018; "HISInsurance Text")
            {
                ApplicationArea = All;
                SubPageLink = Code = field("No.");
                SubPageView = sorting("Table No.", Code, "Line No.")
                              where("Table No." = const(50039));
            }
        }
        addfirst(factboxes)
        {
            // ToDo : ECM File Plan Integration
            // part(FilePlan; HISFilePlan)
            // {
            //     Caption = 'File Plan';
            //     Description = 'KVS Visible TRUE';
            //     Visible = FilePlanActive;
            // }
        }
        addafter(Control1905767507)
        {
            part(Control50024; "Vendor Details FactBox")
            {
                ApplicationArea = All;
                Description = 'HIS';
                SubPageLink = "No." = field("Insurance Vendor No.");
                Visible = false;
            }
            part(Control50023; "Vendor Statistics FactBox")
            {
                ApplicationArea = All;
                Description = 'HIS';
                SubPageLink = "No." = field("Insurance Vendor No.");
                Visible = true;
            }
            part(Control50022; "Vendor Hist. Buy-from FactBox")
            {
                ApplicationArea = All;
                Description = 'v';
                SubPageLink = "No." = field("Insurance Vendor No.");
                Visible = true;
            }
        }
    }

    //Unsupported feature: Code Insertion on "OnAfterGetRecord".

    //trigger OnAfterGetRecord()
    //begin
    /*
    // Stop KVS001
    if FilePlanActive then
      CurrPage.FilePlan.PAGE.InitECMBridge(TableName,GetPosition(false),0,0,false,CurrPage.ObjectId);
    // Stop KVS001
    */
    //end;

    //Unsupported feature: Code Insertion on "OnNextRecord".

    //trigger OnNextRecord()
    //Parameters and return type have not been exported.
    //begin
    /*
    // Stop KVS001
    Next(Steps);
    if FilePlanActive then begin
      CurrPage.FilePlan.PAGE.InitECMBridge(TableName,GetPosition(false),0,0,true,CurrPage.ObjectId);
      CurrPage.FilePlan.PAGE.ArchiveActionFileplan();
    end;
    exit(Steps);
    // Stop KVS001
    */
    //end;

    //Unsupported feature: Code Insertion on "OnOpenPage".

    //trigger OnOpenPage()
    //begin
    /*
    // Start KVS001
    FilePlanActive := GeneralLib.ECMActive(ECMBridge.GetTableID(TableName),2);
    // Stop KVS001
    */
    //end;
}

#pragma implicitwith restore
