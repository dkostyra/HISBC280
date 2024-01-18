pageextension 50118 HISpageextension50118 extends "Purchase Order Archive"
{
    // #1..47
    // 
    // ---------------------------------------------------------------
    // KUMAVISION
    // ECMModule
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-12-03  stw     600          Implemented ECM Back Again
    // 
    // ---------------------------------------------------------------
    // HÖRMANN INFORMATIONSSYSTEME GmbH
    // ---------------------------------------------------------------
    // No. Update  Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 HIS006  2019-09-26  DAKO                 New Fields added:
    //                                              - 50010 aWF - Project No.
    //                                              - 50011 aWF - Responsibility Center
    // 002 HIS060  2020-03-17  DAKO    100050268    New Field "aWF Amount"
    // 003 HIS275  2021-06-14  DAKO    200047823    New Field "Posting Description"
    // 004 HIS     2021-11-10  DAKO    (LUDU 600)   Added FilePlan and DMS Documents
    // 005 HIS     2022-10-20  DAKO                 New Fct. "SetVendorFilter"
    layout
    {
        addafter(Status)
        {
            field("HISPosting Description"; "Posting Description")
            {
                Description = 'HIS New';
            }
        }
        addafter(PurchLinesArchive)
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
        addafter("Interaction Exist")
        {
            field("HISCreated by"; "Created by")
            {
                Description = 'HIS New';
            }
            field("HISCreated on"; "Created on")
            {
                Description = 'HIS New';
            }
            field("HISChanged by"; "Changed by")
            {
                Description = 'HIS New';
            }
            field("HISChanged on"; "Changed on")
            {
                Description = 'HIS New';
            }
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


        //Unsupported feature: Code Insertion on "OnAfterGetRecord".

        //trigger OnAfterGetRecord()
        //begin
        /*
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
        IsBuyFromCountyVisible := FormatAddress.UseCounty("Buy-from Country/Region Code");
        IsPayToCountyVisible := FormatAddress.UseCounty("Pay-to Country/Region Code");
        IsShipToCountyVisible := FormatAddress.UseCounty("Ship-to Country/Region Code");
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..3

        // START ECM001.stw
        FilePlanActive := ECMManagementLoc.ECMActive(DATABASE::"Purchase Header Archive",2);
        QueryActive := ECMManagementLoc.ECMActive(DATABASE::"Purchase Header Archive",1);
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

