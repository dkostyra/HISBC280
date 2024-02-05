#pragma implicitwith disable
pageextension 50009 HISpageextension50009 extends "Customer List"
{
    // #1..71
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
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-12-08  stw     136          New Fields Added
    //                                       - "Adress"
    //                                       - "Adress 2"
    //                                       - "E-Mail"
    //                                       - "Name 2"
    //                                       - "City"
    //                                       - "Balance"
    //                                       - "VAT Registration No."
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
                Description = 'KVS NEw';
            }
            field("HISAddress 2"; Rec."Address 2")
            {
                ApplicationArea = All;
                Description = 'KVS NEw';
            }
            field("HISE-Mail"; Rec."E-Mail")
            {
                ApplicationArea = All;
                Description = 'KVS NEw';
            }
            field("HISName 2"; Rec."Name 2")
            {
                ApplicationArea = All;
                Description = 'KVS NEw';
            }
            field(HISCity; Rec.City)
            {
                ApplicationArea = All;
                Description = 'KVS NEw';
            }
            field(HISBalance; Rec.Balance)
            {
                ApplicationArea = All;
                Description = 'KVS NEw';
            }
            field("HISVAT Registration No."; Rec."VAT Registration No.")
            {
                ApplicationArea = All;
                Description = 'KVS NEw';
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

    //Unsupported feature: Code Modification on "OnAfterGetCurrRecord".

    //trigger OnAfterGetCurrRecord()
    //>>>> ORIGINAL CODE:
    //begin
    /*
    if SocialListeningSetupVisible then
      SocialListeningMgt.GetCustFactboxVisibility(Rec,SocialListeningSetupVisible,SocialListeningVisible);

    #4..13
    CurrPage."Power BI Report FactBox".PAGE.SetCurrentListSelection("No.",false,PowerBIVisible);

    SetWorkflowManagementEnabledState;
    */
    //end;
    //>>>> MODIFIED CODE:
    //begin
    /*
    #1..16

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
    CRMIntegrationEnabled := CRMIntegrationManagement.IsCRMIntegrationEnabled;
    with SocialListeningSetup do
      SocialListeningSetupVisible := Get and "Show on Customers" and "Accept License Agreement" and ("Solution ID" <> '');
    #4..6
    // start zpe-001.mkl
    CallsVisible := ModuleMgtZPE.CallsVisible;
    // stop zpe-001.mkl
    */
    //end;
    //>>>> MODIFIED CODE:
    //begin
    /*
    #1..9

    // START ECM001.stw
    FilePlanActive := ECMManagementLoc.ECMActive(DATABASE::Customer,2);
    // STOP ECM001.stw
    */
    //end;
}

#pragma implicitwith restore
