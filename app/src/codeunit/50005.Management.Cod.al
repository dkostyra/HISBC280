codeunit 50005 "HIS Management"
{
    Permissions = tabledata "User Setup" = rm;

    var
        DimensionManagement: Codeunit DimensionManagement;
        ConfChangeDimPurch: Label 'Do you want to update Dimensions in Purchase Documents ?';
        ConfChangeDimSales: Label 'Do you want to update Dimensions in Sales Documents ?';
        ConfirmWorkflowQst: Label 'Do you want to continue the Workflow with Job No.?';
        ConfUpdateBudget: Label 'Do you want to create new Job Budget Lines for unassigned Job Document Lines?';
        ErrPrintLine: Label 'The total Amount of not printed Document Lines must be zero!';
        ErrPrintLine2: Label 'The total Amount of printed Document Lines must be %1!';
        NoOrderFoundMsg: Label 'No Purchase Order found for %1 Line %2.';

    procedure CheckBudgetLineForJobShipment(pJobDocHdr: Record "KVSPSAJob Document Header")
    var
        rJob: Record Job;
        rJobDocLine: Record "KVSPSAJob Document Line";
        rPSPLine: Record KVSPSAJobPSPLine;
    begin
        rJob.Get(pJobDocHdr."Job No.");
        rJob.CalcFields("KVSPSAActive Job Budget Name", "KVSPSAActive Version No.");
        if rJob."KVSPSAActive Job Budget Name" = '' then
            exit;
        rJobDocLine.SetRange("Document Type", pJobDocHdr."Document Type");
        rJobDocLine.SetRange("Document No.", pJobDocHdr."No.");
        rJobDocLine.SetRange("Job No.", pJobDocHdr."Job No.");
        rJobDocLine.SetRange("Budget Line No.", 0);
        rJobDocLine.SetFilter("Work Package Code", '<>%1', '');
        rJobDocLine.SetFilter("Quantity to perform", '>%1', 0);
        if rJobDocLine.FindSet() then
            if Confirm(ConfUpdateBudget) then
                repeat
                    rPSPLine.SetCurrentKey(
                      "Job No.", "Job Budget Name", "Version No.", Type, "No.", "Phase Code", "Task Code", "Step Code");
                    rPSPLine.Reset();
                    rPSPLine.SetRange("Job No.", rJobDocLine."Job No.");
                    rPSPLine.SetRange("Job Budget Name", rJob."KVSPSAActive Job Budget Name");
                    rPSPLine.SetRange(Type, rPSPLine.Type::"Work Package");
                    rPSPLine.SetRange("No.", rJobDocLine."Work Package Code");
                    rPSPLine.SetRange("Phase Code", rJobDocLine."Phase Code");
                    rPSPLine.SetRange("Task Code", rJobDocLine."Task Code");
                    rPSPLine.SetRange("Step Code", rJobDocLine."Step Code");
                    if rPSPLine.FindLast() then begin
                        rJobDocLine."Budget Line No." := CreateBudhetLineForJobShipment(pJobDocHdr, rJobDocLine, rPSPLine);
                        rJobDocLine.Modify();
                    end;
                until rJobDocLine.Next() = 0;
    end;

    procedure CheckCustomerReference(var pSalesHeader: Record "Sales Header")
    var
        rCustRef: Record "HISCustomer Reference";
        rSalesLine: Record "Sales Line";
        JobNo: Code[20];
        CustRef: Code[30];
        ErrCustRef: Label 'Field Customer Reference must be equal for each Sales Line of the Document (%1 <> %2).';
        ErrNoCustRefFound: Label 'Active Customer Reference %1 was not found.';
    begin
        rSalesLine.SetRange("Document Type", pSalesHeader."Document Type");
        rSalesLine.SetRange("Document No.", pSalesHeader."No.");
        rSalesLine.SetFilter("HISCustomer Reference", '<>%1', '');
        if not rSalesLine.FindSet() then
            exit
        else begin
            CustRef := rSalesLine."HISCustomer Reference";
            JobNo := rSalesLine."Job No.";
            repeat
                if rSalesLine."HISCustomer Reference" <> CustRef then
                    Error(ErrCustRef, CustRef, rSalesLine."HISCustomer Reference");
            until rSalesLine.Next() = 0;
        end;

        rCustRef.SetRange("Customer Reference No.", CustRef);
        rCustRef.SetRange("Job No.", JobNo);
        rCustRef.SetRange(Treated, false);
        if not rCustRef.FindFirst() then
            Error(ErrNoCustRefFound, CustRef, JobNo);

        if pSalesHeader."Bill-to Customer No." <> rCustRef."Customer No." then
            pSalesHeader.Validate("Sell-to Customer No.", rCustRef."Customer No.");
        pSalesHeader."Your Reference" := CustRef;
        pSalesHeader.Modify(true);
    end;

    procedure CheckMandatoryAuditPurchase(pPurchHeader: Record "Purchase Header")
    var
        AuditType: Record "HISAudit Type";
        NewAuditMgt: Codeunit "HISNew Audit Management";
    begin
        if pPurchHeader."Document Type" = pPurchHeader."Document Type"::Order then begin
            AuditType.SetRange("Document Type", AuditType."Document Type"::"Purchase Order");
            AuditType.SetRange(Mandatory, true);
            if AuditType.FindFirst() then begin
                if AuditType."Purchase Order Type" <> '' then
                    if pPurchHeader.KVSKBAPurchaseOrderType <> AuditType."Purchase Order Type" then
                        exit;
                NewAuditMgt.CreateAudit(Enum::HISAuditTypes::Vendor, pPurchHeader."Buy-from Vendor No.", Enum::HISAuditDocumentTypes::"Purchase Order", pPurchHeader."No.", AuditType.Code, pPurchHeader."Document Date", pPurchHeader."HISaWF - Project No.");
            end;
        end;

        if pPurchHeader."Document Type" = pPurchHeader."Document Type"::Invoice then begin
            AuditType.SetRange("Document Type", AuditType."Document Type"::"Purchase Invoice");
            AuditType.SetRange(Mandatory, true);
            if AuditType.FindFirst() then begin
                if AuditType."Purchase Order Type" <> '' then
                    if pPurchHeader.KVSKBAPurchaseOrderType <> AuditType."Purchase Order Type" then
                        exit;
                NewAuditMgt.CreateAudit(Enum::HISAuditTypes::Vendor, pPurchHeader."Buy-from Vendor No.", Enum::HISAuditDocumentTypes::"Purchase Invoice", pPurchHeader."No.", AuditType.Code, pPurchHeader."Document Date", pPurchHeader."HISaWF - Project No.");
            end;
        end;
    end;

    procedure CheckMinOrderValue(pPurchHeader: Record "Purchase Header")
    var
        rPurchSetup: Record "Purchases & Payables Setup";
        rVendor: Record Vendor;
        ConfTextMinOrdVal: Label 'The order Value %1 is less than Min. Order Value %2. Do you want to continue?';
    begin
        rPurchSetup.Get();
        if rPurchSetup."HISCheck Min. Order Value" <> 0 then begin
            pPurchHeader.CalcFields(Amount);
            rVendor.Get(pPurchHeader."Buy-from Vendor No.");
            if rVendor."HISMin. Order Value" = 0 then
                exit
            else
                if pPurchHeader.Amount < rVendor."HISMin. Order Value" then
                    if not Confirm(ConfTextMinOrdVal, false, pPurchHeader.Amount, rVendor."HISMin. Order Value") then
                        Error('');
        end;
    end;

    procedure CheckPurchOrderStatusOnDelete(pPurchHeader: Record "Purchase Header"): Boolean
    var
        lrPurchLine: Record "Purchase Line";
        lrPurchSetup: Record "Purchases & Payables Setup";
    begin
        if pPurchHeader.Status <> pPurchHeader.Status::Released then
            exit(true);
        lrPurchSetup.Get();
        if not lrPurchSetup.HISInterdictDelofReleasedPO then
            exit(true);
        lrPurchLine.SetRange("Document No.", pPurchHeader."No.");
        lrPurchLine.SetFilter(Type, '<>%1', lrPurchLine.Type::" ");
        lrPurchLine.SetFilter("Qty. Received (Base)", '<>%1', 0);
        exit(lrPurchLine.IsEmpty);
    end;

    procedure CheckSalesAmtwithPSP(var SalesHeader: Record "Sales Header")
    var
        Job: Record Job;
        PSPHeader: Record KVSPSAJobPSPHeader;
        PSPLine: Record KVSPSAJobPSPLine;
        Diff: Decimal;
        txtConfPSASalesAmt: Label 'The Sum Invoices for Job %1 is %2 higher than the Order Amount. Do you want to continue?';
        txtEndProcess: Label 'Process was stopped by User.';
    begin
        if not GuiAllowed then
            exit;
        if SalesHeader."Document Type" <> SalesHeader."Document Type"::Invoice then
            exit;
        if SalesHeader."KVSPSAJob No." = '' then
            exit;
        PSPHeader.SetRange("Job No.", SalesHeader."KVSPSAJob No.");
        if not PSPHeader.FindLast() then
            exit;
        PSPLine.SetRange("Job No.", SalesHeader."KVSPSAJob No.");
        PSPLine.SetRange("Version No.", PSPHeader."Version No.");
        PSPLine.SetRange("Job Budget Name", PSPHeader."Job Budget Name");
        PSPLine.CalcSums("Total Price (LCY)");
        if PSPLine."Total Price (LCY)" = 0 then
            exit;
        SalesHeader.CalcFields(Amount);
        if SalesHeader.Amount = 0 then
            exit;
        Job.Get(SalesHeader."KVSPSAJob No.");
        Job.CalcFields(KVSPSAInvoicedLineAmountLCY);
        Diff := PSPLine."Total Price (LCY)" - Job.KVSPSAInvoicedLineAmountLCY - SalesHeader.Amount;
        if Diff < 0 then
            if not Confirm(txtConfPSASalesAmt, false, SalesHeader."KVSPSAJob No.", -Diff) then
                Error(txtEndProcess);
    end;

    procedure CheckSalesLinePrinting(pSalesHeader: Record "Sales Header")
    var
        rSalesLine: Record "Sales Line";
        TotalAmt: Decimal;
    begin
        if pSalesHeader."Document Type" <> pSalesHeader."Document Type"::Invoice then
            exit;
        rSalesLine.SetRange("Document Type", pSalesHeader."Document Type");
        rSalesLine.SetRange("Document No.", pSalesHeader."No.");
        rSalesLine.SetRange(KVSKBAPrintLine, false);
        if not rSalesLine.FindSet() then
            exit;
        repeat
            TotalAmt += rSalesLine."Amount Including VAT";
        until rSalesLine.Next() = 0;
        if TotalAmt <> 0 then
            Error(ErrPrintLine);
        TotalAmt := 0;
        rSalesLine.Reset();
        rSalesLine.SetRange("Document Type", pSalesHeader."Document Type");
        rSalesLine.SetRange("Document No.", pSalesHeader."No.");
        rSalesLine.SetRange(KVSKBAPrintLine, true);
        if rSalesLine.FindSet() then
            repeat
                TotalAmt += rSalesLine."Amount Including VAT";
            until rSalesLine.Next() = 0;
        pSalesHeader.CalcFields("Amount Including VAT");
        if TotalAmt <> pSalesHeader."Amount Including VAT" then
            Error(ErrPrintLine2, TotalAmt);
    end;

    procedure CopyLinkfromAdvToSalesInvoice(AdvPlan: Record "KVSADVAdvance Planning Entry"; SalesHeader: Record "Sales Header")
    var
        DestRecordLink: Record "Record Link";
        RecordLink: Record "Record Link";
        DestRecRef: RecordRef;
    begin
        RecordLink.SetRange("Record ID", AdvPlan.RecordId);
        RecordLink.SetRange(Company, CompanyName);
        RecordLink.SetRange(Type, RecordLink.Type::Link);
        if RecordLink.FindSet() then
            repeat
                DestRecRef.GetTable(SalesHeader);
                DestRecordLink.Init();
                DestRecordLink."Link ID" := 0;
                DestRecordLink."Record ID" := DestRecRef.RecordId;
                DestRecordLink.URL1 := RecordLink.URL1;
                // DestRecordLink.URL2 := RecordLink.URL2;
                // DestRecordLink.URL3 := RecordLink.URL3;
                // DestRecordLink.URL4 := RecordLink.URL4;
                DestRecordLink.Description := RecordLink.Description;
                DestRecordLink.Type := RecordLink.Type;
                DestRecordLink.Created := RecordLink.Created;
                DestRecordLink."User ID" := RecordLink."User ID";
                DestRecordLink.Company := CompanyName;
                DestRecordLink.Notify := false;
                DestRecordLink.Insert();
            until RecordLink.Next() = 0;
    end;

    procedure CopyNotefromPurchInvToPayment(PurchInvHeader: Record "Purch. Inv. Header"; PaymentProposal: Record "OPP Payment Proposal Line")
    var
        DestRecordLink: Record "Record Link";
        RecordLink: Record "Record Link";
        DestRecRef: RecordRef;
    begin
        RecordLink.SetRange("Record ID", PurchInvHeader.RecordId);
        RecordLink.SetRange(Company, CompanyName);
        RecordLink.SetAutoCalcFields(Note);
        if RecordLink.FindSet() then
            repeat
                if RecordLink.Note.HasValue then begin
                    DestRecRef.GetTable(PaymentProposal);
                    DestRecordLink.Init();
                    DestRecordLink."Link ID" := 0;
                    DestRecordLink."Record ID" := DestRecRef.RecordId;
                    DestRecordLink.URL1 := GetUrl(ClientType::Current, CompanyName, ObjectType::Page, Page::"OPP Payment Proposal Lines");
                    DestRecordLink.Type := DestRecordLink.Type::Note;
                    DestRecordLink.Created := RecordLink.Created;
                    DestRecordLink."User ID" := RecordLink."User ID";
                    DestRecordLink.Company := CompanyName;
                    DestRecordLink.Notify := false;
                    DestRecordLink.Note := RecordLink.Note;
                    DestRecordLink.Insert();
                end;
            until RecordLink.Next() = 0;
    end;

    procedure CreateJobShipmentFromSalesOrder(pSalesOrderHeader: Record "Sales Header"): Boolean
    var
        JobsSetup: Record "Jobs Setup";
        KVSPSAJobDocumentHeader: Record "KVSPSAJob Document Header";
        KVSPSAJobDocumentLine: Record "KVSPSAJob Document Line";
        SalesLine: Record "Sales Line";
        KVSPSAJobShipment: Page "KVSPSAJob Shipment";
        NoSalesLineFoundMsg: Label 'No Sales Lines Type Item with Quantity found. It was not possible to create a Job Shipment.';
    begin
        pSalesOrderHeader.TestField(Status, pSalesOrderHeader.Status::Released);
        pSalesOrderHeader.TestField("KVSPSAJob No.");
        JobsSetup.Get();
        SalesLine.SetRange("Document Type", pSalesOrderHeader."Document Type");
        SalesLine.SetRange("Document No.", pSalesOrderHeader."No.");
        SalesLine.SetRange(Type, Enum::"Sales Line Type"::Item);
        SalesLine.SetFilter(Quantity, '<>%1', 0);
        if not SalesLine.FindSet() then begin
            Message(NoSalesLineFoundMsg);
            exit(false);
        end;
        KVSPSAJobDocumentHeader.SetRange("Document Type", Enum::"KVSPSAJob Document Type"::"Job Shipment");
        KVSPSAJobDocumentHeader.SetRange("HISOrder No.", pSalesOrderHeader."No.");
        if KVSPSAJobDocumentHeader.FindFirst() then begin
            KVSPSAJobShipment.SetRecord(KVSPSAJobDocumentHeader);
            KVSPSAJobShipment.RunModal();
            exit(false);
        end;

        KVSPSAJobDocumentHeader.Init();
        KVSPSAJobDocumentHeader."Document Type" := KVSPSAJobDocumentHeader."Document Type"::"Job Shipment";
        if JobsSetup."HISNoSerJob Shipment from SO" <> '' then
            KVSPSAJobDocumentHeader."No. Series" := JobsSetup."HISNoSerJob Shipment from SO";
        KVSPSAJobDocumentHeader.Insert(true);
        KVSPSAJobDocumentHeader.Validate("Sell-to Customer No.", pSalesOrderHeader."Sell-to Customer No.");

#pragma warning disable AL0432 // TODO: - 24.2
        KVSPSAJobDocumentHeader."Your Reference" := CopyStr(pSalesOrderHeader."Your Reference", 1, Maxstrlen(KVSPSAJobDocumentHeader."Your Reference"));
#pragma warning restore AL0432 // TODO: - 24.2
        KVSPSAJobDocumentHeader.Validate("Order Date", pSalesOrderHeader."Order Date");
        KVSPSAJobDocumentHeader.Validate("Posting Date", pSalesOrderHeader."Posting Date");
        KVSPSAJobDocumentHeader.Validate("Shipment Date", pSalesOrderHeader."Shipment Date");
        KVSPSAJobDocumentHeader.Validate("Shipment Method Code", pSalesOrderHeader."Shipment Method Code");
        KVSPSAJobDocumentHeader.Validate("Location Code", pSalesOrderHeader."Location Code");
        KVSPSAJobDocumentHeader."Salesperson Code" := pSalesOrderHeader."Salesperson Code";
        KVSPSAJobDocumentHeader."Order Class" := pSalesOrderHeader."Order Class";
        KVSPSAJobDocumentHeader.Validate("Job No.", pSalesOrderHeader."KVSPSAJob No.");
        KVSPSAJobDocumentHeader.Validate("Ship-to Code", pSalesOrderHeader."Ship-to Code");
        KVSPSAJobDocumentHeader.Validate("Reason Code", pSalesOrderHeader."Reason Code");
        KVSPSAJobDocumentHeader."Document Date" := Today;
        KVSPSAJobDocumentHeader.Validate(KVSPSAArea, pSalesOrderHeader.Area);
        KVSPSAJobDocumentHeader.Validate("Transaction Specification", pSalesOrderHeader."Transaction Specification");
        KVSPSAJobDocumentHeader.Validate("Shipping Agent Code", pSalesOrderHeader."Shipping Agent Code");
        KVSPSAJobDocumentHeader.Validate("HISOrder No.", pSalesOrderHeader."No.");
        KVSPSAJobDocumentHeader."Ship-to Name" := pSalesOrderHeader."Ship-to Name";
        KVSPSAJobDocumentHeader."Ship-to Name 2" := pSalesOrderHeader."Ship-to Name 2";
        KVSPSAJobDocumentHeader."Ship-to Address" := pSalesOrderHeader."Ship-to Address";
        KVSPSAJobDocumentHeader."Ship-to Address 2" := pSalesOrderHeader."Ship-to Address 2";
        KVSPSAJobDocumentHeader."Ship-to City" := pSalesOrderHeader."Ship-to City";
        KVSPSAJobDocumentHeader."Ship-to Contact" := pSalesOrderHeader."Ship-to Contact";
        KVSPSAJobDocumentHeader."Ship-to Post Code" := pSalesOrderHeader."Ship-to Post Code";
        KVSPSAJobDocumentHeader."Ship-to County" := pSalesOrderHeader."Ship-to County";
        KVSPSAJobDocumentHeader."Ship-to Country/Region Code" := pSalesOrderHeader."Ship-to Country/Region Code";
        KVSPSAJobDocumentHeader."HISShip-to Contact No." := pSalesOrderHeader.KVSKBAShiptoContactNo;
        KVSPSAJobDocumentHeader.Modify(true);

        repeat
            KVSPSAJobDocumentLine.Init();
            KVSPSAJobDocumentLine."Document Type" := KVSPSAJobDocumentHeader."Document Type";
            KVSPSAJobDocumentLine."Document No." := KVSPSAJobDocumentHeader."No.";
            KVSPSAJobDocumentLine."Line No." := SalesLine."Line No.";
            KVSPSAJobDocumentLine.Validate("Job No.", SalesLine."Job No.");
            KVSPSAJobDocumentLine.Validate(Type, KVSPSAJobDocumentLine.Type::Item);
            KVSPSAJobDocumentLine.Validate("No.", SalesLine."No.");
            KVSPSAJobDocumentLine.Insert(true);
            KVSPSAJobDocumentLine.Validate("Variant Code", SalesLine."Variant Code");
            KVSPSAJobDocumentLine.Validate(Quantity, SalesLine.Quantity);
            KVSPSAJobDocumentLine.Validate("Unit Cost (LCY)", SalesLine."Unit Cost (LCY)");
            KVSPSAJobDocumentLine.Validate("Unit of Measure Code", SalesLine."Unit of Measure Code");
            KVSPSAJobDocumentLine.Validate("Location Code", SalesLine."Location Code");
            KVSPSAJobDocumentLine.Validate("Work Package Code", SalesLine."KVSPSAWork Package Code");
            KVSPSAJobDocumentLine.Validate("Work Type Code", SalesLine."Work Type Code");
            KVSPSAJobDocumentLine.Validate("Phase Code", SalesLine."KVSPSAPhase Code");
            KVSPSAJobDocumentLine.Validate("Task Code", SalesLine."KVSPSATask Code");
            KVSPSAJobDocumentLine.Validate("Step Code", SalesLine."KVSPSAStep Code");
            KVSPSAJobDocumentLine.Validate("Transaction Type", SalesLine."Transaction Type");
            KVSPSAJobDocumentLine.Validate("Transport Method", SalesLine."Transport Method");
            KVSPSAJobDocumentLine.Validate(KVSPSAArea, SalesLine.Area);
            KVSPSAJobDocumentLine.Validate("Shipment Date", SalesLine."Shipment Date");
            KVSPSAJobDocumentLine.Validate("Budget Line No.", SalesLine."KVSPSABudget Line No.");
            KVSPSAJobDocumentLine.Modify(true);
        until SalesLine.Next() = 0;

        Commit();

        KVSPSAJobShipment.SetRecord(KVSPSAJobDocumentHeader);
        KVSPSAJobShipment.RunModal();
    end;

    procedure GetNextSAPTransNo(pCode: Code[20]): Integer
    var
        rSAPProtocol: Record "HISSAP Interface Protocol";
    begin
        if CompanyName = '' then
            exit;
        rSAPProtocol.SetRange(Interface, pCode);
        if rSAPProtocol.FindLast() then
            exit(rSAPProtocol."Transaction No." + 1)
        else
            exit(1);
    end;

    procedure GetPurchaserFromUserID(pUserID: Code[20]) pPurchaser: Code[20]
    var
        rUser: Record "User Setup";
    begin
        pPurchaser := '';
        if rUser.Get(pUserID) then
            if rUser."Salespers./Purch. Code" <> '' then
                pPurchaser := rUser."Salespers./Purch. Code";
        exit(pPurchaser);
    end;

    procedure InsertSAPProtocol(pInterfaceCode: Code[20]; SAPDirection: Enum HISSAPDirection; pType: Enum HISSAPActionType; pDescription: Text[250]; pTransactionNo: Integer)
    var
        HISSAPInterfaceProtocol: Record "HISSAP Interface Protocol";
    begin
        if CompanyName = '' then
            exit;
        HISSAPInterfaceProtocol.Init();
        HISSAPInterfaceProtocol.Date := Today;
        HISSAPInterfaceProtocol.Time := Time;
        HISSAPInterfaceProtocol."User ID" := UserId;
        HISSAPInterfaceProtocol.Interface := pInterfaceCode;
        HISSAPInterfaceProtocol.Direction := SAPDirection;
        HISSAPInterfaceProtocol.Type := pType;
        HISSAPInterfaceProtocol.Description := pDescription;
        HISSAPInterfaceProtocol."Transaction No." := pTransactionNo;
        HISSAPInterfaceProtocol.Insert(true);
    end;

    procedure OpenRelatedPurchOrder(pDocType: Option Invoice,"Posted Invoice"; pDocNo: Code[20]; pLineNo: Integer; pOrderNo: Code[20]; pOrderLineNo: Integer)
    var
        PurchLineRel: Record "CDC Purchase Line Relationship";
        PurchHeader: Record "Purchase Header";
        ArchPurchHeader: Record "Purchase Header Archive";
        ArchPurchLine: Record "Purchase Line Archive";
        PurchaseOrder: Page "Purchase Order";
        PurchOrderArchive: Page "Purchase Order Archive";
    begin
        if pOrderNo <> '' then
            if PurchHeader.Get(PurchHeader."Document Type"::Order, pOrderNo) then begin
                PurchaseOrder.SetRecord(PurchHeader);
                PurchaseOrder.RunModal();
                exit;
            end;

        case pDocType of
            pDocType::Invoice:

                if PurchLineRel.ReadPermission then begin
                    PurchLineRel.Reset();
                    PurchLineRel.SetRange("Document Type", PurchLineRel."Document Type"::Invoice);
                    PurchLineRel.SetRange("Document No.", pDocNo);
                    PurchLineRel.SetRange("Document Line No.", pLineNo);
                    PurchLineRel.SetRange("Related Document Type", PurchLineRel."Related Document Type"::Order);
                    if PurchLineRel.FindFirst() then begin
                        PurchHeader.Get(PurchHeader."Document Type"::Order, PurchLineRel."Related Document No.");
                        PurchaseOrder.SetRecord(PurchHeader);
                        PurchaseOrder.RunModal();
                        exit;
                    end;
                end;
            pDocType::"Posted Invoice":

                if ArchPurchLine.ReadPermission then begin
                    ArchPurchLine.Reset();
                    ArchPurchLine.SetRange("Document Type", ArchPurchLine."Document Type"::Order);
                    ArchPurchLine.SetRange("Document No.", pOrderNo);
                    ArchPurchLine.SetRange("Line No.", pOrderLineNo);  //dako-m
                    if ArchPurchLine.FindLast() then begin
                        ArchPurchHeader.Get(ArchPurchLine."Document Type", ArchPurchLine."Document No.", ArchPurchLine."Doc. No. Occurrence", ArchPurchLine."Version No.");
                        PurchOrderArchive.SetRecord(ArchPurchHeader);
                        PurchOrderArchive.RunModal();
                        exit;
                    end;
                end;
        end;
        Message(NoOrderFoundMsg, pDocNo, pLineNo);
    end;

    procedure SetJobNoPurch(var prPurchHeader: Record "Purchase Header")
    var
        lPurchLineRel: Record "CDC Purchase Line Relationship";
        lTempPurchLineRel: Record "CDC Purchase Line Relationship" temporary;
        lPurchLine: Record "Purchase Line";
        lTempPurchLine: Record "Purchase Line" temporary;
        PurchSetup: Record "Purchases & Payables Setup";
        lMultiple: Boolean;
        lJobNo: Code[20];
    begin
        prPurchHeader.CalcFields(Amount);
        prPurchHeader."HISaWF Amount" := prPurchHeader.Amount;
        prPurchHeader.Validate("HISaWF Work Package Code", GetWorkPackage(prPurchHeader));
        prPurchHeader.Modify();

        if not IsaWFProjectNoActive() then begin
            Commit();
            exit;
        end;
        lJobNo := GetJobNo(prPurchHeader, lMultiple);

        if (lJobNo = '') and (prPurchHeader."HISaWF - Project No." = '') then begin
            Commit();
            exit;
        end;
        PurchSetup.Get();
        if not PurchSetup."HISAlways continue Workflow" then
            if GuiAllowed then
                if not Confirm(ConfirmWorkflowQst, true) then begin
                    prPurchHeader."HISaWF - Project No." := '';
                    prPurchHeader."HISaWF - Responsibility Center" := '';
                    prPurchHeader.Modify();
                    Commit();
                    exit;
                end;

        if lJobNo = '' then begin
            Commit();
            exit;
        end;

        prPurchHeader.SetHideValidationDialog(true);
        if lMultiple = false then begin
            if prPurchHeader."KVSPSAJob No." = '' then begin
                prPurchHeader.Validate("KVSPSAJob No.", lJobNo);
                prPurchHeader."HISaWF - Project No." := lJobNo;
                prPurchHeader."HISaWF - Responsibility Center" := GetResponsibilityCenter(lJobNo);
                prPurchHeader.Modify();
            end else begin
                prPurchHeader."HISaWF - Project No." := lJobNo;
                prPurchHeader."HISaWF - Responsibility Center" := GetResponsibilityCenter(lJobNo);
                prPurchHeader.Modify();
            end;
            Commit();
        end else begin
            lPurchLine.Reset();
            lPurchLine.SetRange("Document Type", prPurchHeader."Document Type");
            lPurchLine.SetRange("Document No.", prPurchHeader."No.");
            lPurchLine.SetRange(lPurchLine."Receipt No.", '');
            Clear(lTempPurchLine);
            if lPurchLine.FindSet() then
                repeat
                    lTempPurchLine.Init();
                    lTempPurchLine.TransferFields(lPurchLine);
                    lTempPurchLine."Document Type" := lPurchLine."Document Type";
                    lTempPurchLine."Document No." := lPurchLine."Document No.";
                    lTempPurchLine."Line No." := lPurchLine."Line No.";
                    lTempPurchLine.Insert();
                    lPurchLineRel.SetRange("Document Type", lPurchLine."Document Type");
                    lPurchLineRel.SetRange("Document No.", lPurchLine."Document No.");
                    lPurchLineRel.SetRange("Document Line No.", lPurchLine."Line No.");
                    if lPurchLineRel.FindSet() then
                        repeat
                            lTempPurchLineRel.Init();
                            lTempPurchLineRel.TransferFields(lPurchLineRel);
                            lTempPurchLineRel."Document Type" := lPurchLineRel."Document Type";
                            lTempPurchLineRel."Document No." := lPurchLineRel."Document No.";
                            lTempPurchLineRel."Document Line No." := lPurchLineRel."Document Line No.";
                            lTempPurchLineRel.Insert();
                            lPurchLineRel."Suppress Matched Error" := true;
                            lPurchLineRel.Modify();
                        until lPurchLineRel.Next() = 0;
                until lPurchLine.Next() = 0;
            prPurchHeader."KVSPSAJob No." := '';
            prPurchHeader."HISaWF - Project No." := lJobNo;
            prPurchHeader."HISaWF - Responsibility Center" := GetResponsibilityCenter(lJobNo);
            prPurchHeader.Modify();
            lPurchLine.Reset();
            lTempPurchLine.SetRange("Qty. Received (Base)", 0);
            if lTempPurchLine.FindSet(false) then
                repeat
                    lPurchLine.Get(lTempPurchLine."Document Type", lTempPurchLine."Document No.", lTempPurchLine."Line No.");
                    lPurchLine.Validate("Job No.", lTempPurchLine."Job No.");
                    if lPurchLine.Type = lPurchLine.Type::Resource then
                        lPurchLine.Validate("KVSPSATo-Do No.", lTempPurchLine."KVSPSATo-Do No.");
                    lPurchLine.Validate("Unit Cost", lTempPurchLine."Unit Cost");
                    lPurchLine.Validate("KVSPSAWork Package Code", lTempPurchLine."KVSPSAWork Package Code");
                    lPurchLine.Validate("Responsibility Center", lTempPurchLine."Responsibility Center");
                    lPurchLine.Validate("Dimension Set ID", lTempPurchLine."Dimension Set ID");
                    DimensionManagement.UpdateGlobalDimFromDimSetID(lPurchLine."Dimension Set ID", lPurchLine."Shortcut Dimension 1 Code", lPurchLine."Shortcut Dimension 2 Code");
                    lPurchLine.Modify(true);
                    lTempPurchLineRel.SetRange("Document Type", lPurchLine."Document Type");
                    lTempPurchLineRel.SetRange("Document No.", lPurchLine."Document No.");
                    lTempPurchLineRel.SetRange("Document Line No.", lPurchLine."Line No.");
                    if lTempPurchLineRel.FindSet() then
                        repeat
                            lPurchLineRel.Init();
                            lPurchLineRel.TransferFields(lTempPurchLineRel);
                            lPurchLineRel."Document Type" := lTempPurchLineRel."Document Type";
                            lPurchLineRel."Document No." := lTempPurchLineRel."Document No.";
                            lPurchLineRel."Document Line No." := lTempPurchLineRel."Document Line No.";
                            lPurchLineRel."Suppress Matched Error" := false;
                            if not lPurchLineRel.Insert() then;
                        until lTempPurchLineRel.Next() = 0;
                until lTempPurchLine.Next() = 0;
            Commit();
        end;
    end;

    procedure SetResponsibilityCenter()
    var
        rRespCenter: Record "Responsibility Center";
        UserSetup: Record "User Setup";
        fRespCenterList: Page "Responsibility Center List";
        txtRespCenterInfoMessage: Label 'You joined Responsibility Center %1 %2';
    begin
        if not GuiAllowed then
            exit;
        if UserSetup.Get(UserId) then begin
            if (UserSetup.HISResponsibilityCenterFilter = UserSetup.HISResponsibilityCenterFilter) or
               (UserSetup.HISResponsibilityCenterFilter = '')
            then
                exit;
            rRespCenter.FilterGroup := 2;
            rRespCenter.SetFilter(Code, UserSetup.HISResponsibilityCenterFilter);
            rRespCenter.FilterGroup := 0;
            fRespCenterList.LookupMode(true);
            fRespCenterList.SetTableView(rRespCenter);
            if fRespCenterList.RunModal() = Action::LookupOK then begin
                fRespCenterList.GetRecord(rRespCenter);
                UserSetup.HISResponsibilityCenterFilter := rRespCenter.Code;
                UserSetup."Sales Resp. Ctr. Filter" := rRespCenter.Code;
                UserSetup."Purchase Resp. Ctr. Filter" := rRespCenter.Code;
                UserSetup.Modify();
                Message(txtRespCenterInfoMessage, rRespCenter.Code, rRespCenter.Name);
            end;
        end;
    end;

    procedure UpdateDocsFromJob(JobPar: Record Job; FromDeletePar: Boolean; DefDimPar: Record "Default Dimension"; UserQuestionPar: Boolean)
    var
        PurchaseHeader: Record "Purchase Header";
        SalesHeader: Record "Sales Header";
        DimMgt: Codeunit DimensionManagement;
        ExtDimMgt: Codeunit HISExtDimensionMgt;
        ChangePurchDimLoc: Boolean;
        ChangeSalesDimLoc: Boolean;
        OldDimensionSetIDLoc: Integer;
    begin
        ChangeSalesDimLoc := true;
        ChangePurchDimLoc := true;

        SalesHeader.SetRange("KVSPSAJob No.", JobPar."No.");
        SalesHeader.SetRange(Status, SalesHeader.Status::Open);

        if UserQuestionPar then begin
            if not SalesHeader.IsEmpty then
                ChangeSalesDimLoc := Confirm(ConfChangeDimSales, false, DefDimPar."Dimension Code")
            else
                ChangeSalesDimLoc := true;
        end else
            ChangeSalesDimLoc := true;

        if ChangeSalesDimLoc then begin
            SalesHeader.Reset();
            SalesHeader.SetRange(SalesHeader."KVSPSAJob No.", JobPar."No.");
            SalesHeader.SetRange(SalesHeader.Status, SalesHeader.Status::Open);
            if SalesHeader.FindSet(true) then
                repeat
                    SalesHeader.SetHideValidationDialog(true);
                    OldDimensionSetIDLoc := SalesHeader."Dimension Set ID";
                    SalesHeader."Dimension Set ID" :=
                      ExtDimMgt.UpdateDimensionInExistingSet(SalesHeader."Dimension Set ID", DefDimPar."Dimension Code", DefDimPar."Dimension Value Code", FromDeletePar, 2);
                    if OldDimensionSetIDLoc <> SalesHeader."Dimension Set ID" then begin
                        // Only if the change has an effect, the change should be modified and transferred to Budget Line?
                        DimMgt.UpdateGlobalDimFromDimSetID(SalesHeader."Dimension Set ID", SalesHeader."Shortcut Dimension 1 Code", SalesHeader."Shortcut Dimension 2 Code");

                        SalesHeader.Modify();
                        //(TRUE);
                        if SalesHeader.SalesLinesExist() then
                            SalesHeader.UpdateAllLineDim(SalesHeader."Dimension Set ID", OldDimensionSetIDLoc);
                        //VALIDATE("Shortcut Dimension 1 Code");
                        //UpdateSingleDimInBudgetLineFromPSPLine(PSPLineLoc,FromDeletePar,DefDimPar."Dimension Code",DefDimPar."Dimension Value Code");
                    end;
                until SalesHeader.Next() = 0;
        end;

        PurchaseHeader.SetRange("KVSPSAJob No.", JobPar."No.");
        PurchaseHeader.SetRange(Status, SalesHeader.Status::Open);

        if UserQuestionPar then begin
            if not PurchaseHeader.IsEmpty then
                ChangePurchDimLoc := Confirm(ConfChangeDimPurch, false, DefDimPar."Dimension Code")
            else
                ChangePurchDimLoc := true;
        end else
            ChangePurchDimLoc := true;

        if ChangePurchDimLoc then begin
            PurchaseHeader.Reset();
            PurchaseHeader.SetRange(PurchaseHeader."KVSPSAJob No.", JobPar."No.");
            PurchaseHeader.SetRange(PurchaseHeader.Status, PurchaseHeader.Status::Open);
            if PurchaseHeader.FindSet(true) then
                repeat
                    PurchaseHeader.SetHideValidationDialog(true);
                    OldDimensionSetIDLoc := PurchaseHeader."Dimension Set ID";
                    PurchaseHeader."Dimension Set ID" :=
                      ExtDimMgt.UpdateDimensionInExistingSet(PurchaseHeader."Dimension Set ID", DefDimPar."Dimension Code", DefDimPar."Dimension Value Code", FromDeletePar, 2);
                    if OldDimensionSetIDLoc <> PurchaseHeader."Dimension Set ID" then begin
                        // Only if the change has an effect, the change should be modified and transferred to Budget Line?
                        DimMgt.UpdateGlobalDimFromDimSetID(PurchaseHeader."Dimension Set ID", PurchaseHeader."Shortcut Dimension 1 Code", PurchaseHeader."Shortcut Dimension 2 Code");
                        PurchaseHeader.Modify();//(TRUE);
                        if PurchaseHeader.PurchLinesExist() then
                            PurchaseHeader.UpdateAllLineDim(PurchaseHeader."Dimension Set ID", OldDimensionSetIDLoc);
                        //VALIDATE("Shortcut Dimension 1 Code");
                        //UpdateSingleDimInBudgetLineFromPSPLine(PSPLineLoc,FromDeletePar,DefDimPar."Dimension Code",DefDimPar."Dimension Value Code");
                    end;
                until PurchaseHeader.Next() = 0;
        end;
    end;

    local procedure CreateBudhetLineForJobShipment(pJobDocHdr: Record "KVSPSAJob Document Header"; pJobDocLine: Record "KVSPSAJob Document Line"; pPSPLine: Record KVSPSAJobPSPLine): Integer
    var
        JobBudgetEntryLoc: Record "KVSPSA Job Budget Entry";
        rJobBudgetLine: Record "KVSPSA Job Budget Line";
        rNewJobBudgetLine: Record "KVSPSA Job Budget Line";
        NextNoLoc: Integer;
    begin
        rJobBudgetLine.SetRange("Job No.", pJobDocLine."Job No.");
        rJobBudgetLine.SetRange("Job Budget Name", pPSPLine."Job Budget Name");
        rJobBudgetLine.SetRange("Work Package Code", pJobDocLine."Work Package Code");
        rJobBudgetLine.SetRange("Phase Code", pPSPLine."Phase Code");
        rJobBudgetLine.SetRange("Task Code", pPSPLine."Task Code");
        rJobBudgetLine.SetRange("Step Code", pPSPLine."Step Code");
        rJobBudgetLine.SetRange("Version No.", pPSPLine."Version No.");
        if rJobBudgetLine.FindLast() then begin
            rNewJobBudgetLine.Init();
            rNewJobBudgetLine.Type := rNewJobBudgetLine.Type::Item;
            rNewJobBudgetLine."Phase Code" := rJobBudgetLine."Phase Code";
            rNewJobBudgetLine."Task Code" := rJobBudgetLine."Task Code";
            rNewJobBudgetLine."Step Code" := rJobBudgetLine."Step Code";
            rNewJobBudgetLine.Validate("Job No.", rJobBudgetLine."Job No.");
            rNewJobBudgetLine.Validate("Job Budget Name", rJobBudgetLine."Job Budget Name");
            rNewJobBudgetLine.Validate("Work Package Code", rJobBudgetLine."Work Package Code");
            rNewJobBudgetLine."Version No." := pPSPLine."Version No.";
            rNewJobBudgetLine."Line No." := rJobBudgetLine."Line No." + 10000;
            rNewJobBudgetLine."PSP Line No." := pPSPLine."Line No.";
            rNewJobBudgetLine.Active := pPSPLine.Active;
            rNewJobBudgetLine."Invoice Currency Date" := pPSPLine."Invoice Currency Date";
            rNewJobBudgetLine."Invoice Currency Factor" := pPSPLine."Invoice Currency Factor";
            rNewJobBudgetLine."Starting Date" := pPSPLine."Starting Date";
            rNewJobBudgetLine."Ending Date" := pPSPLine."Ending Date";
            if rNewJobBudgetLine."Starting Date" = 0D then
                rNewJobBudgetLine."Starting Date" := WorkDate();
            if rNewJobBudgetLine."Ending Date" = 0D then
                rNewJobBudgetLine."Ending Date" := WorkDate();
            rNewJobBudgetLine.Insert(true);
            rNewJobBudgetLine.Validate("No.", pJobDocLine."No.");
            rNewJobBudgetLine.Validate("Unit of Measure Code", pJobDocLine."Unit of Measure Code");
            rNewJobBudgetLine.Validate(Quantity, pJobDocLine.Quantity);
            rNewJobBudgetLine.Validate("Ending Date");
            if rNewJobBudgetLine."Duration in Days" = 0 then
                rNewJobBudgetLine."Duration in Days" := 1;
            rNewJobBudgetLine.Modify(true);
            rNewJobBudgetLine.UpdateItemPurchQTYPrice();
            rNewJobBudgetLine.UpdateItemSalesQTYPrice();
            rNewJobBudgetLine.AutoAllocation();
            rNewJobBudgetLine.Modify(true);

            Clear(JobBudgetEntryLoc);

            if JobBudgetEntryLoc.Find('+') then
                NextNoLoc := JobBudgetEntryLoc."Entry No." + 1
            else
                NextNoLoc := 1;

            JobBudgetEntryLoc.Init();
            JobBudgetEntryLoc."Entry No." := NextNoLoc;
            JobBudgetEntryLoc."Job No." := rNewJobBudgetLine."Job No.";
            JobBudgetEntryLoc."Job Budget Name" := rNewJobBudgetLine."Job Budget Name";
            JobBudgetEntryLoc."Version No." := rNewJobBudgetLine."Version No.";
            JobBudgetEntryLoc."PSP Line No." := rNewJobBudgetLine."PSP Line No.";
            JobBudgetEntryLoc."Line No." := rNewJobBudgetLine."Line No.";
            JobBudgetEntryLoc."PSP Status" := rNewJobBudgetLine.PSPLineStatus;
            JobBudgetEntryLoc.Date := WorkDate();
            JobBudgetEntryLoc."Unit of Measure Code" := pJobDocLine."Unit of Measure Code";
            JobBudgetEntryLoc.Validate(Quantity, pJobDocLine.Quantity);
            JobBudgetEntryLoc.Insert(true);

            rNewJobBudgetLine.Validate("Progress %");
            rNewJobBudgetLine.Modify();

            exit(rNewJobBudgetLine."Line No.");
        end;
        exit(0);
    end;

    local procedure GetJobNo(pPurchHeader: Record "Purchase Header"; var pMultiple: Boolean) cJobNo: Code[20]
    var
        rPurchLine: Record "Purchase Line";
        iUnitCost: Decimal;
    begin
        rPurchLine.SetRange("Document Type", pPurchHeader."Document Type");
        rPurchLine.SetRange("Document No.", pPurchHeader."No.");
        rPurchLine.SetFilter("Job No.", '<>%1', '');
        if rPurchLine.FindSet() then
            repeat
                if cJobNo = '' then begin
                    cJobNo := rPurchLine."Job No.";
                    iUnitCost := rPurchLine."Unit Cost" * rPurchLine.Quantity;
                end;
                if cJobNo <> rPurchLine."Job No." then begin
                    pMultiple := true;
                    if iUnitCost < (rPurchLine."Unit Cost" * rPurchLine.Quantity) then begin
                        cJobNo := rPurchLine."Job No.";
                        iUnitCost := rPurchLine."Unit Cost" * rPurchLine.Quantity;
                    end;
                end;
            until rPurchLine.Next() = 0;
        exit(cJobNo);
    end;

    local procedure GetResponsibilityCenter(pJobNo: Code[20]) pRCCode: Code[20]
    var
        rJob: Record Job;
    begin
        rJob.Get(pJobNo);
        pRCCode := rJob."KVSPSAResponsibility Center";
        exit(pRCCode);
    end;

    local procedure GetWorkPackage(pPurchHeader: Record "Purchase Header"): Code[20]
    var
        PurchLine: Record "Purchase Line";
        TempPurchLine: Record "Purchase Line" temporary;
        lWorkPackage: Code[20];
        lAmount: Decimal;
    begin
        PurchLine.SetCurrentKey("KVSPSAWork Package Code");
        PurchLine.SetRange("Document Type", pPurchHeader."Document Type");
        PurchLine.SetRange("Document No.", pPurchHeader."No.");
        PurchLine.SetFilter("KVSPSAWork Package Code", '<>%1', '');
        if PurchLine.FindSet(false) then
            repeat
                TempPurchLine.SetRange("KVSPSAWork Package Code", PurchLine."KVSPSAWork Package Code");
                if not TempPurchLine.FindFirst() then begin
                    TempPurchLine.Init();
                    TempPurchLine."Document Type" := PurchLine."Document Type";
                    TempPurchLine."Document No." := PurchLine."Document No.";
                    TempPurchLine."Line No." := PurchLine."Line No.";
                    TempPurchLine.Amount := PurchLine.Amount;
                    TempPurchLine."KVSPSAWork Package Code" := PurchLine."KVSPSAWork Package Code";
                    TempPurchLine.Insert();
                end else begin
                    TempPurchLine.Amount += PurchLine.Amount;
                    TempPurchLine.Modify();
                end;
            until PurchLine.Next() = 0;
        lAmount := 0;
        TempPurchLine.Reset();
        if TempPurchLine.FindSet() then
            repeat
                if lAmount < TempPurchLine.Amount then begin
                    lAmount := TempPurchLine.Amount;
                    lWorkPackage := TempPurchLine."KVSPSAWork Package Code";
                end;
            until TempPurchLine.Next() = 0;
        exit(lWorkPackage);
    end;

    local procedure IsaWFProjectNoActive(): Boolean
    var
        aWFCondLine: Record "aWF - Table Condition Line";
    begin
        aWFCondLine.SetRange(Type, aWFCondLine.Type::Field);
        aWFCondLine.SetRange("Table Condition Table ID", 38);
        aWFCondLine.SetRange("Field ID", 50010);
        aWFCondLine.SetRange(Enabled, true);
        exit(aWFCondLine.FindFirst());
    end;

    [EventSubscriber(ObjectType::Table, Database::Vendor, OnBeforeVATRegistrationValidation, '', false, false)]
    local procedure EvaluateVATRegNoCheck(var Vendor: Record Vendor; var IsHandled: Boolean)
    var
        PurchSetup: Record "Purchases & Payables Setup";
    begin
        PurchSetup.Get();
        IsHandled := PurchSetup.HISSkipVATRegNoValidation;
    end;
}
