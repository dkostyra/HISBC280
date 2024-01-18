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
            field("HISInsurance Vendor Name"; "Insurance Vendor Name")
            {
                Description = 'HIS';
            }
            field("HISInsurance Broker Contact No."; "Insurance Broker Contact No.")
            {
                Description = 'HIS';

                trigger OnValidate()
                begin
                    // HIS370.DAKO++
                    CurrPage.Update;
                    // HIS370.DAKO--
                end;
            }
            field("HISInsurance Broker Name"; "Insurance Broker Name")
            {
                Description = 'HIS';
            }
            field(HISPolicyholder; Policyholder)
            {
                Description = 'HIS';

                trigger OnValidate()
                begin
                    // HIS370.DAKO++
                    CurrPage.Update;
                    // HIS370.DAKO--
                end;
            }
            field("HISPolicyholder Name"; "Policyholder Name")
            {
                Description = 'HIS';
            }
        }
        addafter("Expiration Date")
        {
            field("HISPeriod of Notice"; "Period of Notice")
            {
                Description = 'HIS';
            }
            field(HISStatus; Status)
            {
                Description = 'HIS';
            }
            group(HISDetails)
            {
                Caption = 'Details';
            }
        }
        addafter("Policy No.")
        {
            field("HISTransaction No. Broker"; "Transaction No. Broker")
            {
                Description = 'HIS';
            }
            field("HISNecessary Messages"; "Necessary Messages")
            {
                Description = 'HIS';
            }
        }
        addafter("Policy Coverage")
        {
            field("HISScope of Coverage Code"; "Scope of Coverage Code")
            {
            }
        }
        addafter("Last Date Modified")
        {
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
                Visible = false;
            }
            field("HISTime of Message Text"; "Time of Message Text")
            {
                Description = 'HIS';
            }
            field("HISScope of Coverage Description"; "Scope of Coverage Description")
            {
                Description = 'HIS';
                Importance = Additional;
                MultiLine = true;
            }
        }
        addafter(Posting)
        {
            part(Control50017; "Insurance Scope of Cov. Sub")
            {
                SubPageLink = Code = FIELD ("No.");
                SubPageView = SORTING (Code, "Line No.");
            }
            part(Control50018; "Insurance Text")
            {
                SubPageLink = Code = FIELD ("No.");
                SubPageView = SORTING ("Table No.", Code, "Line No.")
                              WHERE ("Table No." = CONST (50039));
            }
        }
        addfirst(FactBoxes)
        {
            part(FilePlan; FilePlan)
            {
                Caption = 'File Plan';
                Description = 'KVS Visible TRUE';
                Visible = FilePlanActive;
            }
        }
        addafter(Control1905767507)
        {
            part(Control50024; "Vendor Details FactBox")
            {
                Description = 'HIS';
                SubPageLink = "No." = FIELD ("Insurance Vendor No.");
                Visible = false;
            }
            part(Control50023; "Vendor Statistics FactBox")
            {
                Description = 'HIS';
                SubPageLink = "No." = FIELD ("Insurance Vendor No.");
                Visible = true;
            }
            part(Control50022; "Vendor Hist. Buy-from FactBox")
            {
                Description = 'v';
                SubPageLink = "No." = FIELD ("Insurance Vendor No.");
                Visible = true;
            }
        }
    }

    var
        _ECM_: Boolean;
        GeneralLib: Codeunit "ECM Management";
        ECMBridge: Codeunit ECMBridge;
        [InDataSet]
        FilePlanActive: Boolean;
        [InDataSet]
        QueryActive: Boolean;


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

