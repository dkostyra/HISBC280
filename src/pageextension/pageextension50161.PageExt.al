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
    // 001 2021-11-30  stw     286          New Field "Finish Entry"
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
            field("HISResponsibility Center"; "Responsibility Center")
            {
            }
        }
        addafter("Currency Code")
        {
            field("HISBid Deadline"; "Bid Deadline")
            {
            }
            field("HISVendor Quote No."; "Vendor Quote No.")
            {
            }
        }
        addafter(Status)
        {
            field("HISFinish Entry"; "Finish Entry")
            {
                Description = 'KVS NEw';
            }
            field("HISaWF - Project No."; "aWF - Project No.")
            {
                Visible = false;
            }
            field("HISaWF - Responsibility Center"; "aWF - Responsibility Center")
            {
                Visible = false;
            }
            field("HISaWF Amount"; "aWF Amount")
            {
                Visible = false;
            }
            field("HISaWF Status Code"; "aWF Status Code")
            {
                Visible = false;
            }
            field("HISaWF Status Name"; "aWF Status Name")
            {
                Visible = false;
            }
            field("HISaWF Work Package Code"; "aWF Work Package Code")
            {
                Visible = false;
            }
            field("HISaWF Part Project Leader"; "aWF Part Project Leader")
            {
                Visible = false;
            }
            field("HISaWF Archive"; "aWF Archive")
            {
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
        FilePlanActive: Boolean;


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

