pageextension 50110 "HISContact List" extends "Contact List"
{
    // #1..48
    //
    // ---------------------------------------------------------------
    // KUMAVISION
    // ECMModule
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-12-13  stw     1594         Implemented ECM Back Again
    //
    // HIS.DAKO:
    // 001 HIS483  2022-07-05  DAKO   200075803     New Fields "Creation Date", "Created by"
    //                                              Add multiple other fields (starting with blocked)
    // 003 HIS     2022-10-20  DAKO                 New Fct. "SetVendorFilter"
    // 004 HIS     2023-10-13  DAKO                 New Fuctions LastJob and Fields
    // 005 HIS     2023-10-31  DAKO                 New Field "E-Mail Allowed"
    layout
    {
        addafter("Parental Consent Received")
        {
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
            field(HISBlocked; Rec.HISBlocked)
            {
                ApplicationArea = All;
            }
            // ToDo : HLG Contact E-Mail Allowed
            // field("HISE-Mail Allowed"; "HISE-Mail Allowed")
            // {
            // }
            field("HISNo. of Job Responsibilities"; Rec."No. of Job Responsibilities")
            {
                ApplicationArea = All;
                Visible = false;
            }
            field("HISNo. of Industry Groups"; Rec."No. of Industry Groups")
            {
                ApplicationArea = All;
                Visible = false;
            }
            field("HISNo. of Business Relations"; Rec."No. of Business Relations")
            {
                ApplicationArea = All;
                Visible = false;
            }
            field("HISNo. of Mailing Groups"; Rec."No. of Mailing Groups")
            {
                ApplicationArea = All;
                Visible = false;
            }
            field("HISNo. of Interactions"; Rec."No. of Interactions")
            {
                ApplicationArea = All;
                Visible = false;
            }
            // field("HISNo. of Purchase Quotes"; "No. of Purchase Quotes")
            // {
            // }
            field("HISNo. of Arch. Purch. Quotes"; Rec."HISNo. of Arch. Purch. Quotes")
            {
                ApplicationArea = All;
            }
            field("HISNo. of Awards"; Rec."HISNo. of Awards")
            {
                ApplicationArea = All;
                Visible = false;
            }
            field("HISLast Job Date Purchase"; Rec."HISLast Job Date Purchase")
            {
                ApplicationArea = All;
            }
            field("HISLast Purchase Invoice No."; Rec."HISLast Purchase Invoice No.")
            {
                ApplicationArea = All;
            }
            field("HISLast Job No. Purchase"; LastJobNo)
            {
                ApplicationArea = All;
                Caption = 'Last Job No. Purchase';
                Editable = false;
                TableRelation = Job."No.";
            }
            field("HISLast Job Descr. Purchase"; LastJobDescription)
            {
                ApplicationArea = All;
                Caption = 'Last Job Descr. Purchase';
                Editable = false;
            }
            field("HISLast Job No. Sales"; Rec."HISLast Job No. Sales")
            {
                ApplicationArea = All;
                Visible = false;
            }
            field("HISLast Job Name Sales"; Rec."HISLast Job Name Sales")
            {
                ApplicationArea = All;
                Visible = false;
            }
            field("HISNo. of Arch. Sales Quotes"; Rec."HISNo. of Arch. Sales Quotes")
            {
                ApplicationArea = All;
                Visible = false;
            }
            field("HISAudit Result"; Rec."HISAudit Result")
            {
                ApplicationArea = All;
                Visible = false;
            }
        }
        // ToDo : ECM File Plan integration
        // addafter(Control1905767507)
        // {
        //     part(FilePlan; HISFilePlan)
        //     {
        //         Caption = 'File Plan';
        //         Visible = false;
        //     }
        // }
    }
    actions
    {
        addafter("Launch &Web Source")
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
                    AuditMgt.CreateAudit(4 /*Contact*/, Rec."No.", Enum::HISAuditDocumentTypes::Empty /**/, '', '', 0D, '');
                    // HIS140.DAKO--
                end;
            }
        }
    }
    //ECMManagementLoc: Codeunit "ECM Management";

    var
        LastJobNo: Code[20];
        LastJobDescription: Text[100];
        UserManagement: Codeunit HISUserManagement;

    //Unsupported feature: Code Modification on "OnAfterGetCurrRecord".

    //trigger OnAfterGetCurrRecord()
    //>>>> ORIGINAL CODE:
    //begin
    /*
    EnableFields;
    if CRMIntegrationEnabled then
      CRMIsCoupledToRecord := CRMCouplingManagement.IsRecordCoupledToCRM(RecordId);
    */
    //end;
    //>>>> MODIFIED CODE:
    //begin
    /*
    #1..3

    // START ECM001.stw
    if FilePlanActive then begin
      CurrPage.FilePlan.PAGE.InitECMBridge(TableName,GetPosition(false),0,0,true,CurrPage.ObjectId);
      CurrPage.FilePlan.PAGE.ArchiveActionFileplan();
    end;
    // STOP ECM001.stw
    */
    //end;

    //Unsupported feature: Code Modification on "OnAfterGetRecord".

    //trigger OnAfterGetRecord()
    //>>>> ORIGINAL CODE:
    //begin
    /*
    StyleIsStrong := Type = Type::Company;
    */
    //end;
    //>>>> MODIFIED CODE:
    //begin
    /*
    StyleIsStrong := Type = Type::Company;
    CalcFields("Last Purchase Invoice No.");
    // HIS.DAKO++
    LastJobNo := GetLastJobNoPurch;
    LastJobDescription := GetJobDescription;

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
    CRMIntegrationEnabled := CRMIntegrationManagement.IsCRMIntegrationEnabled;

    // start zpe-001.mkl
    CallsVisible := ModuleMgtZPE.CallsVisible;
    // stop zpe-001.mkl
    */
    //end;
    //>>>> MODIFIED CODE:
    //begin
    /*
    #1..5

    // START ECM001.stw
    FilePlanActive := ECMManagementLoc.ECMActive(DATABASE::Contact,2);
    // STOP ECM001.stw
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
            Rec.SetRange("KVSKBA Internal", false);
            Rec.FilterGroup(0);
        end;
    end;

    local procedure GetLastJobNoPurch(): Code[20]
    begin
        // ToDo : Last Purchase Invoice No.
        // if PurchInv.Get(Rec."Last Purchase Invoice No.") then
        //     exit(PurchInv."KVSPSAJob No.")
        // else
        //     exit('');
    end;

    local procedure GetJobDescription(): Text[100]
    var
        Job: Record Job;
    begin
        if Job.Get(GetLastJobNoPurch()) then
            exit(Job.Description)
        else
            exit('');
    end;
}

