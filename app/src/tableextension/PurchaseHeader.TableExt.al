// ---------------------------------------------------------------
// HÖRMANN INFORMATIONSSYSTEME GmbH
// ---------------------------------------------------------------
// Date        Dev     Ticket      Description
// ---------------------------------------------------------------
// 2026-04-09  200181063  AnMa    neues Feld "On Hold (UserID)"

tableextension 50013 HISPurchaseHeader extends "Purchase Header"
{
    fields
    {
        modify("Buy-from Contact No.")
        {
            trigger OnAfterValidate()
            var
                Contact: Record Contact;

            begin
                if Contact.Get("Buy-from Contact No.") then
                    if Contact.Type = Enum::"Contact Type"::Company then
                        Rec."HISCompany Contact No." := Contact."No."
                    else
                        Rec."HISCompany Contact No." := Contact."Company No.";
            end;
        }
        modify("Gen. Bus. Posting Group")
        {
            trigger OnAfterValidate()
            begin
                if Rec.IsTemporary or not (Rec."Document Type" in [Rec."Document Type"::Order, Rec."Document Type"::Invoice]) then
                    exit;

                if Rec."Gen. Bus. Posting Group" <> xRec."Gen. Bus. Posting Group" then
                    CopyGenBusPostGroup();
            end;
        }
        modify("KVSPSAJob No.")
        {
            trigger OnAfterValidate()
            var
                JobLoc: Record Job;
                Vend: Record Vendor;
                HISJobStatusBudgetModifCheck: Codeunit HISJobStatusBudgetModifCheck;
                UserMgt: Codeunit HISUserManagement;
            begin
                Vend.Get("Buy-from Vendor No.");
                if JobLoc.Get(Rec."KVSPSAJob No.") then;
                if "Responsibility Center" <> UserMgt.GetJobRespCenter(Enum::DocumentTypesResponsible::Purchase, JobLoc."KVSPSAResponsibility Center", Vend."Responsibility Center") then
                    Rec.Validate("Responsibility Center", UserMgt.GetJobRespCenter(Enum::DocumentTypesResponsible::Purchase, JobLoc."KVSPSAResponsibility Center", Vend."Responsibility Center"));
                if Rec."Document Type" = Rec."Document Type"::Order then
                    HISJobStatusBudgetModifCheck.CheckFinalInvoiceInJob(Rec."KVSPSAJob No.", xRec."KVSPSAJob No.");
            end;
        }
        // Start HIS Ticket#200181063
        modify("On Hold")
        {
            trigger OnAfterValidate()
            begin
                if ("On Hold" <> '') then
                    HISOnHoldUserID := UserID()
                else
                    HISOnHoldUserID := '';
            end;
        }
        // Stop HIS Ticket#200181063

        modify("Pay-to Vendor No.")
        {
            trigger OnAfterValidate()
            var
                PurchasesPayablesSetupLoc: Record "Purchases & Payables Setup";
                HISManagement: Codeunit HISManagement;
            begin
                if Rec."Purchaser Code" = '' then
                    exit;

                if not (Rec."Document Type" in [Rec."Document Type"::Order, Rec."Document Type"::Quote]) then
                    exit;
                PurchasesPayablesSetupLoc.Get();
                if not PurchasesPayablesSetupLoc.HISSetPurchaserinPurchDoc then
                    exit;

                Rec."Purchaser Code" := HISManagement.GetPurchaserFromUserID();
#pragma warning disable AA0139
                Rec."Assigned User ID" := UserId;
#pragma warning restore AA0139
            end;
        }
        modify("Posting Date")
        {
            trigger OnAfterValidate()
            var
                GeneralLedgerSetup: Record "General Ledger Setup";
                JobPostingApprovalMgt: Codeunit HISJobPostingApprovalMgt;
            begin
                GeneralLedgerSetup.Get();
                if (GeneralLedgerSetup."Don't Update Doc. Date Auto." and
                    not ("Document Type" in ["Document Type"::Invoice, "Document Type"::"Credit Memo"]) and
                    ("Incoming Document Entry No." = 0) and
                    ((CurrFieldNo = FieldNo("Posting Date")) or
                      ("Document Date" = 0D))) or
                    (not GeneralLedgerSetup."Don't Update Doc. Date Auto." and
                     ("Incoming Document Entry No." = 0))
                then
                    Validate("Document Date", "Posting Date");

                if not Rec.IsTemporary and
                   (Rec."Posting Date" <> 0D) and
                   (Rec."KVSPSAJob No." <> '')
                then
                    JobPostingApprovalMgt.IsJobDeactivated(Rec."KVSPSAJob No.");

                CheckJobPostingAllowed();
            end;
        }
        modify("Requested Receipt Date")
        {
            trigger OnAfterValidate()
            begin
                Rec.Validate("HISReceipt not later than", Rec."Requested Receipt Date");
            end;
        }
        modify("VAT Bus. Posting Group")
        {
            trigger OnAfterValidate()
            begin
                if Rec.IsTemporary or not (Rec."Document Type" in [Rec."Document Type"::Order, Rec."Document Type"::Invoice]) then
                    exit;

                if Rec."VAT Bus. Posting Group" <> xRec."VAT Bus. Posting Group" then
                    CopyVATBusPostGroup();
            end;
        }
        field(50000; HISFinishEntry; Boolean)
        {
            Caption = 'Finish Entry';
            DataClassification = CustomerContent;

            trigger OnValidate()
            var
                KVSKBAMandatoryFieldsLib: Codeunit KVSKBAMandatoryFieldsLib;
                ReleasePurchaseDocumentLoc: Codeunit "Release Purchase Document";
            begin
                if HISFinishEntry then begin
                    HISFinishEntry := false;
                    if Status = Status::Released then begin
                        ReleasePurchaseDocumentLoc.Reopen(Rec);
                        EvaluateJobNoPurch();
                        ReleasePurchaseDocumentLoc.PerformManualCheckAndRelease(Rec);
                    end else begin
                        if not KVSKBAMandatoryFieldsLib.CheckMandatoryFieldsPurchDoc(Rec, true) then begin
                            HISFinishEntry := xRec.HISFinishEntry;
                            exit;
                        end;
                        EvaluateJobNoPurch();
                        PurchSetup.Get();
                        if PurchSetup."HISCheck Min. Order Value" = PurchSetup."HISCheck Min. Order Value"::Finish then
                            GlobalHISManagement.CheckMinOrderValue(Rec);
                    end;
                    GlobalHISManagement.CheckMandatoryAuditPurchase(Rec);
                    HISFinishEntry := true;
                    Rec.Modify();
                    Commit();
                end;
            end;
        }
        field(50005; "HISCalc. Order No."; Code[20])
        {
            CalcFormula = max("Purchase Line"."Order No." where("Document Type" = field("Document Type"),
                                                                 "Document No." = field("No."),
                                                                 "Order No." = filter(<> '')));
            Caption = 'Calc. Order No.';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50010; "HISaWF - Project No."; Code[20])
        {
            Caption = 'aWF - Project No.';
            DataClassification = CustomerContent;
            Description = 'HIS006';
            TableRelation = Job;
        }
        field(50011; "HISaWF - Responsibility Center"; Code[10])
        {
            Caption = 'aWF - Responsibility Center';
            DataClassification = CustomerContent;
            Description = 'HIS006';
            TableRelation = "Responsibility Center";
        }
        field(50012; "HISaWF Amount"; Decimal)
        {
            Caption = 'aWF Amount';
            DataClassification = CustomerContent;
            Description = 'HIS060';
            Editable = false;
        }
        field(50013; "HISaWF Status Code"; Integer)
        {
            Caption = 'aWF Status Code';
            DataClassification = CustomerContent;
            Description = 'HIS145';
            Editable = false;

            trigger OnValidate()
            var
                aWFStatus: Record "aWF - Status Level";
                WorkflowStatusLevel: Record "aWF - Status Level";
                aWFTextTranslationMgt: Codeunit "aWF - Text Translation Mgt.";
            begin
                if "HISaWF Status Code" = 0 then
                    "HISaWF Status Name" := ''
                else
                    if aWFStatus.Get("HISaWF Status Code") then
#pragma warning disable AA0139
                        "HISaWF Status Name" := aWFTextTranslationMgt.GetTextFieldTranslationDescription(Database::"aWF - Status Level", WorkflowStatusLevel.FieldNo(Name), 0, '', "HISaWF Status Code", false, false)
#pragma warning restore AA0139
                    else
                        "HISaWF Status Name" := '';
            end;
        }
        field(50014; "HISaWF Status Name"; Text[30])
        {
            Caption = 'aWF Status Name';
            DataClassification = CustomerContent;
            Description = 'HIS145';
            Editable = false;
        }
        field(50015; "HISaWF Work Package Code"; Code[20])
        {
            Caption = 'aWF Work Package Code';
            DataClassification = CustomerContent;
            Description = 'HIS145';
            Editable = false;

            trigger OnValidate()
            var
                PSPLine: Record KVSPSAJobPSPLine;
            begin
                if ("KVSPSAJob No." <> '') and ("HISaWF Work Package Code" <> '') then begin
                    PSPLine.SetRange("Job No.", "KVSPSAJob No.");
                    PSPLine.SetRange(Type, PSPLine.Type::"Work Package");
                    PSPLine.SetRange("No.", "HISaWF Work Package Code");
                    PSPLine.SetRange(Active, true);
                    if PSPLine.FindFirst() then
                        "HISaWF Part Project Leader" := PSPLine."Subproject Manager";
                end;
            end;
        }
        field(50016; "HISaWF Part Project Leader"; Code[20])
        {
            Caption = 'aWF Part Project Leader';
            DataClassification = CustomerContent;
            Description = 'HIS145';
            Editable = false;
        }
        field(50017; "HISaWF Archive"; Boolean)
        {
            Caption = 'aWF Archive';
            DataClassification = CustomerContent;
            Description = 'HIS196';

            trigger OnValidate()
            var
                ArchiveManagement: Codeunit ArchiveManagement;
                ArchiveDocumentManualSubcr: Codeunit HISArchiveDocumentManualSubcr;
            begin
                if "HISaWF Archive" then begin
                    BindSubscription(ArchiveDocumentManualSubcr);
                    ArchiveManagement.AutoArchivePurchDocument(Rec);
                    UnbindSubscription(ArchiveDocumentManualSubcr);
                    "HISaWF Archive" := false;
                end;
            end;
        }
        field(50018; HISaWFRejectStatus; enum HISaWFRejectStatus)
        {
            Caption = 'aWF Reject Status';
            DataClassification = CustomerContent;
        }
        field(50060; "HISShip-to Customer No."; Code[20])
        {
            Caption = 'Ship-to Customer No.';
            DataClassification = CustomerContent;
            Description = 'HIS135';
            TableRelation = Customer;

            trigger OnValidate()
            begin
                SetShipToAddressOnValidate(Rec.FieldNo("HISShip-to Customer No."))
            end;
        }
        field(50061; "HISShip-toCustomerAddress Code"; Code[10])
        {
            Caption = 'Ship-to Customer Address Code';
            DataClassification = CustomerContent;
            Description = 'HIS135';
            TableRelation = "Ship-to Address".Code where("Customer No." = field("HISShip-to Customer No."));

            trigger OnValidate()
            begin
                SetShipToAddressOnValidate(Rec.FieldNo("HISShip-toCustomerAddress Code"));
            end;
        }
        field(50062; "HISShip-to Vendor No."; Code[20])
        {
            Caption = 'Ship-to Vendor No.';
            DataClassification = CustomerContent;
            Description = 'HIS135';
            TableRelation = Vendor;

            trigger OnValidate()
            begin
                SetShipToAddressOnValidate(Rec.FieldNo("HISShip-to Vendor No."));
            end;
        }
        field(50063; "HISShip-to Vendor Address Code"; Code[10])
        {
            Caption = 'Ship-to Vendor Address Code';
            DataClassification = CustomerContent;
            Description = 'HIS135';
            TableRelation = "Order Address".Code where("Vendor No." = field("HISShip-to Vendor No."));

            trigger OnValidate()
            begin
                SetShipToAddressOnValidate(Rec.FieldNo("HISShip-to Vendor Address Code"));
            end;
        }
        field(50064; "HISCustomer Reference"; Code[30])
        {
            Caption = 'Customer Reference';
            DataClassification = CustomerContent;
            Description = 'HIS146';
            TableRelation = "HISCustomer Reference"."Customer Reference No.";

            trigger OnLookup()
            var
                rCustRef: Record "HISCustomer Reference";
                rJob: Record Job;
                fCustRef: Page "HISCustomer References";
            begin
                rJob.Get("KVSPSAJob No.");
                rCustRef.FilterGroup(2);
                rCustRef.SetRange("Job No.", "KVSPSAJob No.");
                rCustRef.FilterGroup(0);
                rCustRef.SetRange(Treated, false);
                fCustRef.LookupMode(true);
                fCustRef.SetTableView(rCustRef);
                if fCustRef.RunModal() = Action::LookupOK then begin
                    fCustRef.GetRecord(rCustRef);
                    "HISCustomer Reference" := rCustRef."Customer Reference No.";
                end;
            end;
        }
        field(50065; "HISReceipt not later than"; Date)
        {
            Caption = 'Receipt not later than';
            DataClassification = CustomerContent;
            Description = 'HIS399';

            trigger OnValidate()
            begin
                if "HISReceipt not later than" <> xRec."HISReceipt not later than" then
                    UpdatePurchLinesByFieldNo(FieldNo("HISReceipt not later than"), CurrFieldNo <> 0);
            end;
        }
        field(50077; "HISAudit mandatory"; Boolean)
        {
            Caption = 'Audit mandatory';
            DataClassification = CustomerContent;
            Description = 'HIS166';
        }
        field(50078; "HISCompany Contact No."; Code[20])
        {
            Caption = 'Company Contact No.';
            DataClassification = CustomerContent;
            Description = 'HIS468';
        }
        field(50079; "HISBid Deadline"; Date)
        {
            Caption = 'Bid Deadline';
            DataClassification = CustomerContent;
            Description = 'HIS';
        }
        field(50080; "HISVendor Quote No."; Text[30])
        {
            Caption = 'Vendor Quote No.';
            DataClassification = CustomerContent;
            Description = 'HIS';
        }
        field(50100; "HISOrigin E-Mail Date"; DateTime)
        {
            Caption = 'Origin E-Mail Date';
            DataClassification = CustomerContent;
            Description = 'HIS058';
        }
        field(50101; "HISOrigin E-Mail Subject"; Text[50])
        {
            Caption = 'Origin E-Mail Subject';
            DataClassification = CustomerContent;
            Description = 'HIS058';
        }
        field(50105; HISRemainingPmtDiscPossible; Decimal)
        {
            AutoFormatExpression = "Currency Code";
            AutoFormatType = 1;
            Caption = 'Remaining Pmt. Disc. Possible';
            DataClassification = CustomerContent;
            Description = 'HIS087';
        }
        // Start HIS Ticket#200181063 
        field(50200; HISOnHoldUserID; Code[50])
        {
            Caption = 'On Hold (UserID)';
            Editable = false;
            DataClassification = CustomerContent;
        }
        // Stop HIS Ticket#200181063
        field(50600; HISOutstAmtWithOHLvl1LCY; Decimal)
        {
            AutoFormatType = 1;
            CalcFormula = sum("Purchase Line".HISOutstAmtWithOHLvl1LCY where(
                "Document Type" = field("Document Type"),
                "Document No." = field("No.")));
            Caption = 'Outstanding Amount (LCY) excl. VAT With Overhead Level 1';
            Description = 'KVS: With GK';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50601; HISOutstAmtWithOHLvl2LCY; Decimal)
        {
            AutoFormatType = 1;
            CalcFormula = sum("Purchase Line".HISOutstAmtWithOHLvl2LCY where(
                "Document Type" = field("Document Type"),
                "Document No." = field("No.")));
            Caption = 'Outstanding Amount (LCY) excl. VAT With Overhead Level 2';
            Description = 'KVS with GK 1 + 2';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50602; HISOutstandingAmountLCY; Decimal)
        {
            AutoFormatType = 1;
            CalcFormula = sum("Purchase Line"."Outstanding Amt. Ex. VAT (LCY)" where(
                "Document Type" = field("Document Type"),
                "Document No." = field("No.")));
            Caption = 'Outstanding Amount (LCY) excl. VAT';
            Description = 'KVS without GK';
            Editable = false;
            FieldClass = FlowField;
        }
        field(95000; "HISUnpDocument to archive ECM"; Boolean)
        {
            Caption = 'Unp. Document to archive in ECM';
            DataClassification = CustomerContent;
            Description = 'KVS For ECM - Only for printed Quote/Orders';
        }
        field(95002; HISBarcode; Text[30])
        {
            Caption = 'Bar Code';
            DataClassification = CustomerContent;
            Description = 'Also in Posted inv/crMe';
        }
        field(95003; "HISArchived ECM"; Boolean)
        {
            Caption = 'Archived in ECM';
            DataClassification = CustomerContent;
            Description = 'Only in unposted Document';
            Editable = false;
        }

    }

    // TODO DC: HIS Wird zunächst nicht migriert da so nicht mehr umsetzbar. Prüfung in Testphase ob Anpassungen notwendig und wie dies umgesetzt werden kann HIS.DAKO++
    /*
    PROCEDURE RecreatePurchLines@4(ChangedFieldName@1000 : Text[100]);
    ...
        OnBeforeRecreatePurchLines(Rec);

        PurchLine.RESET;
        PurchLine.SETRANGE("Document Type","Document Type");
        PurchLine.SETRANGE("Document No.","No.");
        IF PurchLine.FINDSET THEN BEGIN
          REPEAT
            PurchLine.TESTFIELD("Quantity Received",0);
            PurchLine.TESTFIELD("Quantity Invoiced",0);
            PurchLine.TESTFIELD("Return Qty. Shipped",0);
            PurchLine.CALCFIELDS("Reserved Qty. (Base)");
            PurchLine.TESTFIELD("Reserved Qty. (Base)",0);
            // HIS.DAKO++
            IF PurchLine."Document Type" <> PurchLine."Document Type"::Invoice THEN
            // HIS.DAKO--
              PurchLine.TESTFIELD("Receipt No.",'');
            PurchLine.TESTFIELD("Return Shipment No.",'');
    ...
    */

    // TODO DC: HIS Wird zunächst nicht migriert da so nicht mehr umsetzbar. Prüfung in Testphase ob Anpassungen notwendig und wie dies umgesetzt werden kann HIS.DAKO++
    // Changes: ***MODIFICATION***: HIS210.DAKO++, KVS001.stw, HIS.DAKO
    /*
    PROCEDURE RecreatePurchLines@4(ChangedFieldName@1000 : Text[100]);
        ...
            OnRecreatePurchLinesOnBeforeTempPurchLineInsert(TempPurchLine,PurchLine);
            TempPurchLine.INSERT;

            //***MODIFICATION***
            // HIS210.DAKO++
            IF PurchLineRel.GET(PurchLine."Document Type",PurchLine."Document No.",PurchLine."Line No.") THEN BEGIN
              PurchLineRelTmp := PurchLineRel;
              PurchLineRelTmp.INSERT;
            END;
            // HIS210.DAKO--
          UNTIL PurchLine.NEXT = 0;

          TransferItemChargeAssgntPurchToTemp(ItemChargeAssgntPurch,TempItemChargeAssgntPurch);

          //***MODIFICATION***
          // START KVS001.stw
          // // Start TKFW11.she
          // IF NOT PurchLine.ISEMPTY THEN BEGIN
          // // Stop TKFW11.she
          //   PurchLine.DELETEALL(TRUE);
          // // Start TKFW11.she
          // END;
          // // Stop TKFW11.she
          IF NOT PurchLine.ISEMPTY THEN BEGIN
            PurchLine.FINDSET(FALSE,TRUE);
            REPEAT
              IF PurchLine."Document Type" = PurchLine."Document Type"::Order THEN
                SingleInstanceMgtLoc.SetSkipDCRecreationPurchLines(TRUE);
              PurchLine.DELETE(TRUE);
              IF PurchLine."Document Type" = PurchLine."Document Type"::Order THEN
                SingleInstanceMgtLoc.SetSkipDCRecreationPurchLines(FALSE);
              PurchLineRel.RESET;
              PurchLineRel.SETRANGE("Document Type",PurchLine."Document Type");
              PurchLineRel.SETRANGE("Document No.",PurchLine."Document No.");
              PurchLineRel.SETRANGE("Document Line No.",PurchLine."Line No.");
              PurchLineRel.DELETEALL;
            UNTIL PurchLine.NEXT = 0;
          END;
          // STOP KVS001.stw
          ...
           REPEAT
            IF TempPurchLine."Attached to Line No." = 0 THEN BEGIN
              PurchLine.INIT;
              PurchLine."Line No." := PurchLine."Line No." + 10000;
              PurchLine.VALIDATE(Type,TempPurchLine.Type);
              // start az16.mz
              PurchLine.Advance := TempPurchLine.Advance;
              PurchLine."Advance Document Type" := TempPurchLine."Advance Document Type";
              PurchLine."Adv. Source Type" := TempPurchLine."Adv. Source Type";
              PurchLine."Adv. Source No." := TempPurchLine."Adv. Source No.";
              // stop az16.mz
              // START KVS001.stw
              PurchLine."Price Origin" := TempPurchLine."Price Origin";  //already implemented in BC23
              //***MODIFICATION***
              IF PurchLine."Document Type" IN [PurchLine."Document Type"::Order,PurchLine."Document Type"::Invoice] THEN BEGIN
                SingleInstanceMgtLoc.SetSkipDCRecreationPurchLines(TRUE);
              END;
              // STOP KVS001.stw
              OnRecreatePurchLinesOnAfterValidateType(PurchLine,TempPurchLine);
            ...

              OnAfterRecreatePurchLine(PurchLine,TempPurchLine);
              //***MODIFICATION***
              // HIS.DAKO++
              IF PurchLineRelTmp.GET(TempPurchLine."Document Type",TempPurchLine."Document No.",TempPurchLine."Line No.") THEN BEGIN
                PurchLineRel := PurchLineRelTmp;
                PurchLineRel."Document Type" := PurchLine."Document Type";
                PurchLineRel."Document No." := PurchLine."Document No.";
                PurchLineRel."Document Line No." := PurchLine."Line No.";
                PurchLineRel.INSERT;
              END;
              // HIS.DAKO--
              IF PurchLine.Type = PurchLine.Type::Item THEN
                RecreatePurchLinesFillItemChargeAssignment(PurchLine,TempPurchLine,TempItemChargeAssgntPurch);

              IF PurchLine.Type = PurchLine.Type::"Charge (Item)" THEN BEGIN
                TempInteger.INIT;
                TempInteger.Number := PurchLine."Line No.";
                TempInteger.INSERT;
              END;
            END ELSE
              IF NOT ExtendedTextAdded THEN BEGIN
                TransferExtendedText.PurchCheckIfAnyExtText(PurchLine,TRUE);
                TransferExtendedText.InsertPurchExtText(PurchLine);
                OnAfterTransferExtendedTextForPurchaseLineRecreation(PurchLine,TempPurchLine);
                PurchLine.FINDLAST;
                ExtendedTextAdded := TRUE;
              END;
            //***MODIFICATION***
            // START KVS001.stw
            IF PurchLine."Document Type" IN [PurchLine."Document Type"::Order,PurchLine."Document Type"::Invoice] THEN BEGIN
              SingleInstanceMgtLoc.SetSkipDCRecreationPurchLines(FALSE);
            END;
            // STOP KVS001.stw
          UNTIL TempPurchLine.NEXT = 0;
    */

    trigger OnBeforeDelete()
    var
        HISManagement: Codeunit HISManagement;
        UserSetupMgt: Codeunit "User Setup Management";
        C_HISNoDeleteAllowedOnRespCenterErr: Label 'Yore not allowed to delete this record because  %1 is out of your Responsibility';
        C_HISNoDeletionReleasedPurchOrderErr: Label 'It is not allowed to delete released Purchase Orders.';
    begin
        if Rec."Document Type" = Rec."Document Type"::Order then
            if not HISManagement.CheckPurchOrderStatusOnDelete(Rec) then
                Error(C_HISNoDeletionReleasedPurchOrderErr);
        if not UserSetupMgt.CheckRespCenter(1, Rec."Responsibility Center") then
            Error(
                C_HISNoDeleteAllowedOnRespCenterErr,
                Rec."Responsibility Center");
    end;

    var
        GlobalHISManagement: Codeunit HISManagement;
        GlobalKeepDescription: Boolean;
        GlobalChangeQst: Label 'Do you want to change %1?';
        GlobalConfQst: Label 'If you change %1 in related %2 %3, the existing purchase lines will be deleted and new purchase lines based on the new information in the header will be created.\\';
        GlobalNoChangesInRelatedDocTxt: Label '%1 won''t changed in %2 %3.';

    internal procedure GetKeepDescription(): Boolean
    begin
        exit(GlobalKeepDescription);
    end;

    internal procedure SetKeepDescription(NewValue: Boolean)
    begin
        GlobalKeepDescription := NewValue;
    end;

    local procedure CheckDestinatinDocIfUnposted(pPurchHeader: Record "Purchase Header")
    var
        PurchLine: Record "Purchase Line";
    begin
        PurchLine.SetRange("Document Type", pPurchHeader."Document Type");
        PurchLine.SetRange("Document No.", pPurchHeader."No.");
        PurchLine.SetFilter(Type, '<>%1', 0);
        if PurchLine.FindSet(false) then
            repeat
                PurchLine.TestField("Qty. Received (Base)", 0);
            until PurchLine.Next() = 0;
    end;

    local procedure CheckJobPostingAllowed()
    var
        PurchaseLineLoc: Record "Purchase Line";
        JobPostingApprovalMgt: Codeunit HISJobPostingApprovalMgt;
    begin
        if Rec.IsTemporary then
            exit;
        if Rec."KVSPSAJob No." <> '' then
            JobPostingApprovalMgt.IsJobPostingAllowed(Rec."KVSPSAJob No.", Rec."Posting Date")
        else begin
            PurchaseLineLoc.SetRange("Document Type", Rec."Document Type");
            PurchaseLineLoc.SetRange("Document No.", Rec."No.");
            PurchaseLineLoc.SetFilter("Job No.", '<>%1', '');
            if PurchaseLineLoc.FindSet(false) then
                repeat
                    JobPostingApprovalMgt.IsJobPostingAllowed(PurchaseLineLoc."Job No.", Rec."Posting Date");
                until PurchaseLineLoc.Next() = 0;
        end;
    end;

    local procedure CopyGenBusPostGroup()
    var
        PurchLineRelLoc: Record "CDC Purchase Line Relationship";
        GenBusinessPostingGroup: Record "Gen. Business Posting Group";
        DestPurchHeaderLoc: Record "Purchase Header";
        RelPurchDocLoc: Codeunit "Release Purchase Document";
        OldPurchaseDocumentstatus: Enum "Purchase Document Status";
    begin
        if FindRelatedDoc(DestPurchHeaderLoc, PurchLineRelLoc) then begin
            // HIS.DAKO++
            CheckDestinatinDocIfUnposted(DestPurchHeaderLoc);
            // HIS.DAKO--
            // check and save current document status
            OldPurchaseDocumentstatus := DestPurchHeaderLoc.Status;
            if DestPurchHeaderLoc.Status <> DestPurchHeaderLoc.Status::Open then begin
                RelPurchDocLoc.Reopen(DestPurchHeaderLoc);
                DestPurchHeaderLoc.Get(DestPurchHeaderLoc."Document Type", DestPurchHeaderLoc."No.");
            end;

            // Run validation code
            DestPurchHeaderLoc."Gen. Bus. Posting Group" := Rec."Gen. Bus. Posting Group";
            if GenBusinessPostingGroup.ValidateVatBusPostingGroup(GenBusinessPostingGroup, DestPurchHeaderLoc."Gen. Bus. Posting Group") then
                DestPurchHeaderLoc."VAT Bus. Posting Group" := GenBusinessPostingGroup."Def. VAT Bus. Posting Group";
            if Confirm(GlobalConfQst + GlobalChangeQst, false,
                        DestPurchHeaderLoc.FieldCaption("Gen. Bus. Posting Group"),
                        DestPurchHeaderLoc."Document Type",
                        DestPurchHeaderLoc."No.")
            then begin
                DestPurchHeaderLoc.SetHideValidationDialog(true);
                DestPurchHeaderLoc.RecreatePurchLines(CopyStr(DestPurchHeaderLoc.FieldCaption("Gen. Bus. Posting Group"), 1, 100));
            end else
                Message(GlobalNoChangesInRelatedDocTxt,
                        DestPurchHeaderLoc.FieldCaption("Gen. Bus. Posting Group"),
                        DestPurchHeaderLoc."Document Type",
                        DestPurchHeaderLoc."No.");
            DestPurchHeaderLoc.Modify(false);

            // restore old document status
            if OldPurchaseDocumentstatus <> DestPurchHeaderLoc.Status then
                RelPurchDocLoc.Run(DestPurchHeaderLoc);
        end;
    end;

    local procedure CopyVATBusPostGroup()
    var
        PurchLineRelLoc: Record "CDC Purchase Line Relationship";
        DestPurchHeaderLoc: Record "Purchase Header";
        RelPurchDocLoc: Codeunit "Release Purchase Document";
        OldPurchaseDocumentStatus: Enum "Purchase Document Status";
    begin
        if FindRelatedDoc(DestPurchHeaderLoc, PurchLineRelLoc) then begin
            CheckDestinatinDocIfUnposted(DestPurchHeaderLoc);
            // check and save current document status
            OldPurchaseDocumentStatus := DestPurchHeaderLoc.Status;
            if DestPurchHeaderLoc.Status <> DestPurchHeaderLoc.Status::Open then begin
                RelPurchDocLoc.Reopen(DestPurchHeaderLoc);
                DestPurchHeaderLoc.Get(DestPurchHeaderLoc."Document Type", DestPurchHeaderLoc."No.");
            end;

            // Run validation code
            DestPurchHeaderLoc."VAT Bus. Posting Group" := Rec."VAT Bus. Posting Group";
            if Confirm(GlobalConfQst + GlobalChangeQst, false,
                        DestPurchHeaderLoc.FieldCaption("VAT Bus. Posting Group"),
                        DestPurchHeaderLoc."Document Type",
                        DestPurchHeaderLoc."No.")
            then begin
                DestPurchHeaderLoc.SetHideValidationDialog(true);
                DestPurchHeaderLoc.RecreatePurchLines(CopyStr(DestPurchHeaderLoc.FieldCaption("VAT Bus. Posting Group"), 1, 100));
            end else
                Message(GlobalNoChangesInRelatedDocTxt,
                        DestPurchHeaderLoc.FieldCaption("VAT Bus. Posting Group"),
                        DestPurchHeaderLoc."Document Type",
                        DestPurchHeaderLoc."No.");
            DestPurchHeaderLoc.Modify(false);

            // restore old document status
            if OldPurchaseDocumentStatus <> DestPurchHeaderLoc.Status then
                RelPurchDocLoc.Run(DestPurchHeaderLoc);
        end;
    end;

    local procedure EvaluateJobNoPurch()
    begin
        GlobalHISManagement.SetJobNoPurch(Rec);
    end;

    local procedure FindRelatedDoc(var DestDocVar: Record "Purchase Header"; var PurchLineRelVar: Record "CDC Purchase Line Relationship"): Boolean
    begin
        if Rec."Document Type" = Rec."Document Type"::Invoice then begin
            PurchLineRelVar.SetRange("Document Type", Rec."Document Type");
            PurchLineRelVar.SetRange("Document No.", Rec."No.");
            PurchLineRelVar.SetRange("Related Document Type", PurchLineRelVar."Related Document Type"::Order);
        end else begin
            PurchLineRelVar.SetRange("Related Document Type", PurchLineRelVar."Related Document Type"::Order);
            PurchLineRelVar.SetRange("Related Document No.", Rec."No.");
            PurchLineRelVar.SetRange("Document Type", PurchLineRelVar."Document Type"::Invoice);
        end;

        if PurchLineRelVar.FindFirst() then begin
            if Rec."Document Type" = Rec."Document Type"::Invoice then
                DestDocVar.Get(PurchLineRelVar."Related Document Type", PurchLineRelVar."Related Document No.")
            else
                DestDocVar.Get(PurchLineRelVar."Document Type", PurchLineRelVar."Document No.");
            exit(true);
        end;
        exit(false);
    end;

    local procedure SetShipToAddressOnValidate(pFieldNo: Integer)
    var
        rCustomer: Record Customer;
        rVendorOrderAddress: Record "Order Address";
        rShipToAddress: Record "Ship-to Address";
        rVendor: Record Vendor;
    begin
        case pFieldNo of
            Rec.FieldNo("HISShip-to Customer No."):
                if rCustomer.Get("HISShip-to Customer No.") then begin
                    Rec.SetShipToAddress(rCustomer.Name, rCustomer."Name 2", rCustomer.Address, rCustomer."Address 2", rCustomer.City, rCustomer."Post Code", rCustomer.County, rCustomer."Country/Region Code");
                    Rec."HISShip-to Vendor No." := '';
                    Rec."HISShip-to Vendor Address Code" := '';
                    Rec."HISShip-toCustomerAddress Code" := '';
                    Rec."Ship-to Contact" := rCustomer.Contact;
                end;
            Rec.FieldNo("HISShip-toCustomerAddress Code"):
                if rShipToAddress.Get("HISShip-to Customer No.", "HISShip-toCustomerAddress Code") then begin
                    Rec.SetShipToAddress(rShipToAddress.Name, rShipToAddress."Name 2", rShipToAddress.Address, rShipToAddress."Address 2", rShipToAddress.City, rShipToAddress."Post Code", rShipToAddress.County, rShipToAddress."Country/Region Code");
                    Rec."HISShip-to Vendor No." := '';
                    Rec."HISShip-to Vendor Address Code" := '';
                    Rec."Ship-to Contact" := rShipToAddress.Contact;
                end;
            Rec.FieldNo("HISShip-to Vendor No."):
                if rVendor.Get("HISShip-to Vendor No.") then begin
                    Rec.SetShipToAddress(rVendor.Name, rVendor."Name 2", rVendor.Address, rVendor."Address 2", rVendor.City, rVendor."Post Code", rVendor.County, rVendor."Country/Region Code");
                    Rec."HISShip-to Customer No." := '';
                    Rec."HISShip-toCustomerAddress Code" := '';
                    Rec."HISShip-to Vendor Address Code" := '';
                    Rec."Ship-to Contact" := rVendor.Contact;
                end;

            Rec.FieldNo("HISShip-to Vendor Address Code"):
                if rVendorOrderAddress.Get("HISShip-to Vendor No.", "HISShip-to Vendor Address Code") then begin
                    Rec.SetShipToAddress(rVendorOrderAddress.Name, rVendorOrderAddress."Name 2", rVendorOrderAddress.Address, rVendorOrderAddress."Address 2", rVendorOrderAddress.City, rVendorOrderAddress."Post Code", rVendorOrderAddress.County, rVendorOrderAddress."Country/Region Code");
                    Rec."HISShip-to Customer No." := '';
                    Rec."HISShip-toCustomerAddress Code" := '';
                    Rec."Ship-to Contact" := rVendorOrderAddress.Contact;
                end;
        end;
    end;
}
