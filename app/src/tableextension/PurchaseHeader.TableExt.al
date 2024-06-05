tableextension 50013 "HISPurchase Header" extends "Purchase Header"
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
        modify("Posting Date")
        {
            trigger OnAfterValidate()
            var
                GeneralLedgerSetup: Record "General Ledger Setup";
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
            end;
        }

        // TODO: HIS Check if still necessary
        /*
            { 5025856;;Job No.             ;Code20        ;TableRelation=Job.No. WHERE (Blocked=FILTER(' '|Times),
                                                                                Status=FILTER(<>Completed&<>Lost));
            ...
                                                                // START PSA022.stw + PSA042.stw
                                                                GetVend("Buy-from Vendor No.");
                                                                PurchaseHeaderLoc := Rec;
                                                                // HIS.DAKO++
                                                                IF "Responsibility Center" <> UserSetupMgt.GetJobRespCenter(1,JobLoc."Responsibility Center",Vend."Responsibility Center") THEN
                                                                // HIS.DAKO--
                                                                  VALIDATE("Responsibility Center",UserSetupMgt.GetJobRespCenter(1,JobLoc."Responsibility Center",Vend."Responsibility Center"));
                                                                // STOP PSA022.stw
            ...
        */

        field(50000; HISFinishEntry; Boolean)
        {
            Caption = 'Finish Entry';
            DataClassification = CustomerContent;

            trigger OnValidate()
            var
                ReleasePurchaseDocumentLoc: Codeunit "Release Purchase Document";
                KVSKBAMandatoryFieldsLib: Codeunit KVSKBAMandatoryFieldsLib;
            begin
                if HISFinishEntry then begin
                    HISFinishEntry := false;
                    if Status = Status::Released then begin
                        ReleasePurchaseDocumentLoc.Reopen(Rec);
                        EvaluateJobNoPurch(Rec);
                        ReleasePurchaseDocumentLoc.PerformManualCheckAndRelease(Rec);
                    end else begin
                        // TODO: KUMA: Funktion angefragt auf nicht Internal zu setzen
                        //if not KVSKBAMandatoryFieldsLib.CheckMandatoryFieldsPurchDoc(Rec, true) then begin
                        //     HISFinishEntry := xRec.HISFinishEntry;  
                        //        exit;
                        // end;
                        EvaluateJobNoPurch(Rec);
                        PurchSetup.Get();
                        if PurchSetup."HISCheck Min. Order Value" = PurchSetup."HISCheck Min. Order Value"::Finish then
                            HISMgt.CheckMinOrderValue(Rec);
                    end;
                    HISMgt.CheckMandatoryAuditPurchase(Rec);
                    HISFinishEntry := true;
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
                        "HISaWF Status Name" := aWFTextTranslationMgt.GetTextFieldTranslationDescription(Database::"aWF - Status Level", WorkflowStatusLevel.FieldNo(Name), 0, '', "HISaWF Status Code", false, false)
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
        field(50060; "HISShip-to Customer No."; Code[20])
        {
            Caption = 'Ship-to Customer No.';
            DataClassification = CustomerContent;
            Description = 'HIS135';
            TableRelation = Customer;

            trigger OnValidate()
            var
                rCustomer: Record Customer;
            begin
                if rCustomer.Get("HISShip-to Customer No.") then begin
                    "Ship-to Name" := rCustomer.Name;
                    "Ship-to Name 2" := rCustomer."Name 2";
                    "Ship-to Address" := rCustomer.Address;
                    "Ship-to Address 2" := rCustomer."Address 2";
                    "Ship-to City" := rCustomer.City;
                    "Ship-to Contact" := rCustomer.Contact;
                    "Ship-to Post Code" := rCustomer."Post Code";
                    "Ship-to County" := rCustomer.County;
                    "Ship-to Country/Region Code" := rCustomer."Country/Region Code";

                    "HISShip-to Vendor No." := '';
                    "HISShip-to Vendor Address Code" := '';
                    "HISShip-toCustomerAddress Code" := '';
                end;
            end;
        }
        field(50061; "HISShip-toCustomerAddress Code"; Code[10])
        {
            Caption = 'Ship-to Customer Address Code';
            DataClassification = CustomerContent;
            Description = 'HIS135';
            TableRelation = "Ship-to Address".Code where("Customer No." = field("HISShip-to Customer No."));

            trigger OnValidate()
            var
                rShipToAddress: Record "Ship-to Address";
            begin
                if rShipToAddress.Get("HISShip-to Customer No.", "HISShip-toCustomerAddress Code") then begin
                    "Ship-to Name" := rShipToAddress.Name;
                    "Ship-to Name 2" := rShipToAddress."Name 2";
                    "Ship-to Address" := rShipToAddress.Address;
                    "Ship-to Address 2" := rShipToAddress."Address 2";
                    "Ship-to City" := rShipToAddress.City;
                    "Ship-to Contact" := rShipToAddress.Contact;
                    "Ship-to Post Code" := rShipToAddress."Post Code";
                    "Ship-to County" := rShipToAddress.County;
                    "Ship-to Country/Region Code" := rShipToAddress."Country/Region Code";

                    "HISShip-to Vendor No." := '';
                    "HISShip-to Vendor Address Code" := '';
                end;
            end;
        }
        field(50062; "HISShip-to Vendor No."; Code[20])
        {
            Caption = 'Ship-to Vendor No.';
            DataClassification = CustomerContent;
            Description = 'HIS135';
            TableRelation = Vendor;

            trigger OnValidate()
            var
                rVendor: Record Vendor;
            begin
                if rVendor.Get("HISShip-to Vendor No.") then begin
                    "Ship-to Name" := rVendor.Name;
                    "Ship-to Name 2" := rVendor."Name 2";
                    "Ship-to Address" := rVendor.Address;
                    "Ship-to Address 2" := rVendor."Address 2";
                    "Ship-to City" := rVendor.City;
                    "Ship-to Contact" := rVendor.Contact;
                    "Ship-to Post Code" := rVendor."Post Code";
                    "Ship-to County" := rVendor.County;
                    "Ship-to Country/Region Code" := rVendor."Country/Region Code";

                    "HISShip-to Customer No." := '';
                    "HISShip-toCustomerAddress Code" := '';
                    "HISShip-to Vendor Address Code" := '';
                end;
            end;
        }
        field(50063; "HISShip-to Vendor Address Code"; Code[10])
        {
            Caption = 'Ship-to Vendor Address Code';
            DataClassification = CustomerContent;
            Description = 'HIS135';
            TableRelation = "Order Address".Code where("Vendor No." = field("HISShip-to Vendor No."));

            trigger OnValidate()
            var
                rVendorOrderAddress: Record "Order Address";
            begin
                if rVendorOrderAddress.Get("HISShip-to Vendor No.", "HISShip-to Vendor Address Code") then begin
                    Rec."Ship-to Name" := rVendorOrderAddress.Name;
                    Rec."Ship-to Name 2" := rVendorOrderAddress."Name 2";
                    Rec."Ship-to Address" := rVendorOrderAddress.Address;
                    Rec."Ship-to Address 2" := rVendorOrderAddress."Address 2";
                    Rec."Ship-to City" := rVendorOrderAddress.City;
                    Rec."Ship-to Contact" := rVendorOrderAddress.Contact;
                    Rec."Ship-to Post Code" := rVendorOrderAddress."Post Code";
                    Rec."Ship-to County" := rVendorOrderAddress.County;
                    Rec."Ship-to Country/Region Code" := rVendorOrderAddress."Country/Region Code";

                    Rec."HISShip-to Customer No." := '';
                    Rec."HISShip-toCustomerAddress Code" := '';
                end;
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
        field(50600; "HISOutstAmt w. OH Lvl 1 (LCY)"; Decimal)
        {
            AutoFormatType = 1;
            CalcFormula = sum("Purchase Line".HISOutstAmtWithOHLvl1LCY where("Document Type" = field("Document Type"), "Document No." = field("No.")));
            Caption = 'Outstanding Amount (LCY) excl. VAT With Overhead Level 1';
            Description = 'KVS: With GK';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50601; "HISOutstAmt w. OH Lvl 2 (LCY)"; Decimal)
        {
            AutoFormatType = 1;
            CalcFormula = sum("Purchase Line".HISOutstAmtWithOHLvl2LCY where("Document Type" = field("Document Type"),
                                                                                     "Document No." = field("No.")));
            Caption = 'Outstanding Amount (LCY) excl. VAT With Overhead Level 2';
            Description = 'KVS with GK 1 + 2';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50602; "HISOutst. Amt. (LCY)"; Decimal)
        {
            AutoFormatType = 1;
            CalcFormula = sum("Purchase Line"."Outstanding Amt. Ex. VAT (LCY)" where("Document Type" = field("Document Type"),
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

    // TODO: HIS Solution not possible anymore. Has to be redesigned if necessary: HIS.DAKO++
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

    // TODO: HIS Check if this code regarding Purchase Line Relation (DC) is still necessary, what was the problem these changes is done for.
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

    var
        HISMgt: Codeunit "HIS Management";
        KeepDescription: Boolean;

    internal procedure GetKeepDescription(): Boolean
    begin
        exit(KeepDescription);
    end;

    internal procedure SetKeepDescription(NewValue: Boolean)
    begin
        KeepDescription := NewValue;
    end;

    local procedure EvaluateJobNoPurch(var prPurchHeader: Record "Purchase Header")
    var
        HISMgt: Codeunit "HIS Management";
    begin
        HISMgt.SetJobNoPurch(prPurchHeader);
    end;
}
