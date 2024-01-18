pageextension 50279 HISpageextension50279 extends "Person in Charge Cockpit"
{
    // #1..82
    // 
    // ---------------------------------------------------------------
    // KUMAVISION
    // ECMModule
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-12-13  stw     1594         Implemented ECM Back Again
    layout
    {
        addafter("Foreign Trade")
        {
            part("Contact Industry Group Sub"; "Contact Industry Group Sub")
            {
                ApplicationArea = RelationshipMgmt;
                Caption = 'Industry Groups';
                Enabled = bShowBranch;
                SubPageLink = "Contact No." = FIELD ("No.");
                Visible = bShowBranch;
            }
            group("Hörmann")
            {
                Caption = 'Hörmann';
                field("HISNo. of Arch. Purch. Quotes"; "No. of Arch. Purch. Quotes")
                {
                }
                field("HISNo. of Awards"; "No. of Awards")
                {
                }
                field("HISLast Job No. Sales"; "Last Job No. Sales")
                {
                }
                field("HISLast Job Name Sales"; "Last Job Name Sales")
                {
                }
                field("HISLast Job No. Purchase"; "Last Job Date Purchase")
                {
                }
                field("HISLast Job Name Purchase"; "Last Date Purchase")
                {
                }
                field("HISNo. of Arch. Sales Quotes"; "No. of Arch. Sales Quotes")
                {
                }
                field("HISAudit Result"; "Audit Result")
                {
                }
                field("HISOptional Audit Result"; "Optional Audit Result")
                {
                    Editable = false;
                }
                field("HISLast opt. Audit No."; "Last opt. Audit No.")
                {
                }
                field("HISLast opt. Audit Result"; "Last opt. Audit Result")
                {
                }
            }
            part(QueryPart; HitlistByPart)
            {
                Caption = 'DMS-Documents';
                Visible = false;
            }
        }
        addafter(Control5048753)
        {
            part(FilePlan; FilePlan)
            {
                Caption = 'File Plan';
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
        bShowBranch: Boolean;


        //Unsupported feature: Code Modification on "OnAfterGetRecord".

        //trigger OnAfterGetRecord()
        //>>>> ORIGINAL CODE:
        //begin
        /*
        if Type = Type::Company then begin
          ContactLib.GetCurrNoAndTableIDByContNo("No.",CurrNo,CurrTableID);
        end else begin
          ContactLib.GetCurrNoAndTableIDByContNo("Company No.",CurrNo,CurrTableID);
        end;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..5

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
        NoOfJobResponsibilitiesEnabled := true;
        OrganizationalLevelCodeEnabled := true;
        CompanyNameEnabled := true;
        #4..11
        EMailEnabled := true;
        FaxNoEnabled := true;
        // Stop kfw014.wme
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..14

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


        //Unsupported feature: Code Modification on "OnNextRecord".

        //trigger OnNextRecord()
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        */
        //end;
        //>>>> MODIFIED CODE:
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
        if not MapMgt.TestSetup then
          MapPointVisible := false;

        #4..10
        // start zpe-001.mkl
        CallsVisible := ModuleMgtZPE.CallsVisible;
        // stop zpe-001.mkl
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..13

        // START ECM001.stw
        FilePlanActive := ECMManagementLoc.ECMActive(DATABASE::Contact,2);
        QueryActive := ECMManagementLoc.ECMActive(DATABASE::Contact,1);
        // STOP ECM001.stw
        */
        //end;
}

