#pragma implicitwith disable
pageextension 50011 HISpageextension50011 extends "Vendor Card"
{
    // #1..135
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
    // 001 HIS007  2019-11-12  DAKO    100046691/947 New Field "No of Attributes"
    // 002 HIS220  2021-03-04  DAKO    200044362     New Field "Min. Order Value"
    // 003 HIS338  2021-10-07  DAKO    HIS338        New Page Action "New Audit"
    // 004 HIS     2022-10-20  DAKO                  New Fct. "SetVendorFilter"
    // 005 HIS     2023-05-09  DAKO                  New Fields "OPP Advise..."
    // 006 HIS     2023-06-21  DAKO                  New Function "CalcNoOfAgreements"
    layout
    {   // ToDo : Sanction Check Fields
        // addafter(Blocked)
        // {
        //     field("HISSanction Check Status"; Rec."Sanction Check Status")
        //     {
        //     }
        // }

        addafter(Blocked)
        {
            field("HISNo. of Attributes"; Rec."HISNo. of Attributes")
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
            field(HISCalcNoOfAgreements; CalcNoOfAgreements())
            {
                ApplicationArea = All;
                Caption = 'No. of valid Agreements';
                Editable = false;
                Importance = Additional;

                trigger OnLookup(var Text: Text): Boolean
                var
                    rOutlAgree: Record "HISOutline Agreement";
                    pOutlAgree: Page "HISOutline Agreements";
                begin
                    rOutlAgree.SetRange("Agreement Partner Type", rOutlAgree."Agreement Partner Type"::Vendor);
                    rOutlAgree.SetRange("Customer No.", Rec."No.");
                    rOutlAgree.SetFilter("Ending Date", '>%1|%2', WorkDate(), 0D);
                    pOutlAgree.SetTableView(rOutlAgree);
                    pOutlAgree.RunModal();
                end;
            }
        }
        addafter(General)
        {
            field("HISMin. Order Value"; Rec."HISMin. Order Value")
            {
                ApplicationArea = All;
                Description = 'HIS New';
            }
        }
        addafter("Creditor No.")
        {
            field("HISOPP Advice Shipping Type"; Rec."OPP Advice Shipping Type")
            {
                ApplicationArea = All;
            }
            field("HISOPP Advice Shipping Address"; Rec."OPP Advice Shipping Address")
            {
                ApplicationArea = All;
            }
        }
        // ToDo : ECM File Plan Integration
        // addafter(Control1905767507)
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
        //         Visible = true;
        //     }
        // }
    }
    actions
    {
        addafter(PayVendor)
        {
            action("HISNew Audit")
            {
                ApplicationArea = All;
                Caption = 'New Audit';
                Description = 'HIS';
                Image = Answers;

                trigger OnAction()
                var
                    AuditMgt: Codeunit "HISNew Audit Management";
                begin
                    // HIS140.DAKO++
                    //AuditMgt.CreateAudit(1 {Vendor},"No.",0 {},'','',0D);
                    AuditMgt.CreateAudit(1, Rec."No.", 0, '', '', WorkDate(), '');
                    // HIS140.DAKO--
                end;
            }
            action("HISAudit Sequence Setup")
            {
                ApplicationArea = All;
                Caption = 'Audit Sequence Setup';

                trigger OnAction()
                var
                    AuditMgt: Codeunit "HISNew Audit Management";
                begin
                    // HIS.DAKO++
                    AuditMgt.CreateSequence(1, Rec."No.");
                    // HIS.DAKO--
                end;
            }
        }
        // ToDo : ECMBridge CreateBarcode
        // addafter("Incoming Documents")
        // {
        //     group(HISDMS)
        //     {
        //         Caption = 'DMS';
        //         action(HISECMCreateBarcode)
        //         {
        //             Caption = '&Barcode flag';
        //             Image = BarCode;
        //             Promoted = true;
        //             PromotedCategory = Process;

        //             trigger OnAction()
        //             var
        //                 _ECM_: Boolean;
        //                 ECMSetup: Record "ECMBridge Setup";
        //                 ECMManagementLoc: Codeunit "HISECM Management";
        //             begin
        //                 // START ECM001.stw
        //                 ECMSetup.Get;
        //                 ECMManagementLoc.CreateBarcodeFlagIncDoc('', Rec.TableName, Rec.GetPosition(false), ECMSetup.FieldMapVendorBarFlag);
        //                 // STOP ECM001.stw
        //             end;
        //         }
        //     }
        // }
    }

    //Unsupported feature: Code Modification on "OnAfterGetRecord".

    //trigger OnAfterGetRecord()
    //>>>> ORIGINAL CODE:
    //begin
    /*
    ActivateFields;

    // start KFW027.wme
    CurrPage.Editable := Maintenance <> Maintenance::"Maintenance Completed";
    // stop KFW027.wme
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
    ActivateFields;
    IsOfficeAddin := OfficeMgt.IsAvailable;
    SetNoFieldVisible;
    #4..8
    // start zpe-002.mkl
    CallsVisible := ModuleMgtZPE.CallsVisible;
    // stop zpe-002.mkl
    */
    //end;
    //>>>> MODIFIED CODE:
    //begin
    /*
    #1..11

    // START ECM001.stw
    FilePlanActive := ECMManagementLoc.ECMActive(DATABASE::Vendor,2);
    QueryActive := ECMManagementLoc.ECMActive(DATABASE::Vendor,1);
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
        // HIS.DAKO++
        rUserSetup.Get(UserId);
        if rUserSetup."HISAll Vendors visible" then
            exit;
        rPurchSetup.Get();
        if rPurchSetup."HISVendor Filter" <> '' then begin
            Rec.FilterGroup(2);
            Rec.SetFilter("No.", rPurchSetup."HISVendor Filter");
            Rec.FilterGroup(0);
        end;
        // HIS.DAKO--
    end;

    local procedure CalcNoOfAgreements(): Integer
    var
        rOutlAgree: Record "HISOutline Agreement";
    begin
        // HIS.DAKO++
        rOutlAgree.SetRange("Agreement Partner Type", rOutlAgree."Agreement Partner Type"::Vendor);
        rOutlAgree.SetRange("Customer No.", Rec."No.");
        rOutlAgree.SetFilter("Ending Date", '>%1|%2', WorkDate(), 0D);
        exit(rOutlAgree.Count);
        // HIS.DAKO--
    end;
}

#pragma implicitwith restore
