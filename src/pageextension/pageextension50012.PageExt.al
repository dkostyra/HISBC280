pageextension 50012 HISpageextension50012 extends "Vendor List"
{
    // #1..75
    // 
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-12-08  stw     136          New Fields Added
    //                                       - "Adress"
    //                                       - "Adress 2"
    //                                       - "Name 2"
    //                                       - "City"
    //                                       - "Balance"
    //                                       - "VAT Registration No.
    //                                       - "Registration No."
    //                                       - "Our Account No."
    //                                       - "Payment Method"
    // 
    // ---------------------------------------------------------------
    // KUMAVISION
    // ECMModule
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-12-13  stw     1594         Implemented ECM Back Again
    // 
    // ---------------------------------------------------------------
    // HÖRMANN INFORMATIONSSYSTEME GmbH
    // ---------------------------------------------------------------
    // No. Update  Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 HIS053  2020-01-30  DAKO    100049958    New Field "Net Change (LCY)"
    // 002 HIS099  2020-07-27  DAKO    100057295    New Field "Purchases (LCY)"
    // 003 HIS421  2022-03-28  DAKO    200069963    New Field "Audit Result"
    // 004 HIS     2022-10-20  DAKO                  New Fct. "SetVendorFilter"
    layout
    {
        addafter("Country/Region Code")
        {
            field(HISCounty; County)
            {
            }
        }
        addafter("Payments (LCY)")
        {
            field(HISAddress; Address)
            {
                Description = 'KVS New';
            }
            field("HISAddress 2"; "Address 2")
            {
                Description = 'KVS NEw';
            }
            field("HISName 2"; "Name 2")
            {
                Description = 'KVS New';
            }
            field(HISCity; City)
            {
                Description = 'KVS New';
            }
            field(HISBalance; Balance)
            {
                Description = 'KVS New';
            }
            field("HISRegistration No."; "Registration No.")
            {
            }
            field("HISOur Account No."; "Our Account No.")
            {
                Description = 'KVS New';
            }
            field("HISVAT Registration No."; "VAT Registration No.")
            {
                Description = 'KVS New';
            }
            field("HISPayment Method Code"; "Payment Method Code")
            {
                Description = 'KVS New';
            }
            field(HISGetAttributes; GetAttributes)
            {
                Caption = 'Assigned Attributes';
                Description = 'HIS New';
                Editable = false;
                ToolTip = 'Cannot be filtered';
            }
            field("HISE-Mail"; "E-Mail")
            {
            }
            field("HISPurchases (LCY)"; "Purchases (LCY)")
            {
                Description = 'HIS New';
            }
            field("HISNet Change (LCY)"; "Net Change (LCY)")
            {
                Description = 'HIS NEw';
            }
            field("HISAudit Result"; "Audit Result")
            {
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
    actions
    {
        addafter("Hierarchy &Usage")
        {
            separator(Action50011)
            {
            }
            action("HISRecord Count")
            {
                Caption = 'Record Count';
                Image = Questionaire;

                trigger OnAction()
                var
                    NoOfRecordsInFilterMsg: Label 'No. of Records in Filter %1: %2';
                begin
                    Message(NoOfRecordsInFilterMsg, GetFilters, Count);
                end;
            }
            separator(Action50005)
            {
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
        if SocialListeningSetupVisible then
          SocialListeningMgt.GetVendFactboxVisibility(Rec,SocialListeningSetupVisible,SocialListeningVisible);

        #4..8

        // Contextual Power BI FactBox: send data to filter the report in the FactBox
        CurrPage."Power BI Report FactBox".PAGE.SetCurrentListSelection("No.",false,PowerBIVisible);
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..11

        // START ECM001.stw
        if FilePlanActive then begin
          CurrPage.FilePlan.PAGE.InitECMBridge(TableName,GetPosition(false),0,0,true,CurrPage.ObjectId);
          CurrPage.FilePlan.PAGE.ArchiveActionFileplan();
        end;
        // STOP ECM001.stw
        */
        //end;


        //Unsupported feature: Code Modification on "OnInit".

        //trigger OnInit()
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        SetVendorNoVisibilityOnFactBoxes;
        CurrPage."Power BI Report FactBox".PAGE.InitFactBox(CurrPage.ObjectId(false),CurrPage.Caption,PowerBIVisible);
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        SetVendorNoVisibilityOnFactBoxes;
        CurrPage."Power BI Report FactBox".PAGE.InitFactBox(CurrPage.ObjectId(false),CurrPage.Caption,PowerBIVisible);
        // HIS.DAKO++
        SetVendorFilter;
        // HIS.DAKO--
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
        SetRange("Date Filter",0D,WorkDate);
        with SocialListeningSetup do
          SocialListeningSetupVisible := Get and "Show on Customers" and "Accept License Agreement" and ("Solution ID" <> '');
        #4..9
        if ContiniaLicenseMgt.HasLicenseAccessToDC then
          DCFactBoxVisible := CDCAboutDocumentCapture.IsDCUsedInCompany(CompanyName);
        //<DC>
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..12

        // START ECM001.stw
        FilePlanActive := ECMManagementLoc.ECMActive(DATABASE::Vendor,2);
        // STOP ECM001.stw
        */
        //end;

    local procedure _KVSF_()
    begin
    end;

    local procedure GetAttributes() pAttribs: Text
    var
        AssignedAttributeLoc: Record "Assigned Attribute";
    begin
        // START KVS001.stw
        pAttribs := '';
        AssignedAttributeLoc.SetRange("Table No.", DATABASE::Vendor);
        AssignedAttributeLoc.SetRange(Reference, "No.");
        AssignedAttributeLoc.SetRange("Sub Reference", 0);
        if not AssignedAttributeLoc.FindSet(false, false) then
            exit;

        repeat
            if pAttribs = '' then
                pAttribs := AssignedAttributeLoc.Code
            else
                pAttribs := pAttribs + ',' + AssignedAttributeLoc.Code;
        until AssignedAttributeLoc.Next = 0;
        // STOP KVS001.stw
    end;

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
            SetFilter("No.", rPurchSetup."Vendor Filter");
            FilterGroup(0);
        end;
    end;
}

