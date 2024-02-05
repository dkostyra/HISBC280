#pragma implicitwith disable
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
            field(HISCounty; Rec.County)
            {
                ApplicationArea = All;
            }
        }
        addafter("Payments (LCY)")
        {
            field(HISAddress; Rec.Address)
            {
                ApplicationArea = All;
                Description = 'KVS New';
            }
            field("HISAddress 2"; Rec."Address 2")
            {
                ApplicationArea = All;
                Description = 'KVS NEw';
            }
            field("HISName 2"; Rec."Name 2")
            {
                ApplicationArea = All;
                Description = 'KVS New';
            }
            field(HISCity; Rec.City)
            {
                ApplicationArea = All;
                Description = 'KVS New';
            }
            field(HISBalance; Rec.Balance)
            {
                ApplicationArea = All;
                Description = 'KVS New';
            }
            field("HISRegistration No."; Rec."Registration Number")
            {
                ApplicationArea = All;
            }
            field("HISOur Account No."; Rec."Our Account No.")
            {
                ApplicationArea = All;
                Description = 'KVS New';
            }
            field("HISVAT Registration No."; Rec."VAT Registration No.")
            {
                ApplicationArea = All;
                Description = 'KVS New';
            }
            field("HISPayment Method Code"; Rec."Payment Method Code")
            {
                ApplicationArea = All;
                Description = 'KVS New';
            }
            field(HISGetAttributes; GetAttributes())
            {
                ApplicationArea = All;
                Caption = 'Assigned Attributes';
                Description = 'HIS New';
                Editable = false;
                ToolTip = 'Cannot be filtered';
            }
            field("HISE-Mail"; Rec."E-Mail")
            {
                ApplicationArea = All;
            }
            field("HISPurchases (LCY)"; Rec."Purchases (LCY)")
            {
                ApplicationArea = All;
                Description = 'HIS New';
            }
            field("HISNet Change (LCY)"; Rec."Net Change (LCY)")
            {
                ApplicationArea = All;
                Description = 'HIS NEw';
            }
            field("HISAudit Result"; Rec."HISAudit Result")
            {
                ApplicationArea = All;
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
        // }
    }
    actions
    {
        addafter(General)
        {
            separator(Action50011)
            {
            }
            action("HISRecord Count")
            {
                ApplicationArea = All;
                Caption = 'Record Count';
                Image = Questionaire;

                trigger OnAction()
                var
                    NoOfRecordsInFilterMsg: Label 'No. of Records in Filter %1: %2';
                begin
                    Message(NoOfRecordsInFilterMsg, Rec.GetFilters, Rec.Count);
                end;
            }
            separator(Action50005)
            {
            }
        }
    }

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
        AssignedAttributeLoc: Record "HISAssigned Attribute";
    begin
        // START KVS001.stw
        pAttribs := '';
        AssignedAttributeLoc.SetRange("Table No.", Database::Vendor);
        AssignedAttributeLoc.SetRange(Reference, Rec."No.");
        AssignedAttributeLoc.SetRange("Sub Reference", 0);
        if not AssignedAttributeLoc.FindSet(false) then
            exit;

        repeat
            if pAttribs = '' then
                pAttribs := AssignedAttributeLoc.Code
            else
                pAttribs := pAttribs + ',' + AssignedAttributeLoc.Code;
        until AssignedAttributeLoc.Next() = 0;
        // STOP KVS001.stw
    end;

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
            Rec.SetFilter("No.", rPurchSetup."HISVendor Filter");
            Rec.FilterGroup(0);
        end;
    end;
}

#pragma implicitwith restore
