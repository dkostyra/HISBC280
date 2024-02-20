#pragma implicitwith disable
pageextension 50161 HISpageextension50161 extends "Purchase Quotes"
{
    // #1..36
    //
    // ---------------------------------------------------------------
    // KUMAVISION
    // ECMModule
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-11-30  stw     774, 956     Implemented ECM Back Again
    //
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-11-30  stw     286          New Field HISFinishEntry
    //
    // ---------------------------------------------------------------
    // KUMAVISION AG
    // ---------------------------------------------------------------
    // No. Update  Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 HIS     2021-11-10  DAKO    (LUDU 774)   Added FilePlan
    // 002 HIS     2022-10-26  DAKO    GoLive       SetVendorFilter
    // 003 HIS     2023-02-16  DAKO                 aWF Fields inserted, "Bid Deadline", "Vendor Quote No.", Responsibility Center"
    layout
    {
        addafter("Location Code")
        {
            field("HISResponsibility Center"; Rec."Responsibility Center")
            {
                ApplicationArea = All;
            }
        }
        addafter("Currency Code")
        {
            field("HISBid Deadline"; Rec."HISBid Deadline")
            {
                ApplicationArea = All;
            }
            field("HISVendor Quote No."; Rec."HISVendor Quote No.")
            {
                ApplicationArea = All;
            }
        }
        addafter(Status)
        {
            field("HISFinish Entry"; Rec.HISFinishEntry)
            {
                ApplicationArea = All;
                Description = 'KVS NEw';
            }
            field("HISaWF - Project No."; Rec."HISaWF - Project No.")
            {
                ApplicationArea = All;
                Visible = false;
            }
            field("HISaWF - Responsibility Center"; Rec."HISaWF - Responsibility Center")
            {
                ApplicationArea = All;
                Visible = false;
            }
            field("HISaWF Amount"; Rec."HISaWF Amount")
            {
                ApplicationArea = All;
                Visible = false;
            }
            field("HISaWF Status Code"; Rec."HISaWF Status Code")
            {
                ApplicationArea = All;
                Visible = false;
            }
            field("HISaWF Status Name"; Rec."HISaWF Status Name")
            {
                ApplicationArea = All;
                Visible = false;
            }
            field("HISaWF Work Package Code"; Rec."HISaWF Work Package Code")
            {
                ApplicationArea = All;
                Visible = false;
            }
            field("HISaWF Part Project Leader"; Rec."HISaWF Part Project Leader")
            {
                ApplicationArea = All;
                Visible = false;
            }
            field("HISaWF Archive"; Rec."HISaWF Archive")
            {
                ApplicationArea = All;
                Visible = false;
            }
        }
        // ToDo : ECM File Plan Integration
        // addafter(Control1905767507)
        // {
        //     part(FilePlan; HISFilePlan)
        //     {
        //         Caption = 'File Plan';
        //         Description = 'ECM';
        //     }
        //}
    }

    // var
    //     _ECM_: Boolean;
    //     FilePlanActive: Boolean;
    //ECMManagementLoc: Codeunit "HISECM Management";

    //Unsupported feature: Code Modification on "OnAfterGetCurrRecord".

    //trigger OnAfterGetCurrRecord()
    //>>>> ORIGINAL CODE:
    //begin
    /*
    SetControlAppearance;
    CurrPage.IncomingDocAttachFactBox.PAGE.LoadDataFromRecord(Rec);
    */
    //end;
    //>>>> MODIFIED CODE:
    //begin
    /*
    SetControlAppearance;
    CurrPage.IncomingDocAttachFactBox.PAGE.LoadDataFromRecord(Rec);

    // START ECM001.stw
    if FilePlanActive then begin
      CurrPage.FilePlan.PAGE.InitECMBridge(TableName,GetPosition(false),0,0,true,CurrPage.ObjectId);
      CurrPage.FilePlan.PAGE.ArchiveActionFileplan();
    end;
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

    CopyBuyFromVendorFilter;
    */
    //end;
    //>>>> MODIFIED CODE:
    //begin
    /*
    #1..3

    // START ECM001.stw
    FilePlanActive := ECMManagementLoc.ECMActive(DATABASE::"Purchase Header",2);
    // STOP ECM001.stw

    // HIS.DAKO++
    SetVendorFilter;
    // HIS.DAKO--
    */
    //end;

    local procedure _HIS_()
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
