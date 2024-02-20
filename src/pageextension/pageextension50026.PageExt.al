#pragma implicitwith disable
pageextension 50026 HISpageextension50026 extends "Purchase Quote"
{
    // #1..111
    //
    // ---------------------------------------------------------------
    // KUMAVISION
    // ECMModule
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-12-13  stw     1594         Implemented ECM Back Again
    // 002 2022-11-09  mfe     hoer46-38    move ECM-Init from OnNewRecord to OnAfterGetRecord.
    //
    // ---------------------------------------------------------------
    // HÖRMANN INFORMATIONSSYSTEME GmbH
    // ---------------------------------------------------------------
    // No. Update  Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 HIS135  2020-10-13  DAKO    KT1298       New Field "Ship-to Customer No.", "Ship-to Customer Address Code", "Ship-to Vendor No.", "Ship-to Vendor Address Code"
    // 002 HIS146  2020-10-29  DAKO    HIS146       New Field "HISCustomer Reference"
    //                                              Field Finish Entry
    // 004 HIS     2022-10-20  DAKO                 New Fct. "SetVendorFilter"
    // 005 HIS     2023-02-16  DAKO                 New Field "Bid Deadline", "Vendor Quote No.", "Vendor Authorization No"
    layout
    {
        modify(ShippingOptionWithLocation)
        {
            OptionCaption = 'Default (Company Address),Location,Customer Address,Custom Address';
        }
        addafter("Document Date")
        {
            field("HISBid Deadline"; Rec."HISBid Deadline")
            {
                ApplicationArea = All;
            }
        }
        addafter("Requested Receipt Date")
        {
            field("HISVendor Authorization No."; Rec."Vendor Authorization No.")
            {
                ApplicationArea = All;
            }
            field("HISVendor Quote No."; Rec."HISVendor Quote No.")
            {
                ApplicationArea = All;
            }
        }
        addafter("Assigned User ID")
        {
            field("HISFinish Entry"; Rec.HISFinishEntry)
            {
                ApplicationArea = All;
            }
        }
        addafter("Payment Reference")
        {
            field("HISCustomer Reference"; Rec."HISCustomer Reference")
            {
                ApplicationArea = All;
                Description = 'HIS New';
            }
        }
        addafter("Invoice Details")
        {
            group(HISWorkflow)
            {
                Caption = 'Workflow';
                Description = 'HIS New';
                field("HISaWF - Project No."; Rec."HISaWF - Project No.")
                {
                    ApplicationArea = All;
                    Description = 'HIS New';
                    Editable = false;
                }
                field("HISaWF - Responsibility Center"; Rec."HISaWF - Responsibility Center")
                {
                    ApplicationArea = All;
                    Description = 'HIS New';
                    Editable = false;
                }
                field("HISaWF Amount"; Rec."HISaWF Amount")
                {
                    ApplicationArea = All;
                    Description = 'HIS New';
                }
                field("HISaWF Status Code"; Rec."HISaWF Status Code")
                {
                    ApplicationArea = All;
                    Description = 'HIS New';
                }
                field("HISaWF Status Name"; Rec."HISaWF Status Name")
                {
                    ApplicationArea = All;
                    Description = 'HIS New';
                }
                field("HISaWF Work Package Code"; Rec."HISaWF Work Package Code")
                {
                    ApplicationArea = All;
                    Description = 'HIS New';
                }
                field("HISaWF Part Project Leader"; Rec."HISaWF Part Project Leader")
                {
                    ApplicationArea = All;
                    Description = 'HIS New';
                }
            }
        }
        addfirst(Control57)
        {
            group(HISControl50007)
            {
                ShowCaption = false;
                Visible = ShipToOptions = ShipToOptions::"Custom Address";
                field("HISShip-to Vendor No."; Rec."HISShip-to Vendor No.")
                {
                    ApplicationArea = All;
                    Description = 'HIS New';
                }
                field("HISShip-to Vendor Address Code"; Rec."HISShip-to Vendor Address Code")
                {
                    ApplicationArea = All;
                    Description = 'HIS New';
                }
            }
        }
        addafter(Control55)
        {
            group(HISControl50008)
            {
                ShowCaption = false;
                Visible = ShipToOptions = ShipToOptions::"Custom Address";
                field("HISSell-to Customer No."; Rec."Sell-to Customer No.")
                {
                    ApplicationArea = All;
                    Caption = 'Customer';
                }
                field("HISShip-to Code"; Rec."Ship-to Code")
                {
                    ApplicationArea = All;
                }
            }
        }
        // addafter("Foreign Trade")
        // {
        //     part(QueryPart; HitlistByPart)
        //     {
        //         Caption = 'DMS-Documents';
        //         Description = 'ECM';
        //         Visible = false;
        //     }
        // }
        // addafter(Control1905767507)
        // {
        //     part(FilePlan; FilePlan)
        //     {
        //         Caption = 'File Plan';
        //         Description = 'ECM';
        //         Visible = true;
        //     }
        // }
        // moveafter("Ship-to Address 2"; "Ship-to City")
    }
    //ECMManagementLoc: Codeunit "ECM Management";
    // ToDo : ECM File Plan Integration, HitListByPart

    //Unsupported feature: Property Modification (OptionString) on "ShipToOptions(Variable 1014)".

    //var
    //>>>> ORIGINAL VALUE:
    //ShipToOptions : "Default (Company Address)",Location,"Custom Address";
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //ShipToOptions : "Default (Company Address)",Location,"Customer Address","Custom Address";
    //Variable type has not been exported.

    var
        txtConfDelShippingAddress: Label 'Do you want to keep then existing Shipping Address?';

    //Unsupported feature: Code Modification on "OnAfterGetRecord".

    //trigger OnAfterGetRecord()
    //>>>> ORIGINAL CODE:
    //begin
    /*
    CalculateCurrentShippingAndPayToOption;
    */
    //end;
    //>>>> MODIFIED CODE:
    //begin
    /*
    CalculateCurrentShippingAndPayToOption;

    // START ECM002.mfe
    if FilePlanActive then
      CurrPage.FilePlan.PAGE.InitECMBridge(TableName,GetPosition(false),0,0,false,CurrPage.ObjectId);
    if QueryActive then
      CurrPage.QueryPart.PAGE.InitECMBridge(TableName,GetPosition(false), 0,CurrPage.ObjectId);
    // STOP ECM002.mfe
    */
    //end;

    //Unsupported feature: Code Insertion on "OnModifyRecord".

    //trigger OnModifyRecord(): Boolean
    //begin
    /*
    // START ECM001.stw
    if QueryActive then begin
      CurrPage.QueryPart.PAGE.InitECMBridge(TableName,GetPosition(false), 0,CurrPage.ObjectId);
      CurrPage.QueryPart.PAGE.QueryAction;
    end;
    // STOP ECM001.stw
    */
    //end;

    //Unsupported feature: Code Modification on "OnNewRecord".

    //trigger OnNewRecord(BelowxRec: Boolean)
    //>>>> ORIGINAL CODE:
    //begin
    /*
    "Responsibility Center" := UserMgt.GetPurchasesFilter;

    if (not DocNoVisible) and ("No." = '') then
      SetBuyFromVendorFromFilter;

    CalculateCurrentShippingAndPayToOption;
    */
    //end;
    //>>>> MODIFIED CODE:
    //begin
    /*
    #1..6

    // START ECM001.stw + ECM002.mfe
    // Move to OnAfterGetRecord!
    // IF FilePlanActive THEN
    //  CurrPage.FilePlan.PAGE.InitECMBridge(TABLENAME,GETPOSITION(FALSE),0,0,FALSE,CurrPage.OBJECTID);
    // IF QueryActive THEN
    //  CurrPage.QueryPart.PAGE.InitECMBridge(TABLENAME,GETPOSITION(FALSE), 0,CurrPage.OBJECTID);
    // STOP ECM001.stw + ECM002.mfe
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
    if UserMgt.GetPurchasesFilter <> '' then begin
      FilterGroup(2);
      SetRange("Responsibility Center",UserMgt.GetPurchasesFilter);
    #4..12
    // start zpe-001.mkl
    IsComplianceActive := ModuleMgtZPE.IsComplianceActive;
    // stop zpe-001.mkl
    */
    //end;
    //>>>> MODIFIED CODE:
    //begin
    /*
    #1..15

    // START ECM001.stw
    FilePlanActive := ECMManagementLoc.ECMActive(DATABASE::"Purchase Header",2);
    QueryActive := ECMManagementLoc.ECMActive(DATABASE::"Purchase Header",1);
    // STOP ECM001.stw
    // HIS.DAKO++
    SetVendorFilter;
    // HIS.DAKO--
    */
    //end;

    //Unsupported feature: Code Modification on "ValidateShippingOption(PROCEDURE 8)".

    //procedure ValidateShippingOption();
    //Parameters and return type have not been exported.
    //>>>> ORIGINAL CODE:
    //begin
    /*
    case ShipToOptions of
      ShipToOptions::"Default (Company Address)",
      ShipToOptions::"Custom Address":
        Validate("Location Code",'');
      ShipToOptions::Location:
        Validate("Location Code");
    end;
    */
    //end;
    //>>>> MODIFIED CODE:
    //begin
    /*
    #1..3
          Validate("Location Code",'');
    #5..7
    // HIS.DAKO++
    if ShipToOptions = ShipToOptions::"Custom Address" then
      ClearFieldsOnValidateShippingOption;
    // HIS.DAKO--
    */
    //end;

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

    local procedure ClearFieldsOnValidateShippingOption()
    begin
        if (Rec."Ship-to Name" <> '') or
           (Rec."Ship-to Address" <> '') or
           (Rec."Ship-to Contact" <> '') then
            if not Confirm(txtConfDelShippingAddress, true) then begin
                Rec."Ship-to Name" := '';
                Rec."Ship-to Name 2" := '';
                //"Ship-to Name 3" := '';
                Rec."Ship-to Address" := '';
                Rec."Ship-to Address 2" := '';
                Rec."Ship-to Post Code" := '';
                Rec."Ship-to City" := '';
                Rec."Ship-to Country/Region Code" := '';
                Rec."Ship-to County" := '';
                Rec."Ship-to Contact" := '';
            end;
    end;
}

#pragma implicitwith restore
