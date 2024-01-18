pageextension 50023 HISpageextension50023 extends "Sales Credit Memo"
{
    // #1..91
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
    // 001 2021-12-08  stw     270          Insert new action to print Proforma Credit Memo
    // 
    // ---------------------------------------------------------------
    // HÖRMANN INFORMATIONSSYSTEME GmbH
    // ---------------------------------------------------------------
    // No. Update  Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 HIS     2021-06-30  DAKO    KT1559       New Field Correction
    // 002 HIS     2023-11-07  DAKO                 New Field "Company Location Code"
    layout
    {
        addafter("VAT Bus. Posting Group")
        {
            field(HISCorrection; Correction)
            {
                Description = 'HIS New';
            }
        }
        addafter("EU 3-Party Trade")
        {
            field("HISCompany Location Code"; "Company Location Code")
            {
            }
        }
        addafter(Commission)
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
    }
    actions
    {
        addfirst(reporting)
        {
            group(HISKVSPrint)
            {
                Caption = 'Print';
                Description = 'KVS New';
            }
            action(HISKVSPrintProfCrMemo)
            {
                Caption = 'Proforma-Credit Memo';
                Description = 'KVS New';
                Image = Print;
                Promoted = true;
                PromotedCategory = "Report";

                trigger OnAction()
                var
                    DocumentPrintLoc: Codeunit "Document-Print";
                    UsageLoc: Option "Order Confirmation","Work Order","Pick Instruction",,,,,,,,,"Pro Forma Invoice","Pro Forma Credit Memo";
                begin
                    // START KVS001.stw
                    DocumentPrintLoc.PrintSalesOrder(Rec, UsageLoc::"Pro Forma Credit Memo");
                    // STOP KVS001.stw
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


        //Unsupported feature: Code Modification on "OnAfterGetRecord".

        //trigger OnAfterGetRecord()
        //>>>> ORIGINAL CODE:
        //begin
        /*
        SetControlAppearance;
        WorkDescription := GetWorkDescription;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        SetControlAppearance;
        WorkDescription := GetWorkDescription;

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
        if UserMgt.GetSalesFilter <> '' then begin
          FilterGroup(2);
          SetRange("Responsibility Center",UserMgt.GetSalesFilter);
        #4..24
        SalesSetupLoc.Get;
        FindBestPriceEditable := SalesSetupLoc."Find Best Price" <> SalesSetupLoc."Find Best Price"::Never;
        // Stop KFW17.tm
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..27

        // START ECM001.stw
        FilePlanActive := ECMManagementLoc.ECMActive(DATABASE::"Sales Header",2);
        QueryActive := ECMManagementLoc.ECMActive(DATABASE::"Sales Header",1);
        // STOP ECM001.stw
        */
        //end;
}

