pageextension 50057 HISpageextension50057 extends "Posted Purchase Credit Memo"
{
    // #1..53
    // 
    // ---------------------------------------------------------------
    // KUMAVISION
    // ECMModule
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-12-06  stw     246          Implemented ECM Back Again
    // 
    // ---------------------------------------------------------------
    // HÖRMANN INFORMATIONSSYSTEME GmbH
    // ---------------------------------------------------------------
    // No. Update  Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 002 HIS006  2019-09-26  DAKO                 New Fields added:
    //                                              - 50010 aWF - Project No.
    //                                              - 50011 aWF - Responsibility Center
    //                                              and some more
    // 003 HIS058  2020-02-05  DAKO    100050264    New Fields "Origin E-Mail Date", "Origin E-Mail Subject"
    // 004 HIS060  2020-03-17  DAKO    100050268    New Field "aWF Amount"
    // 005 HIS     2021-11-10  DAKO    (mfe 246)    Show FilePlan
    // 006 HIS     2022-10-20  DAKO                 New Fct. "SetVendorFilter"
    layout
    {
        addafter("Document Date")
        {
            field("HISPosting Description"; "Posting Description")
            {
                Description = 'HIS NEw';
                Editable = false;
            }
        }
        addafter("Purchase Order Type")
        {
            field("HISCampaign No."; "Campaign No.")
            {
                Description = 'HIS New';
                Editable = false;
            }
        }
        addafter(PurchCrMemoLines)
        {
            group(HISWorkflow)
            {
                Caption = 'Workflow';
                Description = 'HIS';
                field("HISaWF - Project No."; "aWF - Project No.")
                {
                    Description = 'HIS';
                    Editable = false;
                }
                field("HISaWF - Responsibility Center"; "aWF - Responsibility Center")
                {
                    Description = 'HIS';
                    Editable = false;
                }
                field("HISaWF Amount"; "aWF Amount")
                {
                    Description = 'HIS';
                }
                field("HISaWF Status Code"; "aWF Status Code")
                {
                    Description = 'HIS';
                }
                field("HISaWF Status Name"; "aWF Status Name")
                {
                    Description = 'HIS';
                }
                field("HISaWF Work Package Code"; "aWF Work Package Code")
                {
                    Description = 'HIS';
                }
                field("HISaWF Part Project Leader"; "aWF Part Project Leader")
                {
                    Description = 'HIS';
                }
            }
        }
        addafter("Applies-to Doc. No.")
        {
            field("HISOrigin E-Mail Date"; "Origin E-Mail Date")
            {
                Description = 'HIS New';
                Importance = Additional;
            }
            field("HISOrigin E-Mail Subject"; "Origin E-Mail Subject")
            {
                Description = 'HIS New';
                Importance = Additional;
            }
            field("HISInvoice Receipt No."; "Invoice Receipt No.")
            {
                Description = 'HIS NEw';
                Editable = false;
            }
            field("HISInvoice Amount"; "Invoice Amount")
            {
                Description = 'HIS New';
                Editable = false;
            }
            field("HISPayment Terms Code"; "Payment Terms Code")
            {
                Description = 'HIS New';
                Editable = false;
            }
            field("HISOPP Mandate ID"; "OPP Mandate ID")
            {
                Description = 'HIS New';
                Editable = false;
            }
        }
        addafter("Shipping and Payment")
        {
            part(QueryPart; HitlistByPart)
            {
                Caption = 'DMS-Documents';
                Description = 'ECM';
                Visible = false;
            }
        }
        addafter(Control1905767507)
        {
            part(FilePlan; FilePlan)
            {
                Caption = 'File Plan';
                Description = 'ECM';
                Visible = true;
            }
        }
    }

    var
        _ECMLoc_: Boolean;
        ECMManagementLoc: Codeunit "ECM Management";

    var
        _ECM_: Boolean;
        [InDataSet]
        FilePlanActive: Boolean;
        [InDataSet]
        QueryActive: Boolean;


        //Unsupported feature: Code Modification on "OnAfterGetRecord".

        //trigger OnAfterGetRecord()
        //>>>> ORIGINAL CODE:
        //begin
        /*
        PurchCorrectiveCrMemoExists := CancelledDocument.FindPurchCorrectiveCrMemo("No.");
        //<DC>
        if ContiniaLicenseMgt.HasLicenseAccessToDC then begin
        #4..7
        end else
          ApprovalFlowCode := '';
        //</DC>
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..10

        // START ECM001.stw
        if FilePlanActive then
          CurrPage.FilePlan.PAGE.InitECMBridge(TableName,GetPosition(false),0,0,false,CurrPage.ObjectId);
        if QueryActive then
          CurrPage.QueryPart.PAGE.InitECMBridge(TableName,GetPosition(false), 0,CurrPage.ObjectId);
        // STOP ECM001.stw
        */
        //end;


        //Unsupported feature: Code Insertion on "OnNextRecord".

        //trigger OnNextRecord()
        //Parameters and return type have not been exported.
        //begin
        /*
        // START ECM001.stw
        Next(Steps);
        if FilePlanActive then begin
          CurrPage.FilePlan.PAGE.InitECMBridge(TableName,GetPosition(false),0,0,true,CurrPage.ObjectId);
          CurrPage.FilePlan.PAGE.ArchiveActionFileplan();
        end;
        if QueryActive then begin
          CurrPage.QueryPart.PAGE.InitECMBridge(TableName,GetPosition(false),0,CurrPage.ObjectId);
          CurrPage.QueryPart.PAGE.QueryAction();
        end;
        exit(Steps);
        // STOP ECM001.stw
        */
        //end;


        //Unsupported feature: Code Insertion (VariableCollection) on "OnOpenPage".

        //trigger (Variable: _ECMLoc_)()
        //Parameters and return type have not been exported.
        //begin
        /*
        */
        //end;


        //Unsupported feature: Code Modification on "OnOpenPage".

        //trigger OnOpenPage()
        //>>>> ORIGINAL CODE:
        //begin
        /*
        SetSecurityFilterOnRespCenter;
        IsOfficeAddin := OfficeMgt.IsAvailable;
        IsFoundationEnabled := ApplicationAreaMgmtFacade.IsFoundationEnabled;
        #4..9
        SetRange("Advance Document Type","Advance Document Type"::" ");
        FilterGroup(0);
        // stop az01.mz
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..12

        // START ECM001.stw
        FilePlanActive := ECMManagementLoc.ECMActive(DATABASE::"Purch. Cr. Memo Hdr.",2);
        QueryActive := ECMManagementLoc.ECMActive(DATABASE::"Purch. Cr. Memo Hdr.",1);
        // STOP ECM001.stw

        // HIS.DAKO++
        SetVendorFilter;
        // HIS.DAKO--
        */
        //end;

    local procedure _HISFct_()
    begin
    end;

    local procedure SetVendorFilter()
    var
        rUserSetup: Record "User Setup";
        rPurchSetup: Record "Purchases & Payables Setup";
    begin
        rUserSetup.Get(UserId);
        if rUserSetup."All Vendors visible" then
            exit;
        rPurchSetup.Get;
        if rPurchSetup."Vendor Filter" <> '' then begin
            FilterGroup(2);
            SetFilter("Buy-from Vendor No.", rPurchSetup."Vendor Filter");
            FilterGroup(0);
        end;
    end;
}

