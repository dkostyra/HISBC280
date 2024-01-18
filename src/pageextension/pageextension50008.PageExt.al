pageextension 50008 HISpageextension50008 extends "Customer Card"
{
    // #1..145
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
    // HIS284  KT1559  2021-06-30  DAKO  New Field "Credit Booking"
    // HIS338          2021-10-07  DAKO  New Page Action "New Audit"
    layout
    {
        addafter("Status Checking Mand. Fields")
        {
            field("HISSanction Check Status"; "Sanction Check Status")
            {
            }
        }
        addafter("Disable Search by Name")
        {
            group(HISAudit)
            {
                Caption = 'Audit';
                field("HISAudit Result"; "Audit Result")
                {
                }
                field("HISOptional Audit Result"; "Optional Audit Result")
                {
                    Editable = false;
                }
            }
        }
        addafter("Invoice Copies")
        {
            field("HISCredit Booking"; "Credit Booking")
            {
                Description = 'HIS New';
            }
        }
        addafter(PriceAndLineDisc)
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
            }
        }
        moveafter("Address 2"; "Post Code")
        moveafter("Post Code"; City)
    }
    actions
    {
        addafter("F&unctions")
        {
            action("HISNew Audit")
            {
                Caption = 'New Audit';
                Image = Answers;

                trigger OnAction()
                var
                    AuditMgt: Codeunit "New Audit Management";
                begin
                    // HIS140.DAKO++
                    //AuditMgt.CreateAudit(2 {Customer},"No.",0 {},'','',0D);
                    AuditMgt.CreateAudit(2, "No.", 0, '', '', WorkDate, '');
                    // HIS140.DAKO--
                end;
            }
        }
        addafter("Sales Journal")
        {
            group(HISDMS)
            {
                Caption = 'DMS';
                action("HIS&Barcode flag")
                {
                    Caption = '&Barcode flag';
                    Image = BarCode;
                    Promoted = true;
                    PromotedCategory = Process;

                    trigger OnAction()
                    var
                        _KFWLoc_: Boolean;
                        ECMSetup: Record "ECMBridge Setup";
                        ECMManagementLoc: Codeunit "ECM Management";
                    begin
                        // START ECM001.stw
                        ECMSetup.Get;
                        ECMManagementLoc.CreateBarcodeFlagIncDoc('', TableName, GetPosition(false), ECMSetup.FieldMapCustBarFlag);
                        // STOP ECM001.stw
                    end;
                }
            }
        }
    }

    var
        _ECM_: Integer;
        ECMManagement: Codeunit "ECM Management";
        [InDataSet]
        FilePlanActive: Boolean;
        [InDataSet]
        QueryActive: Boolean;


        //Unsupported feature: Code Modification on "OnAfterGetRecord".

        //trigger OnAfterGetRecord()
        //>>>> ORIGINAL CODE:
        //begin
        /*
        ActivateFields;
        StyleTxt := SetStyle;

        // start KFW031.dde + KFW029.wme
        CurrPage.Editable := Maintenance <> Maintenance::"Maintenance Completed";
        // stop KFW031.dde + KFW029.wme
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..6

        // START ECM001.stw
        if FilePlanActive then
          CurrPage.FilePlan.PAGE.InitECMBridge(TableName,GetPosition(false),0,0,false,CurrPage.ObjectId);
        if QueryActive then
          CurrPage.QueryPart.PAGE.InitECMBridge(TableName,GetPosition(false), 0,CurrPage.ObjectId);
        // STOP ECM001.stw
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


        //Unsupported feature: Code Modification on "OnOpenPage".

        //trigger OnOpenPage()
        //>>>> ORIGINAL CODE:
        //begin
        /*
        ActivateFields;

        CRMIntegrationEnabled := CRMIntegrationManagement.IsCRMIntegrationEnabled;
        #4..16
        // start zpe-003.mkl
        CallsVisible := ModuleMgtZPE.CallsVisible;
        // stop zpe-003.mkl
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..19

        // START ECM001.stw
        FilePlanActive := ECMManagement.ECMActive(DATABASE::Customer,2);
        QueryActive := ECMManagement.ECMActive(DATABASE::Customer,1);
        // STOP ECM001.stw
        */
        //end;
}

