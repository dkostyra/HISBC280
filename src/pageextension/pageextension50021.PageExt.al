pageextension 50021 HISpageextension50021 extends "Sales Order"
{
    // #1..141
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
    // 001 2021-12-08  stw     649          Show "Post ClosingInvoice" (Standard Visible=No)
    // --------------------------------------------------------------
    // HIS
    // ---------------------------------------------------------------
    // 001 2021-12-13  DAKO    200063029    New Page Action "Generate Job Shipment"
    layout
    {
        addafter("VAT Bus. Posting Group")
        {
            field("HISPost ClosingInvoice"; "Post ClosingInvoice")
            {
                Description = 'KVS New';
                Visible = false;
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
                Visible = false;
            }
        }
    }
    actions
    {
        addafter("Warehouse Shipment Lines")
        {
            action(HISCreateJobShipment)
            {
                Caption = 'Create Job Shipment';
                Image = CreateMovement;

                trigger OnAction()
                var
                    HISMgt: Codeunit "HIS Management";
                begin
                    HISMgt.CreateJobShipmentFromSalesOrder(Rec);
                end;
            }
        }
    }

    var
        _ECMLoc_: Boolean;
        ECMManagementLoc: Codeunit "ECM Management";

    var
        _ECM_: Integer;
        GeneralLib: Codeunit "General Lib";
        [InDataSet]
        FilePlanActive: Boolean;
        [InDataSet]
        QueryActive: Boolean;


        //Unsupported feature: Code Modification on "OnAfterGetRecord".

        //trigger OnAfterGetRecord()
        //>>>> ORIGINAL CODE:
        //begin
        /*
        ShowQuoteNo := "Quote No." <> '';

        SetControlVisibility;
        UpdateShipToBillToGroupVisibility;
        WorkDescription := GetWorkDescription;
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
        #4..27
        // start zpe-002.mkl
        IsComplianceActive := ModuleMgtZPE.IsComplianceActive;
        // stop zpe-002.mkl
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..30

        // START ECM001.stw
        FilePlanActive := ECMManagementLoc.ECMActive(DATABASE::"Sales Header",2);
        QueryActive := ECMManagementLoc.ECMActive(DATABASE::"Sales Header",1);
        // STOP ECM001.stw
        */
        //end;
}

