pageextension 50109 HISpageextension50109 extends "Contact Card"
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
        addafter(Internal)
        {
            field(HISBlocked; Blocked)
            {
                Description = 'HIS';
            }
        }
        addafter("Language Code")
        {
            field("HISCreation Date"; "Creation Date")
            {
                Description = 'HIS';
            }
            field("HISCreated by"; "Created by")
            {
                Description = 'HIS';
            }
            group("Hörmann")
            {
                Caption = 'Hörmann';
                Description = 'HIS';
                field("HISNo. of Arch. Purch. Quotes"; "No. of Arch. Purch. Quotes")
                {
                    Description = 'HIS';
                }
                field("HISNo. of Awards"; "No. of Awards")
                {
                    Description = 'HIS';
                }
                field("HISLast Job No. Sales"; "Last Job No. Sales")
                {
                    Description = 'HIS';
                }
                field("HISLast Job Name Sales"; "Last Job Name Sales")
                {
                    Description = 'HIS';
                }
                field("HISLast Job No. Purchase"; "Last Job Date Purchase")
                {
                }
                field("HISLast Job Name Purchase"; "Last Date Purchase")
                {
                }
                field("HISNo. of Arch. Sales Quotes"; "No. of Arch. Sales Quotes")
                {
                    Description = 'HIS';
                }
                field("HISAudit Result"; "Audit Result")
                {
                    Description = 'HIS';
                }
                field("HISOptional Audit Result"; "Optional Audit Result")
                {
                }
                field("HISLast opt. Audit No."; "Last opt. Audit No.")
                {
                }
                field("HISLast opt. Audit Result"; "Last opt. Audit Result")
                {
                }
            }
        }
        addafter("Foreign Trade")
        {
            part("Contact Industry Group Sub"; "Contact Industry Group Sub")
            {
                ApplicationArea = RelationshipMgmt;
                Caption = 'Industry Groups';
                Description = 'HIS';
                Enabled = bShowBranch;
                SubPageLink = "Contact No." = FIELD ("No.");
                Visible = bShowBranch;
            }
        }
        addafter("Profile Questionnaire")
        {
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
                Visible = false;
            }
        }
    }
    actions
    {
        addafter("Print Cover &Sheet")
        {
            action("HISNew Audit")
            {
                Caption = 'New Audit';
                Image = Answers;
                //The property 'PromotedCategory' can only be set if the property 'Promoted' is set to 'true'
                //PromotedCategory = Process;

                trigger OnAction()
                var
                    HisMgt: Codeunit "HIS Management";
                    AuditMgt: Codeunit "New Audit Management";
                begin
                    // HIS140.DAKO++
                    //AuditMgt.CreateAudit(4 {Contact},"No.",0 {},'','',0D);
                    AuditMgt.CreateAudit(4, "No.", 0, '', '', WorkDate, '');
                    // HIS140.DAKO--
                end;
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
        _HIS_: Boolean;
        [InDataSet]
        bShowBranch: Boolean;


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
        rUserSetup: Record "User Setup";
        rPurchSetup: Record "Purchases & Payables Setup";
    begin
        rUserSetup.Get(UserId);
        if rUserSetup."All Vendors visible" then
            exit;
        rPurchSetup.Get;
        if rPurchSetup."Vendor Filter" <> '' then begin
            FilterGroup(2);
            SetRange(Internal, false);
            FilterGroup(0);
        end;
    end;
}

