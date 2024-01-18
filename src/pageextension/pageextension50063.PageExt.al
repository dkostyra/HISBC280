pageextension 50063 HISpageextension50063 extends "Posted Purchase Credit Memos"
{
    // #1..19
    // 
    // ---------------------------------------------------------------
    // KUMAVISION
    // ECMModule
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-12-06  stw     774          Implemented ECM Back Again
    // 
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-12-06  stw     679          New Field: "Pre-Assigned No."
    // 
    // ---------------------------------------------------------------
    // HÖRMANN INFORMATIONSSYSTEME GmbH
    // ---------------------------------------------------------------
    // No. Update  Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 HIS010  2019-09-30  DAKO                 Field added: "Vendor Cr. Memo No."
    // 002 HIS080  2020-05-11  DAKO   100054386     New Field "Purchase Order Type" 003
    // 003 HIS089  2020-06-15  DAKO   100056100     New Field "Posting Description"
    // 004 HIS     2021-11-10  DAKO   (LUDU 774)    added FilePlan
    // 005 HIS     2022-10-20  DAKO                 New Fct. "SetVendorFilter"
    layout
    {
        addafter("No.")
        {
            field("HISVendor Cr. Memo No."; "Vendor Cr. Memo No.")
            {
                Description = 'HIS New';
            }
        }
        addafter("Posting Date")
        {
            field("HISPosting Description"; "Posting Description")
            {
                Description = 'HIS NEw';
            }
            field("HISPurchase Order Type"; "Purchase Order Type")
            {
                Description = 'HIS New';
            }
        }
        addafter("Applies-to Doc. Type")
        {
            field("HISPre-Assigned No."; "Pre-Assigned No.")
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


        //Unsupported feature: Code Modification on "OnAfterGetCurrRecord".

        //trigger OnAfterGetCurrRecord()
        //>>>> ORIGINAL CODE:
        //begin
        /*
        CurrPage.IncomingDocAttachFactBox.PAGE.LoadDataFromRecord(Rec);
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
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
        HasFilters := GetFilters <> '';
        SetSecurityFilterOnRespCenter;
        if HasFilters and not Find then
        #4..10
        SetRange("Advance Document Type","Advance Document Type"::" ");
        FilterGroup(0);
        // stop az01.mz
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..13

        // START ECM001.stw
        FilePlanActive := ECMManagementLoc.ECMActive(DATABASE::"Purch. Cr. Memo Hdr.",2);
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

