#pragma implicitwith disable
pageextension 50022 HISpageextension50022 extends "Sales Invoice"
{
    // #1..128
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
    //
    // ---------------------------------------------------------------
    // HÖRMANN INFORMATIONSSYSTEME GmbH
    // ---------------------------------------------------------------
    // No. Update  Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 HIS140  2020-12-01  DAKO    HIS140       New Action "New Audit"
    // 002 HIS182  2021-01-19  DAKO    200043817    New Field HISFinishEntry
    // 003 HIS387  2022-02-03  DAKO    HIS387       New Field ""Efficiency Period"
    // 004 HIS     2022-10-27  DAKO                 Field "Posting Description" visible
    // 005 HIS     2023-11-07  DAKO                 New Field "Company Location Code"
    layout
    {
        //Unsupported feature: Property Deletion (Visible) on ""Posting Description"(Control 35)".

        addafter("External Document No.")
        {
            field(HISEffDateHIS387; Rec."KVSPSAEfficiency Period")
            {
                ApplicationArea = All;
            }

            field("HISFinish Entry"; Rec."HISFinish Entry")
            {
                ApplicationArea = All;
                Description = 'HIS New';
            }
        }
        addafter("EU 3-Party Trade")
        {
            field("HISCompany Location Code"; Rec."HISCompany Location Code")
            {
                ApplicationArea = All;
            }
        }
        // ToDo : ECM File Plan Integration, HitListByPart
        // addafter(ApprovalFactBox)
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
        //     }
        // }
    }
    actions
    {
        addafter(Approve)
        {
            action("HISNew Audit")
            {
                ApplicationArea = All;
                Caption = 'New Audit';
                Image = Answers;

                trigger OnAction()
                var
                    HisMgt: Codeunit "HIS Management";
                begin
                    // HIS140.DAKO++
                    HisMgt.CreateAudit(2 /*Customer*/, Rec."Sell-to Customer No.", 4 /*Sales Invoice*/, Rec."No.", '');
                    // HIS140.DAKO--
                end;
            }
        }
    }

    //Unsupported feature: Code Modification on "OnAfterGetRecord".

    //trigger OnAfterGetRecord()
    //>>>> ORIGINAL CODE:
    //begin
    /*
    ShowQuoteNo := "Quote No." <> '';

    SetControlAppearance;
    WorkDescription := GetWorkDescription;
    UpdateShipToBillToGroupVisibility;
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
    #4..32
    SetRange("Advance Document Type","Advance Document Type"::" ");
    FilterGroup(0);
    // stop AZ03.mz
    */
    //end;
    //>>>> MODIFIED CODE:
    //begin
    /*
    #1..35

    // START ECM001.stw
    FilePlanActive := ECMManagementLoc.ECMActive(DATABASE::"Sales Header",2);
    QueryActive := ECMManagementLoc.ECMActive(DATABASE::"Sales Header",1);
    // STOP ECM001.stw
    */
    //end;
}

#pragma implicitwith restore
