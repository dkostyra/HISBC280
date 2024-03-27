pageextension 50109 "HISContact Card" extends "Contact Card"
{
    // #1..76
    //
    // ---------------------------------------------------------------
    // KUMAVISION
    // ECMModule
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-12-13  stw     1594         Implemented ECM Back Again
    //
    //
    // HIS
    // ---
    // 001         2022-05-17  DAKO   HIS Merge     New PartPage Contact Industry Group Sub
    // 002 HIS483  2022-07-05  DAKO   200075803     New Fields "Creation Date", "Created by"
    // 003 HIS     2022-10-20  DAKO                 New Fct. "SetVendorFilter"
    layout
    {
        addafter("Language Code")
        {
            field(HISBlocked; Rec.HISBlocked)
            {
                ApplicationArea = All;
                Description = 'HIS';
            }
            field(HISSystemCreatedBy; UserManagement.GetUserByID(Rec.SystemCreatedBy))
            {
                ApplicationArea = All;
                Caption = 'Created By';
            }
            field(HISSystemCreatedAt; Rec.SystemCreatedAt)
            {
                Caption = 'Created On';
                ApplicationArea = All;
            }
            group("Hörmann")
            {
                Caption = 'Hörmann', Locked = true;
                Description = 'HIS';
                field("HISNo. of Arch. Purch. Quotes"; Rec."HISNo. of Arch. Purch. Quotes")
                {
                    ApplicationArea = All;
                    Description = 'HIS';
                }
                field("HISNo. of Awards"; Rec."HISNo. of Awards")
                {
                    ApplicationArea = All;
                    Description = 'HIS';
                }
                field("HISLast Job No. Sales"; Rec."HISLast Job No. Sales")
                {
                    ApplicationArea = All;
                    Description = 'HIS';
                }
                field("HISLast Job Name Sales"; Rec."HISLast Job Name Sales")
                {
                    ApplicationArea = All;
                    Description = 'HIS';
                }
                field("HISLast Job No. Purchase"; Rec."HISLast Job Date Purchase")
                {
                    ApplicationArea = All;
                }
                field("HISLast Job Name Purchase"; Rec."HISLast Date Purchase")
                {
                    ApplicationArea = All;
                }
                field("HISNo. of Arch. Sales Quotes"; Rec."HISNo. of Arch. Sales Quotes")
                {
                    ApplicationArea = All;
                    Description = 'HIS';
                }
                field("HISAudit Result"; Rec."HISAudit Result")
                {
                    ApplicationArea = All;
                    Description = 'HIS';
                }
                field("HISOptional Audit Result"; Rec."HISOptional Audit Result")
                {
                    ApplicationArea = All;
                }
                field("HISLast opt. Audit No."; Rec."HISLast opt. Audit No.")
                {
                    ApplicationArea = All;
                }
                field("HISLast opt. Audit Result"; Rec."HISLast opt. Audit Result")
                {
                    ApplicationArea = All;
                }
            }
        }
        addafter("Foreign Trade")
        {
            part("Contact Industry Group Sub"; "HISContact Industry Group Sub")
            {
                ApplicationArea = RelationshipMgmt;
                Caption = 'Industry Groups';
                Description = 'HIS';
                Enabled = bShowBranch;
                SubPageLink = "Contact No." = field("No.");
                Visible = bShowBranch;
            }
        }
        // ToDo : ECM File Plan integration, HitListByPart
        // addafter("Profile Questionnaire")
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
        //         Visible = false;
        //     }
        // }
    }
    actions
    {
        addafter("Print Cover &Sheet")
        {
            action("HISNew Audit")
            {
                ApplicationArea = All;
                Caption = 'New Audit';
                Image = Answers;
                //The property 'PromotedCategory' can only be set if the property 'Promoted' is set to 'true'
                //PromotedCategory = Process;

                trigger OnAction()
                var
                    AuditMgt: Codeunit "HISNew Audit Management";
                begin
                    // HIS140.DAKO++
                    //AuditMgt.CreateAudit(4 {Contact},"No.",0 {},'','',0D);
                    AuditMgt.CreateAudit(4, Rec."No.", Enum::HISAuditDocumentTypes::Empty, '', '', WorkDate(), '');
                    // HIS140.DAKO--
                end;
            }
        }
    }
    //ECMManagementLoc: Codeunit "ECM Management";

    var

        bShowBranch: Boolean;
        UserManagement: Codeunit HISUserManagement;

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
    // HIS.DAKO++
    bShowBranch := Type = Type::Company;
    CurrPage."Contact Industry Group Sub".PAGE.Editable(bShowBranch);
    // HIS.DAKO--
    */
    //end;

    //Unsupported feature: Code Modification on "OnInit".

    //trigger OnInit()
    //Parameters and return type have not been exported.
    //>>>> ORIGINAL CODE:
    //begin
    /*
    OrganizationalLevelCodeEnable := true;
    CompanyNameEnable := true;
    VATRegistrationNoEnable := true;
    #4..8
    EMailEnabled := true;
    FaxNoEnabled := true;
    // Stop kfw017.wme
    */
    //end;
    //>>>> MODIFIED CODE:
    //begin
    /*
    #1..11
    // HIS.DAKO++
    bShowBranch := false;
    // HIS.DAKO--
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
    IsOfficeAddin := OfficeManagement.IsAvailable;
    CRMIntegrationEnabled := CRMIntegrationManagement.IsCRMIntegrationEnabled;
    SetNoFieldVisible;
    SetParentalConsentReceivedEnable;

    // start zpe-001.mkl
    CallsVisible := ModuleMgtZPE.CallsVisible;
    // stop zpe-001.mkl
    */
    //end;
    //>>>> MODIFIED CODE:
    //begin
    /*
    #1..8

    // START ECM001.stw
    FilePlanActive := ECMManagementLoc.ECMActive(DATABASE::Contact,2);
    QueryActive := ECMManagementLoc.ECMActive(DATABASE::Contact,1);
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
            Rec.SetRange("KVSKBA Internal", false);
            Rec.FilterGroup(0);
        end;
    end;
}

