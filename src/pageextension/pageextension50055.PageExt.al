pageextension 50055 HISpageextension50055 extends "Posted Purchase Invoice"
{
    // #1..68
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
    // 001 HIS006  2019-09-26  DAKO                 New Fields added:
    //                                              - 50010 aWF - Project No.
    //                                              - 50011 aWF - Responsibility Center
    //                                              - Added more fields: Transaction Specification..., Moved fields
    //                                              - Order Date, Invoice Entrance Date, Campaign No., some more fields
    // 002 HIS058  2020-02-05  DAKO    100050264    New Fields "Origin E-Mail Date", "Origin E-Mail Subject"
    // 003 HIS060  2020-03-17  DAKO    100050268    New Field "aWF Amount"
    // 004 HIS146  2020-10-29  DAKO    HIS146       New Field "Customer Reference"
    // 005 HIS140  2020-12-01  DAKO    HIS140       New Action "New Audit"
    // 006 KVS008  2021-11-10  DAKO    (mfe 246)    Show FilePlan
    // 007 HIS390  2022-02-10  DAKO    200066614    New Action "Equipment"
    // 008 HIS     2022-10-20  DAKO                 New Fct. "SetVendorFilter"
    // 009 HIS     2023-12-12  DAKO                 New Field "Order No. Calculated""
    layout
    {
        addafter("Posting Date")
        {
            field("HISOrder Date"; "Order Date")
            {
                Description = 'HIS New';
                Editable = false;
            }
        }
        addafter("Document Date")
        {
            field("HISOPP Invoice Entrance Date"; "OPP Invoice Entrance Date")
            {
                Description = 'HIS New';
                Editable = false;
            }
        }
        addafter("Order No.")
        {
            field("HISOrder No. Calculated"; "Order No. Calculated")
            {
            }
        }
        addafter("Vendor Order No.")
        {
            field("HISCustomer Reference"; "Customer Reference")
            {
                Description = 'HIS New';
                Editable = false;
            }
        }
        addafter("Purchase Order Type")
        {
            field("HISCampaign No."; "Campaign No.")
            {
                Description = 'HIS New';
                Editable = false;
            }
        }
        addafter(PurchInvLines)
        {
            group(HISWorkflow)
            {
                Caption = 'Workflow';
                Description = 'HIS';
                field("HISaWF - Project No."; "aWF - Project No.")
                {
                    Description = 'HIS';
                    Editable = false;
                }
                field("HISaWF - Responsibility Center"; "aWF - Responsibility Center")
                {
                    Description = 'HIS';
                    Editable = false;
                }
                field("HISaWF Amount"; "aWF Amount")
                {
                    Description = 'HIS';
                }
                field("HISaWF Status Code"; "aWF Status Code")
                {
                    Description = 'HIS';
                }
                field("HISaWF Status Name"; "aWF Status Name")
                {
                    Description = 'HIS';
                }
                field("HISaWF Work Package Code"; "aWF Work Package Code")
                {
                    Description = 'HIS';
                }
                field("HISaWF Part Project Leader"; "aWF Part Project Leader")
                {
                    Description = 'HIS';
                }
            }
        }
        addafter("Payment Terms Code")
        {
            field("HISOPP Payment Bank Code"; "OPP Payment Bank Code")
            {
                Description = 'HIS New';
                Editable = false;
            }
            field("HISOPP Mandate ID"; "OPP Mandate ID")
            {
                Description = 'HIS New';
                Editable = false;
            }
        }
        addafter("Creditor No.")
        {
            field("HISPrices Including VAT"; "Prices Including VAT")
            {
                Description = 'HIS NEw';
                Editable = false;
            }
            field("HISVAT Bus. Posting Group"; "VAT Bus. Posting Group")
            {
                Description = 'HIS New';
                Editable = false;
            }
            field("HISPosting Description"; "Posting Description")
            {
                Description = 'HIS New';
                Editable = false;
            }
            field("HISOrigin E-Mail Date"; "Origin E-Mail Date")
            {
                Description = 'HIS New';
                Importance = Additional;
            }
            field("HISOrigin E-Mail Subject"; "Origin E-Mail Subject")
            {
                Description = 'HIS New';
                Importance = Additional;
            }
            field("HISTransaction Type"; "Transaction Type")
            {
                Description = 'HIS NEw';
                Editable = false;
            }
            field("HISTransaction Specification"; "Transaction Specification")
            {
                Description = 'HIS New';
                Editable = false;
            }
            field("HISTransport Method"; "Transport Method")
            {
                Description = 'HIS NEw';
                Editable = false;
            }
            field("HISEntry Point"; "Entry Point")
            {
                Description = 'HIS NEw';
                Editable = false;
            }
            field(HISArea; Area)
            {
                Description = 'HIS NEw';
                Editable = false;
            }
        }
        addafter("Shipping and Payment")
        {
            part(QueryPart; HitlistByPart)
            {
                Caption = 'DMS-Documents';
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
        addafter("OPP InstallmentPlan")
        {
            action("HISNew Audit")
            {
                Caption = 'New Audit';
                Description = 'HIS New';
                Image = Answers;

                trigger OnAction()
                var
                    AuditMgt: Codeunit "Old Audit Management";
                    NewAuditMgt: Codeunit "New Audit Management";
                begin
                    // HIS140.DAKO++
                    //AuditMgt.CreateAudit(1 {Vendor},"Buy-from Vendor No.",5 {Posted Purchase Invoice},"No.",'',"Document Date");
                    NewAuditMgt.CreateAudit(1, "Buy-from Vendor No.", 5, "No.", '', "Document Date", "Job No.");
                    // HIS140.DAKO--
                end;
            }
            action(HISEquipment)
            {
                Caption = 'Equipment';
                Image = MaintenanceRegistrations;

                trigger OnAction()
                var
                    irEq: Record Equipment;
                    ifEq: Page "Equipment List";
                    irPurchLine: Record "Purch. Inv. Line";
                begin
                    // HIS390.DAKO++
                    irPurchLine.SetRange("Document No.", "No.");
                    if irPurchLine.FindSet then
                        repeat
                            irEq.SetRange("Posted Purchase Invoice No.", irPurchLine."Document No.");
                            irEq.SetRange("Posted Purch. Invoice Line No.", irPurchLine."Line No.");
                            if irEq.FindSet then
                                repeat
                                    irEq.Mark(true);
                                until irEq.Next = 0;
                        until irPurchLine.Next = 0;
                    irEq.SetRange("Order Line No.");
                    irEq.MarkedOnly(true);
                    ifEq.SetTableView(irEq);
                    ifEq.RunModal;
                    // HIS390.DAKO--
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
        SetSecurityFilterOnRespCenter;
        IsOfficeAddin := OfficeMgt.IsAvailable;
        IsFoundationEnabled := ApplicationAreaMgmtFacade.IsFoundationEnabled;
        #4..9
        SetRange("Advance Document Type","Advance Document Type"::" ");
        FilterGroup(0);
        // stop az01.mz
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..12

        // START ECM001.stw
        FilePlanActive := ECMManagementLoc.ECMActive(DATABASE::"Purch. Inv. Header",2);
        QueryActive := ECMManagementLoc.ECMActive(DATABASE::"Purch. Inv. Header",1);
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
            SetFilter("Buy-from Vendor No.", rPurchSetup."Vendor Filter");
            FilterGroup(0);
        end;
    end;
}

