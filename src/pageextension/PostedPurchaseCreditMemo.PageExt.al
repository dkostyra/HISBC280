#pragma implicitwith disable
pageextension 50057 "HISPosted Purchase Credit Memo" extends "Posted Purchase Credit Memo"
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
            field("HISPosting Description"; Rec."Posting Description")
            {
                ApplicationArea = All;
                Description = 'HIS NEw';
                Editable = false;
            }
        }

        addafter(PurchCrMemoLines)
        {
            group(HISWorkflow)
            {
                Caption = 'Workflow';
                Description = 'HIS';
                field("HISaWF - Project No."; Rec."HISaWF - Project No.")
                {
                    ApplicationArea = All;
                    Description = 'HIS';
                    Editable = false;
                }
                field("HISaWF - Responsibility Center"; Rec."HISaWF - Responsibility Center")
                {
                    ApplicationArea = All;
                    Description = 'HIS';
                    Editable = false;
                }
                field("HISaWF Amount"; Rec."HISaWF Amount")
                {
                    ApplicationArea = All;
                    Description = 'HIS';
                }
                field("HISaWF Status Code"; Rec."HISaWF Status Code")
                {
                    ApplicationArea = All;
                    Description = 'HIS';
                }
                field("HISaWF Status Name"; Rec."HISaWF Status Name")
                {
                    ApplicationArea = All;
                    Description = 'HIS';
                }
                field("HISaWF Work Package Code"; Rec."HISaWF Work Package Code")
                {
                    ApplicationArea = All;
                    Description = 'HIS';
                }
                field("HISaWF Part Project Leader"; Rec."HISaWF Part Project Leader")
                {
                    ApplicationArea = All;
                    Description = 'HIS';
                }
            }
        }
        addafter("Applies-to Doc. No.")
        {
            field("HISOrigin E-Mail Date"; Rec."HISOrigin E-Mail Date")
            {
                ApplicationArea = All;
                Description = 'HIS New';
                Importance = Additional;
            }
            field("HISOrigin E-Mail Subject"; Rec."HISOrigin E-Mail Subject")
            {
                ApplicationArea = All;
                Description = 'HIS New';
                Importance = Additional;
            }
            // field("HISInvoice Receipt No."; Rec."Invoice Receipt No.")
            // {
            //     Description = 'HIS NEw';
            //     Editable = false;
            // }
            // field("HISInvoice Amount"; Rec."Invoice Amount")
            // {
            //     Description = 'HIS New';
            //     Editable = false;
            // }
            field("HISPayment Terms Code"; Rec."Payment Terms Code")
            {
                ApplicationArea = All;
                Description = 'HIS New';
                Editable = false;
            }
            field("HISOPP Mandate ID"; Rec."OPP Mandate ID")
            {
                ApplicationArea = All;
                Description = 'HIS New';
                Editable = false;
            }
        }
        // ToDo : ECM File Plan integration, HitListByPart
        // addafter("Shipping and Payment")
        // {
        //     part(QueryPart; HISHitlistByPart)
        //     {
        //         Caption = 'DMS-Documents';
        //         Description = 'ECM';
        //         Visible = false;
        //     }
        // }
        // addafter(Control1905767507)
        // {
        //     part(FilePlan; HISFilePlan)
        //     {
        //         Caption = 'File Plan';
        //         Description = 'ECM';
        //         Visible = true;
        //     }
        // }
    }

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
        rPurchSetup: Record "Purchases & Payables Setup";
        rUserSetup: Record "User Setup";
    begin
        rUserSetup.Get(UserId);
        if rUserSetup."HISAll Vendors visible" then
            exit;
        rPurchSetup.Get();
        if rPurchSetup."HISVendor Filter" <> '' then begin
            Rec.FilterGroup(2);
            Rec.SetFilter("Buy-from Vendor No.", rPurchSetup."HISVendor Filter");
            Rec.FilterGroup(0);
        end;
    end;
}

#pragma implicitwith restore
