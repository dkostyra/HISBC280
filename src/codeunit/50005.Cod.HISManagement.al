codeunit 50005 "HIS Management"
{
    // ---------------------------------------------------------------
    // HÖRMANN INFORMATIONSSYSTEME GmbH
    // ---------------------------------------------------------------
    // No. Update  Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 HISXXX  2019-10-04  DAKO                 Created.
    // 002 HIS012  2019-10-04  DAKO                 New Function "SetJobNoPurch".
    // 003 HIS012  2019-10-09  DAKO                 GetJobNo with max UnitCost
    // 004 HIS029  2019-11-14  DAKO                 Ask for WF Project No to continue WF
    // 005 HIS032  2019-11-25  DAKO                 Do not validate empty Job No.
    // 006 HIS034  2019-12-05  DAKO                 Check if aWF project No is used in WF
    // 007 HIS042  2020-01-20  DAKO                 New Fct. Open Purch. Order or Archive linked to Invoice Line or Posted Invoice Line
    // 008 HIS048  2020-01-21  DAKO  100049042      New Fct. CopyNotefromPurchOrderToPurchInvoice
    // 008 HIS055  2020-01-31  DAKO  100050138      Transfer Dimension Set ID from Temp Record
    // 009 HIS060  2020-02-06  DAKO  100050268      Fill aWF Amount
    // 010 HIS073  2020-04-23  DAKO  100053484      New Function "CheckPurchOrderStatusOnDelete"
    // 011 HIS075  2020-04-29  DAKO  100052240      New Function "CheckFinishEntryOnModifyPurchOrder"
    // 012 HIS100  2020-08-03  DAKO  100057739      New Function "CopyNotefromPurchInvToPurchInvArch"
    // 013 HIS110  2020-08-13  DAKO  KT1281         New Function "CheckSalesLinePrinting"
    // 014 HIS139  2020-10-19  DAKO  HIS139         New Function "CopyLinkfromAdvToSalesInvoice"
    // 015 HIS139  2020-10-20  DAKO  HIS139         New Function "ECMArchivePurchaseOrder"
    // 016 HIS140  2020-11-27  DAKO  HIS140         New Function "CreateAudit"
    // 017 HIS166  2021-01-07  DAKO  HIS166         New Function "CheckMandatoryAuditPurchase"
    // 018 HIS195  2021-02-01  DAKO  HIS195         New Function "CopyNotefromPurchInvToPayment"
    // 019 HIS195  2021-02-03  DAKO  HIS195         Correction: Remove Filter from Temp. Record in Fct. GetWorkPackage
    // 020 HIS201  2021-02-05  DAKO  HIS201         Correction: Add Filter on Job No. to Customer References
    // 021 HIS253  2021-05-10  DAKO  200047176      New Function "UpdateDocsFromJob" to Update Dimensions in open Documents
    // 022 HIS     2021-06-18  DAKO                 New Function CheckBudgetLineForJobShipment
    // 023 HIS446  2022-06-13  DAKO  200073650      New Function SetResponsibilityCenter
    // 024 HIS     2023-08-04  DAKO                 SetJobNoPurch only for Receipt No. = ''

    Permissions = TableData "User Setup" = rm;

    trigger OnRun()
    begin
    end;

    var
        ConfirmWorkflowQst: Label 'Do you want to continue the Workflow with Job No.?';
        NoOrderFoundMsg: Label 'No Purchase Order found for %1 Line %2.';
        DimensionManagement: Codeunit DimensionManagement;
        ErrPrintLine: Label 'The total Amount of not printed Document Lines must be zero!';
        ErrPrintLine2: Label 'The total Amount of printed Document Lines must be %1!';
        ErrAuditMandatory: Label 'Please create an Audit for this Document first.';
        ConfChangeDimSales: Label 'Do you want to update Dimensions in Sales Documents ?';
        ConfChangeDimPurch: Label 'Do you want to update Dimensions in Purchase Documents ?';
        ConfUpdateBudget: Label 'Do you want to create new Job Budget Lines for unassigned Job Document Lines?';
        C_PSA001: Label 'PSP-Line Amounts are different to the detailed planning (=budget lines).\Do you want to update the PSP-Lines? ';

    procedure SetJobNoPurch(var prPurchHeader: Record "Purchase Header")
    var
        lJobNo: Code[20];
        lMultiple: Boolean;
        lPurchLine: Record "Purchase Line";
        lTempPurchLine: Record "Purchase Line" temporary;
        lPurchLineRel: Record "CDC Purchase Line Relationship";
        lTempPurchLineRel: Record "CDC Purchase Line Relationship" temporary;
        PurchSetup: Record "Purchases & Payables Setup";
    begin
        // HIS060.dako++
        prPurchHeader.CalcFields(Amount);
        prPurchHeader."HISaWF Amount" := prPurchHeader.Amount;
        // HIS145.dako++
        prPurchHeader.Validate("HISaWF Work Package Code", GetWorkPackage(prPurchHeader));
        // HIS145.dako--
        prPurchHeader.Modify;
        // HIS060.dako--

        //HIS034.dako++
        if not IsaWFProjectNoActive then begin
            Commit;  // HIS060.dako++
            exit;
        end;
        //HIS034.dako--
        lJobNo := GetJobNo(prPurchHeader, lMultiple);

        if (lJobNo = '') and (prPurchHeader."HISaWF - Project No." = '') then begin
            Commit;
            exit;
        end;
        // HIS.DAKO++
        PurchSetup.Get;
        if not PurchSetup."HISAlways continue Workflow" then
            //HIS029.dako++
            if GuiAllowed then
                if not Confirm(ConfirmWorkflowQst, true) then begin
                    prPurchHeader."HISaWF - Project No." := '';
                    prPurchHeader."HISaWF - Responsibility Center" := '';
                    prPurchHeader.Modify;
                    Commit;
                    exit;
                end;
        //HIS029.dako--

        if lJobNo = '' then begin
            Commit;
            exit;
        end;

        prPurchHeader.SetHideValidationDialog(true);
        if lMultiple = false then begin
            if prPurchHeader."KVSPSAJob No." = '' then begin
                prPurchHeader.Validate("KVSPSAJob No.", lJobNo);
                prPurchHeader."HISaWF - Project No." := lJobNo;
                prPurchHeader."HISaWF - Responsibility Center" := GetResponsibilityCenter(lJobNo);
                prPurchHeader.Modify;
            end else begin
                prPurchHeader."HISaWF - Project No." := lJobNo;
                prPurchHeader."HISaWF - Responsibility Center" := GetResponsibilityCenter(lJobNo);
                prPurchHeader.Modify;
            end;
            Commit;
        end else begin
            lPurchLine.Reset;
            lPurchLine.SetRange("Document Type", prPurchHeader."Document Type");
            lPurchLine.SetRange("Document No.", prPurchHeader."No.");
            lPurchLine.SetRange(lPurchLine."Receipt No.", '');  // HIS.DAKO++
            Clear(lTempPurchLine);
            if lPurchLine.FindSet then
                repeat
                    lTempPurchLine.Init;
                    lTempPurchLine.TransferFields(lPurchLine);
                    lTempPurchLine."Document Type" := lPurchLine."Document Type";
                    lTempPurchLine."Document No." := lPurchLine."Document No.";
                    lTempPurchLine."Line No." := lPurchLine."Line No.";
                    lTempPurchLine.Insert;
                    lPurchLineRel.SetRange("Document Type", lPurchLine."Document Type");
                    lPurchLineRel.SetRange("Document No.", lPurchLine."Document No.");
                    lPurchLineRel.SetRange("Document Line No.", lPurchLine."Line No.");
                    if lPurchLineRel.FindSet then
                        repeat
                            lTempPurchLineRel.Init;
                            lTempPurchLineRel.TransferFields(lPurchLineRel);
                            lTempPurchLineRel."Document Type" := lPurchLineRel."Document Type";
                            lTempPurchLineRel."Document No." := lPurchLineRel."Document No.";
                            lTempPurchLineRel."Document Line No." := lPurchLineRel."Document Line No.";
                            lTempPurchLineRel.Insert;
                            lPurchLineRel."Suppress Matched Error" := true;
                            lPurchLineRel.Modify;
                        until lPurchLineRel.Next = 0;
                until lPurchLine.Next = 0;
            //prPurchHeader.VALIDATE("Job No.",'');   //HIS032.dako-d
            prPurchHeader."KVSPSAJob No." := '';            //HIS032.dako-i
            prPurchHeader."HISaWF - Project No." := lJobNo;
            prPurchHeader."HISaWF - Responsibility Center" := GetResponsibilityCenter(lJobNo);
            prPurchHeader.Modify;
            lPurchLine.Reset;
            lTempPurchLine.SetRange("Qty. Received (Base)", 0);       //HIS032.dako-i
            if lTempPurchLine.FINDSET(FALSE) then
                repeat
                    lPurchLine.Get(lTempPurchLine."Document Type", lTempPurchLine."Document No.", lTempPurchLine."Line No.");
                    lPurchLine.Validate("Job No.", lTempPurchLine."Job No.");
                    if lPurchLine.Type = lPurchLine.Type::Resource then
                        lPurchLine.Validate("KVSPSATo-Do No.", lTempPurchLine."KVSPSATo-Do No.");
                    lPurchLine.Validate("Unit Cost", lTempPurchLine."Unit Cost");
                    lPurchLine.Validate("KVSPSAWork Package Code", lTempPurchLine."KVSPSAWork Package Code");
                    lPurchLine.Validate("Responsibility Center", lTempPurchLine."Responsibility Center");
                    lPurchLine.Validate("Dimension Set ID", lTempPurchLine."Dimension Set ID");  // HIS055.dako++
                    DimensionManagement.UpdateGlobalDimFromDimSetID(lPurchLine."Dimension Set ID", lPurchLine."Shortcut Dimension 1 Code", lPurchLine."Shortcut Dimension 2 Code");
                    lPurchLine.Modify(true);
                    lTempPurchLineRel.SetRange("Document Type", lPurchLine."Document Type");
                    lTempPurchLineRel.SetRange("Document No.", lPurchLine."Document No.");
                    lTempPurchLineRel.SetRange("Document Line No.", lPurchLine."Line No.");
                    if lTempPurchLineRel.FindSet then
                        repeat
                            lPurchLineRel.Init;
                            lPurchLineRel.TransferFields(lTempPurchLineRel);
                            lPurchLineRel."Document Type" := lTempPurchLineRel."Document Type";
                            lPurchLineRel."Document No." := lTempPurchLineRel."Document No.";
                            lPurchLineRel."Document Line No." := lTempPurchLineRel."Document Line No.";
                            lPurchLineRel."Suppress Matched Error" := false;
                            if not lPurchLineRel.Insert then;
                        until lTempPurchLineRel.Next = 0;
                until lTempPurchLine.Next = 0;
            Commit;
        end;
    end;

    local procedure GetWorkPackage(pPurchHeader: Record "Purchase Header"): Code[20]
    var
        PurchLine: Record "Purchase Line";
        TempPurchLine: Record "Purchase Line" temporary;
        lAmount: Decimal;
        lWorkPackage: Code[20];
    begin
        // HIS145.dako++
        PurchLine.SetCurrentKey("KVSPSAWork Package Code");
        PurchLine.SetRange("Document Type", pPurchHeader."Document Type");
        PurchLine.SetRange("Document No.", pPurchHeader."No.");
        PurchLine.SetFilter("KVSPSAWork Package Code", '<>%1', '');
        if PurchLine.FindSet(false) then
            repeat
                TempPurchLine.SetRange("KVSPSAWork Package Code", PurchLine."KVSPSAWork Package Code");
                if not TempPurchLine.FindFirst then begin
                    TempPurchLine.Init;
                    TempPurchLine."Document Type" := PurchLine."Document Type";
                    TempPurchLine."Document No." := PurchLine."Document No.";
                    TempPurchLine."Line No." := PurchLine."Line No.";
                    TempPurchLine.Amount := PurchLine.Amount;
                    TempPurchLine."KVSPSAWork Package Code" := PurchLine."KVSPSAWork Package Code";
                    TempPurchLine.Insert;
                end else begin
                    TempPurchLine.Amount += PurchLine.Amount;
                    TempPurchLine.Modify;
                end;
            until PurchLine.Next = 0;
        lAmount := 0;
        TempPurchLine.Reset;  //DAKO;
        if TempPurchLine.FindSet then
            repeat
                if lAmount < TempPurchLine.Amount then begin
                    lAmount := TempPurchLine.Amount;
                    lWorkPackage := TempPurchLine."KVSPSAWork Package Code";
                end;
            until TempPurchLine.Next = 0;
        exit(lWorkPackage);
        // HIS145.dako--
    end;

    local procedure GetJobNo(pPurchHeader: Record "Purchase Header"; var pMultiple: Boolean) cJobNo: Code[20]
    var
        rPurchLine: Record "Purchase Line";
        iUnitCost: Decimal;
    begin
        rPurchLine.SetRange("Document Type", pPurchHeader."Document Type");
        rPurchLine.SetRange("Document No.", pPurchHeader."No.");
        rPurchLine.SetFilter("Job No.", '<>%1', '');
        if rPurchLine.FindSet then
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

            until rPurchLine.Next = 0;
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

    procedure InsertSAPProtocol(pInterfaceCode: Code[20]; pDirection: Option Incoming,Outgoing; pType: Option Transfer,Processing; pDescription: Text[250]; pTransactionNo: Integer)
    var
        rSAPProtocol: Record "HISSAP Interface Protocol";
    begin
        if CompanyName = '' then
            exit;
        rSAPProtocol.Init;
        rSAPProtocol.Date := Today;
        rSAPProtocol.Time := Time;
        rSAPProtocol."User ID" := UserId;
        rSAPProtocol.Interface := pInterfaceCode;
        rSAPProtocol.Direction := pDirection;
        rSAPProtocol.Type := pType;
        rSAPProtocol.Description := pDescription;
        rSAPProtocol."Transaction No." := pTransactionNo;
        rSAPProtocol.Insert(true);
    end;

    procedure GetNextSAPTransNo(pCode: Code[20]): Integer
    var
        rSAPProtocol: Record "HISSAP Interface Protocol";
    begin
        if CompanyName = '' then
            exit;
        rSAPProtocol.SetRange(Interface, pCode);
        if rSAPProtocol.FindLast then
            exit(rSAPProtocol."Transaction No." + 1)
        else
            exit(1);
    end;

    local procedure IsaWFProjectNoActive(): Boolean
    var
        aWFCondLine: Record "aWF - Table Condition Line";
    begin
        aWFCondLine.SetRange(Type, aWFCondLine.Type::Field);
        aWFCondLine.SetRange("Table Condition Table ID", 38);
        aWFCondLine.SetRange("Field ID", 50010);
        aWFCondLine.SetRange(Enabled, true);
        exit(aWFCondLine.FindFirst);
    end;

    procedure OpenRelatedPurchOrder(pDocType: Option Invoice,"Posted Invoice"; pDocNo: Code[20]; pLineNo: Integer; pOrderNo: Code[20]; pOrderLineNo: Integer)
    var
        PurchHeader: Record "Purchase Header";
        PurchaseOrder: Page "Purchase Order";
        PurchLineRel: Record "CDC Purchase Line Relationship";
        ArchPurchLine: Record "Purchase Line Archive";
        ArchPurchHeader: Record "Purchase Header Archive";
        PurchOrderArchive: Page "Purchase Order Archive";
    begin
        // HIS042.dako++
        if pOrderNo <> '' then
            if PurchHeader.Get(PurchHeader."Document Type"::Order, pOrderNo) then begin
                PurchaseOrder.SetRecord(PurchHeader);
                PurchaseOrder.RunModal;
                exit;
            end;

        case pDocType of
            pDocType::Invoice:
                begin
                    if PurchLineRel.ReadPermission then begin
                        PurchLineRel.Reset;
                        PurchLineRel.SetRange("Document Type", PurchLineRel."Document Type"::Invoice);
                        PurchLineRel.SetRange("Document No.", pDocNo);
                        PurchLineRel.SetRange("Document Line No.", pLineNo);
                        PurchLineRel.SetRange("Related Document Type", PurchLineRel."Related Document Type"::Order);
                        if PurchLineRel.FindFirst then begin
                            PurchHeader.Get(PurchHeader."Document Type"::Order, PurchLineRel."Related Document No.");
                            PurchaseOrder.SetRecord(PurchHeader);
                            PurchaseOrder.RunModal;
                            exit;
                        end;
                    end;
                end;
            pDocType::"Posted Invoice":
                begin
                    if ArchPurchLine.ReadPermission then begin
                        ArchPurchLine.Reset;
                        ArchPurchLine.SetRange("Document Type", ArchPurchLine."Document Type"::Order);
                        ArchPurchLine.SetRange("Document No.", pOrderNo);
                        ArchPurchLine.SetRange("Line No.", pOrderLineNo);  //dako-m
                        if ArchPurchLine.FindLast then begin
                            ArchPurchHeader.Get(ArchPurchLine."Document Type", ArchPurchLine."Document No.", ArchPurchLine."Doc. No. Occurrence", ArchPurchLine."Version No.");
                            PurchOrderArchive.SetRecord(ArchPurchHeader);
                            PurchOrderArchive.RunModal;
                            exit;
                        end;
                    end;
                end;
        end;
        Message(NoOrderFoundMsg, pDocNo, pLineNo);
        // HIS042.dako--
    end;

    procedure CopyNotefromPurchInvToPayment(PurchInvHeader: Record "Purch. Inv. Header"; PaymentProposal: Record "OPP Payment Proposal Line")
    var
        RecordLink: Record "Record Link";
        DestRecordLink: Record "Record Link";
        DestRecRef: RecordRef;
    begin
        // HIS195.dako++
        RecordLink.SetRange("Record ID", PurchInvHeader.RecordId);
        RecordLink.SetRange(Company, CompanyName);
        RecordLink.SetAutoCalcFields(Note);
        if RecordLink.FindSet then begin
            repeat
                if RecordLink.Note.HasValue then begin
                    DestRecRef.GetTable(PaymentProposal);
                    DestRecordLink.Init;
                    DestRecordLink."Link ID" := 0;
                    DestRecordLink."Record ID" := DestRecRef.RecordId;
                    DestRecordLink.URL1 := GetUrl(CLIENTTYPE::Current, CompanyName, OBJECTTYPE::Page, PAGE::"OPP Payment Proposal Lines");
                    DestRecordLink.Type := DestRecordLink.Type::Note;
                    DestRecordLink.Created := RecordLink.Created;
                    DestRecordLink."User ID" := RecordLink."User ID";
                    DestRecordLink.Company := CompanyName;
                    DestRecordLink.Notify := false;
                    DestRecordLink.Note := RecordLink.Note;
                    DestRecordLink.Insert;
                end;
            until RecordLink.Next = 0;
        end;
        // HIS195.dako
    end;

    procedure CopyLinkfromAdvToSalesInvoice(AdvPlan: Record "KVSADVAdvance Planning Entry"; SalesHeader: Record "Sales Header")
    var
        RecordLink: Record "Record Link";
        DestRecordLink: Record "Record Link";
        DestRecRef: RecordRef;
    begin
        // HIS139.dako++
        RecordLink.SetRange("Record ID", AdvPlan.RecordId);
        RecordLink.SetRange(Company, CompanyName);
        RecordLink.SetRange(Type, RecordLink.Type::Link);
        if RecordLink.FindSet then begin
            repeat
                DestRecRef.GetTable(SalesHeader);
                DestRecordLink.Init;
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
                DestRecordLink.Insert;
            until RecordLink.Next = 0;
        end;
        // HIS139.dako--
    end;

    procedure CheckPurchOrderStatusOnDelete(pPurchHeader: Record "Purchase Header"): Boolean
    var
        lrPurchLine: Record "Purchase Line";
        lrPurchSetup: Record "Purchases & Payables Setup";
    begin
        // HIS073.DAKO++
        if pPurchHeader.Status <> pPurchHeader.Status::Released then
            exit(true);
        lrPurchSetup.Get;
        if not lrPurchSetup."HISInterdictDelofReleasedPO" then
            exit(true);
        lrPurchLine.SetRange("Document No.", pPurchHeader."No.");
        lrPurchLine.SetFilter(Type, '<>%1', lrPurchLine.Type::" ");
        lrPurchLine.SetFilter("Qty. Received (Base)", '<>%1', 0);
        exit(lrPurchLine.IsEmpty);
        // HIS073.DAKO--
    end;

    procedure CheckSalesLinePrinting(pSalesHeader: Record "Sales Header")
    var
        rSalesLine: Record "Sales Line";
        TotalAmt: Decimal;
    begin
        // HIS110.DAKO++
        if pSalesHeader."Document Type" <> pSalesHeader."Document Type"::Invoice then
            exit;
        rSalesLine.SetRange("Document Type", pSalesHeader."Document Type");
        rSalesLine.SetRange("Document No.", pSalesHeader."No.");
        rSalesLine.SetRange(KVSKBAPrintLine, false);
        if not rSalesLine.FindSet then
            exit;
        repeat
            TotalAmt += rSalesLine."Amount Including VAT";
        until rSalesLine.Next = 0;
        if TotalAmt <> 0 then
            Error(ErrPrintLine);
        TotalAmt := 0;
        rSalesLine.Reset;
        rSalesLine.SetRange("Document Type", pSalesHeader."Document Type");
        rSalesLine.SetRange("Document No.", pSalesHeader."No.");
        rSalesLine.SetRange(KVSKBAPrintLine, true);
        if rSalesLine.FindSet then
            repeat
                TotalAmt += rSalesLine."Amount Including VAT";
            until rSalesLine.Next = 0;
        pSalesHeader.CalcFields("Amount Including VAT");
        if TotalAmt <> pSalesHeader."Amount Including VAT" then
            Error(ErrPrintLine2, TotalAmt);
        // HIS110.DAKO--
    end;

    procedure CheckCustomerReference(var pSalesHeader: Record "Sales Header")
    var
        rSalesLine: Record "Sales Line";
        CustRef: Code[30];
        ErrCustRef: Label 'Field Customer Reference must be equal for each Sales Line of the Document (%1 <> %2).';
        rCustRef: Record "HISCustomer Reference";
        ErrNoCustRefFound: Label 'Active Customer Reference %1 was not found.';
        JobNo: Code[20];
    begin
        // HIS126.DAKO++
        rSalesLine.SetRange("Document Type", pSalesHeader."Document Type");
        rSalesLine.SetRange("Document No.", pSalesHeader."No.");
        rSalesLine.SetFilter("HISCustomer Reference", '<>%1', '');
        if not rSalesLine.FindSet then
            exit
        else begin
            CustRef := rSalesLine."HISCustomer Reference";
            JobNo := rSalesLine."Job No.";  // HIS201.DAKO++
            repeat
                if rSalesLine."HISCustomer Reference" <> CustRef then
                    Error(ErrCustRef, CustRef, rSalesLine."HISCustomer Reference");
            until rSalesLine.Next = 0;
        end;

        rCustRef.SetRange("Customer Reference No.", CustRef);
        rCustRef.SetRange("Job No.", JobNo);  // HIS201.DAKO++
        rCustRef.SetRange(Treated, false);
        if not rCustRef.FindFirst then
            Error(ErrNoCustRefFound, CustRef, JobNo); // HIS201.DAKO-e

        if pSalesHeader."Bill-to Customer No." <> rCustRef."Customer No." then begin
            pSalesHeader.Validate("Sell-to Customer No.", rCustRef."Customer No.");
        end;
        pSalesHeader."Your Reference" := CustRef;
        pSalesHeader.Modify(true);
        // HIS126.DAKO--
    end;

    procedure CreateAudit(pAuditType: Option " ",Vendor,Customer,Job,Contact; pAuditReference: Code[20]; pDocumentType: Option " ","Purchase Rcpt.","Purchase Invoice","Sales Shipment","Sales Invoice","Posted Purch. Invoice","Posted Sales Invoice"; pDocumentNo: Code[20]; pAuditTypeCode: Code[20])
    var
        AuditHeader: Record "HISAudit Header";
        AuditType: Record "HISAudit Type";
        txtNoStdAuditType: Label 'No Standard Audit Type found for Type %1.';
        AuditCard: Page "HISAudit Card";
        txtAuditDescription: Label 'Audit %1 for %2 %3 %4';
        AuditTypes: Page "HISAudit Types";
        rJob: Record Job;
    begin
        // HIS140.DAKO++
        if pAuditTypeCode <> '' then begin
            AuditType.Get(pAuditTypeCode);
        end else begin
            AuditType.SetRange(Type, pAuditType);
            AuditType.SetRange(Standard, true);
            if not AuditType.FindFirst then begin
                AuditType.SetRange(Standard);
                if not AuditType.FindFirst then
                    Error(txtNoStdAuditType, Format(pAuditType))
                else
                    if AuditType.Count > 1 then begin
                        AuditTypes.LookupMode(true);
                        AuditTypes.SetTableView(AuditType);
                        if AuditTypes.RunModal = ACTION::LookupOK then
                            AuditTypes.GetRecord(AuditType);
                    end;
            end;
        end;


        AuditHeader.SetRange("Audit Type Code", AuditType.Code);
        AuditHeader.SetRange("Audit Reference", pAuditReference);
        //IF (pAuditType <> pAuditType::Job) AND (pAuditType <> pAuditType::Contact) THEN BEGIN
        if AuditType.Optional then begin
            AuditHeader.SetRange(Optional, true);
            AuditHeader.SetRange(Status, AuditHeader.Status::Open);
        end else begin
            if pDocumentType <> 0 then begin
                AuditHeader.SetRange("User ID", UserId);
                AuditHeader.SetRange("Document Type", pDocumentType);
                AuditHeader.SetRange("Document No.", pDocumentNo);
            end else begin
                rJob.Get(pDocumentNo);
                if AuditType."Job Audit" then begin
                    AuditHeader.SetRange("Job No.", rJob."No.");
                    AuditHeader.SetRange("Job Status", rJob.Status);
                end else
                    AuditHeader.SetRange("Job No.", rJob."No.");
            end;
        end;

        if not AuditHeader.FindFirst then begin
            AuditHeader.Init;
            AuditHeader.Insert(true);
            AuditHeader.Validate("Audit Type Code", AuditType.Code);
            AuditHeader.Validate("Audit Reference", pAuditReference);
            //IF (pAuditType <> pAuditType::Job) AND (pAuditType <> pAuditType::Contact) THEN BEGIN
            if (pDocumentType <> 0) and (pDocumentNo <> '') then begin
                AuditHeader.Validate("Document Type", pDocumentType);
                AuditHeader.Validate("Document No.", pDocumentNo);
            end;
            if (pDocumentType = 0) and (pDocumentNo <> '') then begin
                if rJob.Get(pDocumentNo) then
                    AuditHeader.Validate("Job No.", rJob."No.");
            end;
            AuditHeader.Description := CopyStr(StrSubstNo(txtAuditDescription,
                                                  AuditHeader."No.",
                                                  Format(AuditHeader."Audit Type"),
                                                  AuditHeader."Audit Reference",
                                                  AuditHeader."Reference Name"), 1, 250);
            AuditHeader.Modify(true);

        end;
        if GuiAllowed then begin
            Commit;
            AuditHeader.FilterGroup(2);
            AuditHeader.SetRange("No.", AuditHeader."No.");
            AuditHeader.FilterGroup(0);
            AuditCard.SetRecord(AuditHeader);
            AuditCard.SetTableView(AuditHeader);
            AuditCard.RunModal;
        end;
        // HIS140.DAKO--
    end;

    procedure CheckMandatoryAuditPurchase(pPurchHeader: Record "Purchase Header")
    var
        AuditHeader: Record "HISAudit Header";
        AuditType: Record "HISAudit Type";
        NewAuditMgt: Codeunit "HISNew Audit Management";
    begin
        if pPurchHeader."Document Type" = pPurchHeader."Document Type"::Order then begin
            AuditType.SetRange("Document Type", AuditType."Document Type"::Order);
            AuditType.SetRange(Mandatory, true);
            if AuditType.FindFirst then begin
                if AuditType."Purchase Order Type" <> '' then
                    if pPurchHeader.KVSKBAPurchaseOrderType <> AuditType."Purchase Order Type" then
                        exit;
                NewAuditMgt.CreateAudit(1, pPurchHeader."Buy-from Vendor No.", 8, pPurchHeader."No.", AuditType.Code, pPurchHeader."Document Date", pPurchHeader."HISaWF - Project No.");
            end;
        end;

        if pPurchHeader."Document Type" = pPurchHeader."Document Type"::Invoice then begin
            AuditType.SetRange("Document Type", AuditType."Document Type"::"Purchase Invoice");
            AuditType.SetRange(Mandatory, true);
            if AuditType.FindFirst then begin
                if AuditType."Purchase Order Type" <> '' then
                    if pPurchHeader.KVSKBAPurchaseOrderType <> AuditType."Purchase Order Type" then
                        exit;
                NewAuditMgt.CreateAudit(1, pPurchHeader."Buy-from Vendor No.", 2, pPurchHeader."No.", AuditType.Code, pPurchHeader."Document Date", pPurchHeader."HISaWF - Project No.");
            end;
        end;

        /*
        IF pPurchHeader."HISAudit mandatory" = FALSE THEN
          EXIT;
        IF  pPurchHeader."Document Type" = pPurchHeader."Document Type"::Invoice THEN BEGIN
          AuditHeader.SETRANGE("Document Type",AuditHeader."Document Type"::"Purchase Invoice");
          AuditHeader.SETRANGE("Document No.",pPurchHeader."No.");
          IF AuditHeader.FINDFIRST THEN BEGIN
            IF AuditHeader.Status = AuditHeader.Status::Released THEN
              CreateAudit(1,pPurchHeader."Buy-from Vendor No.",2,pPurchHeader."No.",'')
            ELSE
              AuditHeader.SetResponsible(pPurchHeader."HISaWF - Project No.");
          END ELSE
            //CreateAudit(1,pPurchHeader."Buy-from Vendor No.",2,pPurchHeader."No.");
            ERROR(ErrAuditMandatory);
        END;
        */

    end;

    procedure CheckMinOrderValue(pPurchHeader: Record "Purchase Header")
    var
        rVendor: Record Vendor;
        ConfTextMinOrdVal: Label 'The order Value %1 is less than Min. Order Value %2. Do you want to continue?';
        rPurchSetup: Record "Purchases & Payables Setup";
    begin
        // HIS220.DAKO++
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
        // HIS220.DAKO
    end;

    procedure UpdateDocsFromJob(JobPar: Record Job; FromDeletePar: Boolean; DefDimPar: Record "Default Dimension"; UserQuestionPar: Boolean)
    var
        SalesHeader: Record "Sales Header";
        PurchaseHeader: Record "Purchase Header";
        ChangeSalesDimLoc: Boolean;
        ChangePurchDimLoc: Boolean;
        OldDimensionSetIDLoc: Integer;
        DimMgt: Codeunit DimensionManagement;
        ExtDimMgt: Codeunit HISExtDimensionMgt;
    begin
        ChangeSalesDimLoc := true;
        ChangePurchDimLoc := true;

        SalesHeader.SetRange("KVSPSAJob No.", JobPar."No.");
        SalesHeader.SetRange(Status, SalesHeader.Status::Open);

        if UserQuestionPar then begin
            if not SalesHeader.IsEmpty then begin
                ChangeSalesDimLoc := Confirm(ConfChangeDimSales, false, DefDimPar."Dimension Code");
            end else begin
                ChangeSalesDimLoc := true;
            end;
        end else begin
            ChangeSalesDimLoc := true;
        end;

        if ChangeSalesDimLoc then begin
            SalesHeader.Reset;
            SalesHeader.SetRange(SalesHeader."KVSPSAJob No.", JobPar."No.");
            SalesHeader.SetRange(SalesHeader.Status, SalesHeader.Status::Open);
            if SalesHeader.FINDSET(TRUE) then begin
                repeat
                    SalesHeader.SetHideValidationDialog(true);
                    OldDimensionSetIDLoc := SalesHeader."Dimension Set ID";
                    SalesHeader."Dimension Set ID" :=
                      ExtDimMgt.UpdateDimensionInExistingSet(SalesHeader."Dimension Set ID", DefDimPar."Dimension Code", DefDimPar."Dimension Value Code", FromDeletePar, 2);
                    if OldDimensionSetIDLoc <> SalesHeader."Dimension Set ID" then begin
                        // Only if the change has an effect, the change should be modified and transferred to Budget Line?
                        DimMgt.UpdateGlobalDimFromDimSetID(SalesHeader."Dimension Set ID", SalesHeader."Shortcut Dimension 1 Code", SalesHeader."Shortcut Dimension 2 Code");

                        SalesHeader.Modify;
                        //(TRUE);
                        if SalesHeader.SalesLinesExist then
                            SalesHeader.UpdateAllLineDim(SalesHeader."Dimension Set ID", OldDimensionSetIDLoc);
                        //VALIDATE("Shortcut Dimension 1 Code");
                        //UpdateSingleDimInBudgetLineFromPSPLine(PSPLineLoc,FromDeletePar,DefDimPar."Dimension Code",DefDimPar."Dimension Value Code");
                    end;
                until SalesHeader.Next = 0;
            end;
        end;

        PurchaseHeader.SetRange("KVSPSAJob No.", JobPar."No.");
        PurchaseHeader.SetRange(Status, SalesHeader.Status::Open);

        if UserQuestionPar then begin
            if not PurchaseHeader.IsEmpty then begin
                ChangePurchDimLoc := Confirm(ConfChangeDimPurch, false, DefDimPar."Dimension Code");
            end else begin
                ChangePurchDimLoc := true;
            end;
        end else begin
            ChangePurchDimLoc := true;
        end;

        if ChangePurchDimLoc then begin
            PurchaseHeader.Reset;
            PurchaseHeader.SetRange(PurchaseHeader."KVSPSAJob No.", JobPar."No.");
            PurchaseHeader.SetRange(PurchaseHeader.Status, PurchaseHeader.Status::Open);
            if PurchaseHeader.FINDSET(TRUE) then begin
                repeat
                    PurchaseHeader.SetHideValidationDialog(true);
                    OldDimensionSetIDLoc := PurchaseHeader."Dimension Set ID";
                    PurchaseHeader."Dimension Set ID" :=
                      ExtDimMgt.UpdateDimensionInExistingSet(PurchaseHeader."Dimension Set ID", DefDimPar."Dimension Code", DefDimPar."Dimension Value Code", FromDeletePar, 2);
                    if OldDimensionSetIDLoc <> PurchaseHeader."Dimension Set ID" then begin
                        // Only if the change has an effect, the change should be modified and transferred to Budget Line?
                        DimMgt.UpdateGlobalDimFromDimSetID(PurchaseHeader."Dimension Set ID", PurchaseHeader."Shortcut Dimension 1 Code", PurchaseHeader."Shortcut Dimension 2 Code");
                        PurchaseHeader.Modify;//(TRUE);
                        if PurchaseHeader.PurchLinesExist then
                            PurchaseHeader.UpdateAllLineDim(PurchaseHeader."Dimension Set ID", OldDimensionSetIDLoc);
                        //VALIDATE("Shortcut Dimension 1 Code");
                        //UpdateSingleDimInBudgetLineFromPSPLine(PSPLineLoc,FromDeletePar,DefDimPar."Dimension Code",DefDimPar."Dimension Value Code");
                    end;
                until PurchaseHeader.Next = 0;
            end;
        end;
    end;

    procedure CheckBudgetLineForJobShipment(pJobDocHdr: Record "KVSPSAJob Document Header")
    var
        rJobDocLine: Record "KVSPSAJob Document Line";
        rPSPLine: Record "KVSPSAJobPSPLine";
        rJob: Record Job;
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
        if rJobDocLine.FindSet then begin
            if Confirm(ConfUpdateBudget) then begin
                repeat
                    rPSPLine.SetCurrentKey(
                      "Job No.", "Job Budget Name", "Version No.", Type, "No.", "Phase Code", "Task Code", "Step Code");
                    rPSPLine.Reset;
                    rPSPLine.SetRange("Job No.", rJobDocLine."Job No.");
                    rPSPLine.SetRange("Job Budget Name", rJob."KVSPSAActive Job Budget Name");
                    rPSPLine.SetRange(Type, rPSPLine.Type::"Work Package");
                    rPSPLine.SetRange("No.", rJobDocLine."Work Package Code");
                    rPSPLine.SetRange("Phase Code", rJobDocLine."Phase Code");
                    rPSPLine.SetRange("Task Code", rJobDocLine."Task Code");
                    rPSPLine.SetRange("Step Code", rJobDocLine."Step Code");
                    if rPSPLine.FindLast then begin
                        rJobDocLine."Budget Line No." := CreateBudhetLineForJobShipment(pJobDocHdr, rJobDocLine, rPSPLine);
                        rJobDocLine.Modify;
                    end;
                until rJobDocLine.Next = 0;
            end;
        end;
    end;

    local procedure CreateBudhetLineForJobShipment(pJobDocHdr: Record "KVSPSAJob Document Header"; pJobDocLine: Record "KVSPSAJob Document Line"; pPSPLine: Record "KVSPSAJobPSPLine"): Integer
    var
        rJobBudgetLine: Record "KVSPSA Job Budget Line";
        rNewJobBudgetLine: Record "KVSPSA Job Budget Line";
        JobBudgetEntryLoc: Record "KVSPSA Job Budget Entry";
        NextNoLoc: Integer;
    begin
        rJobBudgetLine.SetRange("Job No.", pJobDocLine."Job No.");
        rJobBudgetLine.SetRange("Job Budget Name", pPSPLine."Job Budget Name");
        rJobBudgetLine.SetRange("Work Package Code", pJobDocLine."Work Package Code");
        rJobBudgetLine.SetRange("Phase Code", pPSPLine."Phase Code");
        rJobBudgetLine.SetRange("Task Code", pPSPLine."Task Code");
        rJobBudgetLine.SetRange("Step Code", pPSPLine."Step Code");
        rJobBudgetLine.SetRange("Version No.", pPSPLine."Version No.");
        if rJobBudgetLine.FindLast then begin
            rNewJobBudgetLine.Init;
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
                rNewJobBudgetLine."Starting Date" := WorkDate;
            if rNewJobBudgetLine."Ending Date" = 0D then
                rNewJobBudgetLine."Ending Date" := WorkDate;
            rNewJobBudgetLine.Insert(true);
            rNewJobBudgetLine.Validate("No.", pJobDocLine."No.");
            rNewJobBudgetLine.Validate("Unit of Measure Code", pJobDocLine."Unit of Measure Code");
            rNewJobBudgetLine.Validate(Quantity, pJobDocLine.Quantity);
            rNewJobBudgetLine.Validate("Ending Date");
            if rNewJobBudgetLine."Duration in Days" = 0 then
                rNewJobBudgetLine."Duration in Days" := 1;
            rNewJobBudgetLine.Modify(true);
            rNewJobBudgetLine.UpdateItemPurchQTYPrice;
            rNewJobBudgetLine.UpdateItemSalesQTYPrice;
            rNewJobBudgetLine.AutoAllocation;
            rNewJobBudgetLine.Modify(true);

            Clear(JobBudgetEntryLoc);

            if JobBudgetEntryLoc.Find('+') then
                NextNoLoc := JobBudgetEntryLoc."Entry No." + 1
            else
                NextNoLoc := 1;

            JobBudgetEntryLoc.Init;
            JobBudgetEntryLoc."Entry No." := NextNoLoc;
            JobBudgetEntryLoc."Job No." := rNewJobBudgetLine."Job No.";
            JobBudgetEntryLoc."Job Budget Name" := rNewJobBudgetLine."Job Budget Name";
            JobBudgetEntryLoc."Version No." := rNewJobBudgetLine."Version No.";
            JobBudgetEntryLoc."PSP Line No." := rNewJobBudgetLine."PSP Line No.";
            JobBudgetEntryLoc."Line No." := rNewJobBudgetLine."Line No.";
            JobBudgetEntryLoc."PSP Status" := rNewJobBudgetLine.PSPLineStatus;
            JobBudgetEntryLoc.Date := WorkDate;
            JobBudgetEntryLoc."Unit of Measure Code" := pJobDocLine."Unit of Measure Code";
            JobBudgetEntryLoc.Validate(Quantity, pJobDocLine.Quantity);
            JobBudgetEntryLoc.Insert(true);
            // stop psa06.mr

            rNewJobBudgetLine.Validate("Progress %");
            rNewJobBudgetLine.Modify;


            exit(rNewJobBudgetLine."Line No.");
        end;
        exit(0);
    end;

    procedure CreateJobShipmentFromSalesOrder(pSalesOrderHeader: Record "Sales Header"): Boolean
    var
        lJobDocHeader: Record "KVSPSAJob Document Header";
        lJobDocLine: Record "KVSPSAJob Document Line";
        lSalesLine: Record "Sales Line";
        lText001: Label 'No Sales Lines Type Item with Quantity found. It was not possible to create a Job Shipment.';
        pJobShipment: Page "KVSPSAJob Shipment";
        JobsSetup: Record "Jobs Setup";
    begin
        pSalesOrderHeader.TestField(Status, pSalesOrderHeader.Status::Released);
        pSalesOrderHeader.TestField("KVSPSAJob No.");
        JobsSetup.Get;
        lSalesLine.SetRange("Document Type", pSalesOrderHeader."Document Type");
        lSalesLine.SetRange("Document No.", pSalesOrderHeader."No.");
        lSalesLine.SetRange(Type, lSalesLine.Type::Item);
        lSalesLine.SetFilter(Quantity, '<>%1', 0);
        if not lSalesLine.FindSet then begin
            Message(lText001);
            exit(false);
        end;
        lJobDocHeader.SetRange("Document Type", lJobDocHeader."Document Type"::"Job Shipment");
        lJobDocHeader.SetRange("HISOrder No.", pSalesOrderHeader."No.");
        if lJobDocHeader.FindFirst then begin
            pJobShipment.SetRecord(lJobDocHeader);
            pJobShipment.RunModal;
            exit(false);
        end;


        lJobDocHeader.Init;
        lJobDocHeader."Document Type" := lJobDocHeader."Document Type"::"Job Shipment";
        if JobsSetup."HISNoSerJob Shipment from SO" <> '' then
            lJobDocHeader."No. Series" := JobsSetup."HISNoSerJob Shipment from SO";
        lJobDocHeader.Insert(true);
        lJobDocHeader.Validate("Sell-to Customer No.", pSalesOrderHeader."Sell-to Customer No.");

        lJobDocHeader."Your Reference" := CopyStr(pSalesOrderHeader."Your Reference", 1, 30);
        lJobDocHeader.Validate("Order Date", pSalesOrderHeader."Order Date");
        lJobDocHeader.Validate("Posting Date", pSalesOrderHeader."Posting Date");
        lJobDocHeader.Validate("Shipment Date", pSalesOrderHeader."Shipment Date");
        lJobDocHeader.Validate("Shipment Method Code", pSalesOrderHeader."Shipment Method Code");
        lJobDocHeader.Validate("Location Code", pSalesOrderHeader."Location Code");
        lJobDocHeader."Salesperson Code" := pSalesOrderHeader."Salesperson Code";
        lJobDocHeader."Order Class" := pSalesOrderHeader."Order Class";
        lJobDocHeader.Validate("Job No.", pSalesOrderHeader."KVSPSAJob No.");
        lJobDocHeader.Validate("Ship-to Code", pSalesOrderHeader."Ship-to Code");
        lJobDocHeader.Validate("Reason Code", pSalesOrderHeader."Reason Code");
        lJobDocHeader."Document Date" := Today;
        lJobDocHeader.Validate(KVSPSAArea, pSalesOrderHeader.Area);
        lJobDocHeader.Validate("Transaction Specification", pSalesOrderHeader."Transaction Specification");
        lJobDocHeader.Validate("Shipping Agent Code", pSalesOrderHeader."Shipping Agent Code");
        lJobDocHeader.Validate("Package Tracking No.", pSalesOrderHeader."Package Tracking No.");
        lJobDocHeader.Validate("HISOrder No.", pSalesOrderHeader."No.");
        lJobDocHeader."Ship-to Name" := pSalesOrderHeader."Ship-to Name";
        lJobDocHeader."Ship-to Name 2" := pSalesOrderHeader."Ship-to Name 2";
        lJobDocHeader."Ship-to Address" := pSalesOrderHeader."Ship-to Address";
        lJobDocHeader."Ship-to Address 2" := pSalesOrderHeader."Ship-to Address 2";
        lJobDocHeader."Ship-to City" := pSalesOrderHeader."Ship-to City";
        lJobDocHeader."Ship-to Contact" := pSalesOrderHeader."Ship-to Contact";
        lJobDocHeader."Ship-to Post Code" := pSalesOrderHeader."Ship-to Post Code";
        lJobDocHeader."Ship-to County" := pSalesOrderHeader."Ship-to County";
        lJobDocHeader."Ship-to Country/Region Code" := pSalesOrderHeader."Ship-to Country/Region Code";
        //lJobDocHeader."Ship-to Name 3" := pSalesOrderHeader."Ship-to Name 3";
        lJobDocHeader."hisShip-to Contact No." := pSalesOrderHeader.KVSKBAShiptoContactNo;

        lJobDocHeader.Modify(true);

        repeat
            lJobDocLine.Init;
            lJobDocLine."Document Type" := lJobDocHeader."Document Type";
            lJobDocLine."Document No." := lJobDocHeader."No.";
            lJobDocLine."Line No." := lSalesLine."Line No.";
            lJobDocLine.Validate("Job No.", lSalesLine."Job No.");
            lJobDocLine.Validate(Type, lJobDocLine.Type::Item);
            lJobDocLine.Validate("No.", lSalesLine."No.");
            lJobDocLine.Insert(true);
            lJobDocLine.Validate("Variant Code", lSalesLine."Variant Code");
            lJobDocLine.Validate(Quantity, lSalesLine.Quantity);
            lJobDocLine.Validate("Unit Cost (LCY)", lSalesLine."Unit Cost (LCY)");
            lJobDocLine.Validate("Unit of Measure Code", lSalesLine."Unit of Measure Code");
            lJobDocLine.Validate("Location Code", lSalesLine."Location Code");
            lJobDocLine.Validate("Work Package Code", lSalesLine."kvspsaWork Package Code");
            lJobDocLine.Validate("Work Type Code", lSalesLine."Work Type Code");
            lJobDocLine.Validate("Phase Code", lSalesLine."kvspsaPhase Code");
            lJobDocLine.Validate("Task Code", lSalesLine."kvspsaTask Code");
            lJobDocLine.Validate("Step Code", lSalesLine."kvspsaStep Code");
            lJobDocLine.Validate("Transaction Type", lSalesLine."Transaction Type");
            lJobDocLine.Validate("Transport Method", lSalesLine."Transport Method");
            lJobDocLine.Validate(kvspsaArea, lSalesLine.Area);
            lJobDocLine.Validate("Shipment Date", lSalesLine."Shipment Date");
            lJobDocLine.Validate("Budget Line No.", lSalesLine."kvspsaBudget Line No.");
            lJobDocLine.Modify(true);
        until lSalesLine.Next = 0;

        Commit;

        pJobShipment.SetRecord(lJobDocHeader);
        pJobShipment.RunModal;
    end;

    procedure SetResponsibilityCenter()
    var
        UserSetup: Record "User Setup";
        rRespCenter: Record "Responsibility Center";
        fRespCenterList: Page "Responsibility Center List";
        txtRespCenterInfoMessage: Label 'You joined Responsibility Center %1 %2';
    begin
        if not GuiAllowed then
            exit;
        if UserSetup.Get(UserId) then begin
            if (UserSetup."HISResponsibilityCenterFilter" = UserSetup."HISResponsibilityCenterFilter") or
               (UserSetup."HISResponsibilityCenterFilter" = '')
            then
                exit;
            rRespCenter.FilterGroup := 2;
            rRespCenter.SetFilter(Code, UserSetup."HISResponsibilityCenterFilter");
            rRespCenter.FilterGroup := 0;
            fRespCenterList.LookupMode(true);
            fRespCenterList.SetTableView(rRespCenter);
            if fRespCenterList.RunModal = ACTION::LookupOK then begin
                fRespCenterList.GetRecord(rRespCenter);
                UserSetup."HISResponsibilityCenterFilter" := rRespCenter.Code;
                UserSetup."Sales Resp. Ctr. Filter" := rRespCenter.Code;
                UserSetup."Purchase Resp. Ctr. Filter" := rRespCenter.Code;
                UserSetup.Modify;
                Message(txtRespCenterInfoMessage, rRespCenter.Code, rRespCenter.Name);
            end;
        end;
    end;

    procedure CheckSalesAmtwithPSP(var SalesHeader: Record "Sales Header")
    var
        PSPHeader: Record "KVSPSAJobPSPHeader";
        PSPLine: Record "KVSPSAJobPSPLine";
        Job: Record Job;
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
        if not PSPHeader.FindLast then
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

    [EventSubscriber(ObjectType::Table, 23, 'OnBeforeVATRegistrationValidation', '', false, false)]
    local procedure EvaluateVATRegNoCheck(var Vendor: Record Vendor; var IsHandled: Boolean)
    var
        PurchSetup: Record "Purchases & Payables Setup";
    begin
        // HIS.DAKO++
        PurchSetup.Get;
        IsHandled := PurchSetup."HISSkipVATRegNoValidation";
        // HIS.DAKO--
    end;
}

