pageextension 50163 HISpageextension50163 extends "Purchase Invoices"
{
    // #1..41
    // 
    // ---------------------------------------------------------------
    // KUMAVISION
    // ECMModule
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-11-30  stw     600,956      Implemented ECM Back Again
    // 
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-11-30  stw     286          New Field "Finish Entry"
    // 
    // ---------------------------------------------------------------
    // HÖRMANN INFORMATIONSSYSTEME GmbH
    // ---------------------------------------------------------------
    // No. Update  Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 HIS080  2020-05-11   DAKO   100054386    New Field "Purchase Order Type"
    // 002 HIS145  2020-10-28   DAKO   100054357    New Field "aWF Status Name"
    // 003 HIS207  2021-02-12   DAKO   200045674    New Field "Posting Description"
    // 004 HIS324  2021-08-05   DAKO   200054560    New Field "Pmt. Discount Date"
    // 005 HIS     2021-11-10   DAKO   (LUDU 600)   Added FilePlan
    // 006 HIS     2022-10-26   DAKO   GoLive       SetVendorFilter
    layout
    {
        addafter("Buy-from Vendor Name")
        {
            field("HISPosting Description"; "Posting Description")
            {
                Description = 'HIS New';
            }
        }
        addafter("Purchaser Code")
        {
            field("HISPurchase Order Type"; "Purchase Order Type")
            {
                Description = 'HIS New';
            }
            field("HISCalc. Order No."; "Calc. Order No.")
            {
            }
        }
        addafter(Status)
        {
            field("HISaWF Status Name"; "aWF Status Name")
            {
                Description = 'HIS New';
            }
        }
        addafter("Payment Discount %")
        {
            field("HISPmt. Discount Date"; "Pmt. Discount Date")
            {
                Description = 'HIS New';
            }
        }
        addafter(Amount)
        {
            field("HISFinish Entry"; "Finish Entry")
            {
                Description = 'KVS New';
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
        GeneralLib: Codeunit "General Lib";


        //Unsupported feature: Code Modification on "OnAfterGetCurrRecord".

        //trigger OnAfterGetCurrRecord()
        //>>>> ORIGINAL CODE:
        //begin
        /*
        SetControlAppearance;
        CurrPage.IncomingDocAttachFactBox.PAGE.LoadDataFromRecord(Rec);

        // Contextual Power BI FactBox: send data to filter the report in the FactBox: (SourceTableFildToCompare,QueryName/FieldName)
        CurrPage."Power BI Report FactBox".PAGE.SetCurrentListSelection("No.",false,PowerBIVisible);
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..5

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

        JobQueueActive := PurchasesPayablesSetup.JobQueueActive;

        CopyBuyFromVendorFilter;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..5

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

