pageextension 50183 HISKVSADVAdvancePlanningChart extends "KVSADVAdvance Planning Chart"
{
    layout
    {
        addfirst(FactBoxes)

        {
            part(DocumentFilesFactbox; "CDC Document Files Factbox") { ApplicationArea = All; }
            part(KVSDMSDocuments; KVSDMSDocumentsFactbox) { ApplicationArea = All; }


        }
        modify("KVSPSAADVWork Package Code")
        {
            trigger OnAfterAfterLookup(Selected: RecordRef)
            var
                KVSPSAWorkPackage: Record "KVSPSAWork Package";
            begin
                if KVSPSAWorkPackage.Get(Rec."KVSPSAADVWork Package Code") then
                    if Rec.Description = '' then begin
                        Rec.Description := COPYSTR(KVSPSAWorkPackage.Description, 1, MAXSTRLEN(Rec.Description));
                        Rec."Description 2" := COPYSTR(KVSPSAWorkPackage."Description 2", 1, MAXSTRLEN(Rec."Description 2"));
                        Rec.Modify();
                    end;
            end;
        }
        modify("Description 2")
        {
            Visible = true;
        }
        addafter(PlaningType)
        {
            field(HISSourceAccountNo; Rec."Source Account No.")
            {
                ApplicationArea = All;
            }
            field(HISSourceAccountName; GetSourceAccountName())
            {
                Caption = 'Source Account Name', Comment = 'Herkunftsname';
                ApplicationArea = All;
                Editable = false;
            }
            field("HISCustomer Reference No."; Rec."HISCustomer Reference No.")
            {
                ApplicationArea = All;
            }
        }
        addafter(AdvanceInvoiceNo)
        {
            field(HISExpectedReceiptOfPayment; CalcExpRcptDate())
            {
                Caption = 'Expected Receipt of Payment', Comment = 'Erwarteter Zahlungseingang';
                ApplicationArea = All;
                Editable = false;
            }
            field("HISPosting Date"; Rec."HISPosting Date")
            {
                ApplicationArea = All;
            }
            field(HISRemainingAmountLCY; CalcRemainingAmtLCY())
            {
                Caption = 'Remaining Amount Sales (LCY)', Comment = 'Restbetrag Verkauf (MW)';
                ApplicationArea = All;

                trigger OnLookup(var Text: Text): Boolean
                var
                    CustLedgerEntry: Record "Cust. Ledger Entry";
                begin
                    CustLedgerEntry.SetRange("Document No.", Rec."Advance Invoice No.");
                    CustLedgerEntry.SetRange("Posting Date", Rec."HISPosting Date");
                    Page.RunModal(Page::"Customer Ledger Entries", CustLedgerEntry);
                end;
            }
            field("HISPurch. Inv. Posting Date"; Rec."HISPurch. Inv. Posting Date")
            {
                ApplicationArea = All;
            }
            field(HISRemainingAmountLCYPurch; CalcRemainingAmtLCYPurch())
            {
                Caption = 'Remaining Amount Purchase (LCY)', Comment = 'Restbetrag Einkauf (MW)';
                ApplicationArea = All;

                trigger OnLookup(var Text: Text): Boolean
                var
                    VendorLedgerEntry: Record "Vendor Ledger Entry";
                begin
                    VendorLedgerEntry.SetRange("Document No.", Rec."Advance Invoice No.");
                    VendorLedgerEntry.SetRange("Posting Date", Rec."HISPosting Date");
                    Page.RunModal(Page::"Vendor Ledger Entries", VendorLedgerEntry);
                end;
            }
            field(HISRemainingAmount; CalcRemainingAmount())
            {
                Caption = 'Remaining Amount';
                ApplicationArea = All;
            }
        }
        addafter(ShortcutDimension2Code)
        {
            field("HISGuarantee Statement No."; Rec."HISGuarantee Statement No.")
            {
                ApplicationArea = All;

                trigger OnValidate()
                begin
                    // TODO KVS ECM
                    /*
                    IF (xRec."HISGuarantee Statement No." = '') AND
                        (Rec."HISGuarantee Statement No." <> '')
                    THEN
                        EcmAddGuaranteeNoToDocs("HISGuarantee Statement No.", Rec."Entry No.");
                    IF (xRec."HISGuarantee Statement No." <> '') AND
                       (Rec."HISGuarantee Statement No." = '')
                    THEN
                        EcmRemoveGuaranteeNoFromDocs(xRec."HISGuarantee Statement No.", Rec."Entry No.");
                    */
                end;
            }
            field("HISGuarantee Statement Status"; Rec."HISGuarantee Statement Status")
            {
                ApplicationArea = All;
            }
            field("HISMilestone Date"; Rec."HISMilestone Date")
            {
                ApplicationArea = All;
            }
            field("HISMilestone UserID"; Rec."HISMilestone UserID")
            {
                ApplicationArea = All;
            }
        }

    }

    actions
    {
        addlast(Processing)
        {  // ToDo KVS Advance 
            // action(HISCreateSalesInvoice)
            // {
            //     Caption = 'Create Sales Invoice';
            //     Image = Invoice;
            //     ApplicationArea = All;

            //     trigger OnAction()
            //     var
            //         KVSADVAdvancePlanningEntry: Record "KVSADVAdvance Planning Entry";
            //         SalesHeader: Record "Sales Header";
            //         PurchaseHeader: Record "Purchase Header";
            //         AdvanceManagement: Codeunit HISAdvanceManagement;
            //         SalesInvoice: Page "Sales Invoice";
            //         AdvInvNo: Code[20];
            //         AdvInvCounter: Integer;
            //         InvoiceCreatedMsg: Label 'Invoice %1 created.', Comment = 'Anzahlungsrechnung %1 erstellt.';
            //         NoInvoiceCreatedMsg: Label 'No Invoice created.', Comment = 'Keine Anz.Rechnung erstellt.';
            //     begin
            //         Clear(AdvanceManagement);
            //         AdvInvNo := '';
            //         AdvInvCounter := 0;

            //         CurrPage.SetSelectionFilter(KVSADVAdvancePlanningEntry);
            //         if KVSADVAdvancePlanningEntry.FindSet(false) then
            //             repeat
            //                 if KVSADVAdvancePlanningEntry."Planing Type" <> KVSADVAdvancePlanningEntry."Planing Type"::Advance then
            //                     AdvanceManagement.CreateSalesInvoice(ParentAdvanceChain, KVSADVAdvancePlanningEntry, AdvInvNo, AdvInvCounter);
            //             until KVSADVAdvancePlanningEntry.Next() = 0;

            //         if AdvInvNo <> '' then begin
            //             if AdvInvCounter = 1 then begin
            //                 Commit();
            //                 SalesHeader.SetRange("No.", AdvInvNo);
            //                 SalesInvoice.SetTableView(SalesHeader);
            //                 SalesInvoice.RunModal();
            //             end else
            //                 Message(InvoiceCreatedMsg, AdvInvNo);
            //         end else
            //             Message(NoInvoiceCreatedMsg);
            //     end;
            // }
            action(HISCopySelectedLines)
            {
                Caption = 'Copy selected Lines', Comment = 'Ausgewählte Zeilen kopieren';
                Image = Copy;
                ApplicationArea = All;

                trigger OnAction()
                var
                    KVSADVAdvancePlanningEntry: Record "KVSADVAdvance Planning Entry";
                    NewKVSADVAdvancePlanningEntry: Record "KVSADVAdvance Planning Entry";
                    QuantityEnter: Page "HISQuantity Enter";
                    CopyQty: Decimal;
                    i: Integer;
                    CopyQtyInt: Integer;
                    NextEntryNo: Integer;
                begin
                    CurrPage.SetSelectionFilter(KVSADVAdvancePlanningEntry);
                    QuantityEnter.SetQuantity(1, HISEnterNoOfCopiesTxt);
                    if QuantityEnter.RunModal() = Action::OK then begin
                        CopyQty := QuantityEnter.GetQuantity();
                        if CopyQty = 0 then
                            exit;
                        CopyQtyInt := ROUND(CopyQty, 1);

                        NewKVSADVAdvancePlanningEntry.SetRange("Advance Chain Entry No.", KVSADVAdvancePlanningEntry."Advance Chain Entry No.");
                        if NewKVSADVAdvancePlanningEntry.FindLast() then
                            NextEntryNo := NewKVSADVAdvancePlanningEntry."Entry No." + 1
                        else
                            NextEntryNo := 1;

                        for i := 1 to CopyQtyInt do
                            if KVSADVAdvancePlanningEntry.FindSet(false) then
                                repeat
                                    NewKVSADVAdvancePlanningEntry.Init();
                                    NewKVSADVAdvancePlanningEntry.TransferFields(KVSADVAdvancePlanningEntry);
                                    NewKVSADVAdvancePlanningEntry."Entry No." := NextEntryNo;
                                    NewKVSADVAdvancePlanningEntry."Advance Invoice No." := '';
                                    NewKVSADVAdvancePlanningEntry."Cr. Memo Adv.Amount" := 0;
                                    NewKVSADVAdvancePlanningEntry."Cr. Memo Adv.Amount (LCY)" := 0;
                                    NewKVSADVAdvancePlanningEntry."HISMilestone Date" := 0D;
                                    NewKVSADVAdvancePlanningEntry."KVSPSAADVMilestone passed" := false;
                                    NewKVSADVAdvancePlanningEntry."HISMilestone UserID" := '';
                                    NewKVSADVAdvancePlanningEntry."Advance Invoice No." := '';
                                    NewKVSADVAdvancePlanningEntry."HISPosting Date" := 0D;
                                    NewKVSADVAdvancePlanningEntry.Insert(true);
                                    NextEntryNo += 1;
                                until KVSADVAdvancePlanningEntry.Next() = 0;
                    end;
                end;
            }
        }
    }

    trigger OnOpenPage()
    var
        CDCContiniaLicenseMgt: Codeunit "CDC Continia License Mgt.";
    begin
        TotalSalesAmount := CalcSalesAmountPSP();
        CurrPage.KVSDMSDocuments.Page.SetSourceRecord(Rec);
        if CDCContiniaLicenseMgt.HasLicenseAccessToDC() then
            CurrPage.DocumentFilesFactbox.Page.SetRecId(Database::"KVSADVAdvance Planning Entry", Rec.RecordId, false);
    end;


    trigger OnModifyRecord(): Boolean
    var
        HISNoModificationAllowedErr: Label 'It is not allowed to modify this record.', Comment = 'Dieser Datensatz kann nicht mehr verändert werden.';
    begin
        if Rec."Advance Invoice No." <> '' then
            if (Rec.Description = xRec.Description) and (Rec."Description 2" = xRec."Description 2") and
               (Rec."KVSPSAADVMilestone passed" = xRec."KVSPSAADVMilestone passed")
            then
                Error(HISNoModificationAllowedErr);
    end;

    trigger OnDeleteRecord(): Boolean
    begin
        Rec.TestField("Advance Invoice No.");
    end;

    trigger OnAfterGetCurrRecord()
    begin
        CurrPage.KVSDMSDocuments.Page.SetSourceRecord(Rec);
    end;

    var
        TotalSalesAmount: Decimal;
        HISEnterNoOfCopiesTxt: Label 'Enter quantity of copies', Comment = 'Bitte Anzahl Kopien eingeben';

    local procedure CalcRemainingAmount(): Decimal
    begin
        if SumClosingPlanningEntries <> 0 then
            exit(TotalSalesAmount - SumClosingPlanningEntries)
        else
            exit(TotalSalesAmount - SumAdvancePlanningEntries);
    end;

    local procedure CalcSalesAmountPSP(): Decimal;
    var
        Job: Record Job;
    begin
        if ParentAdvanceChain."Source Table ID" = Database::Job then
            exit(0);
        if not Job.GetBySystemId(ParentAdvanceChain."Source Record SystemID") then
            exit(0);
        Job.CalcFields("HISJob Proceeds");
        exit(Job."HISJob Proceeds");
    end;

    local procedure GetSourceAccountName(): Text;
    var
        Customer: Record Customer;
        Vendor: Record Vendor;
    begin
        if Rec."Source Account Type" = Rec."Source Account Type"::Customer then
            if Customer.Get(Rec."Source Account No.") then
                exit(Customer.Name);
        if Rec."Source Account Type" = Rec."Source Account Type"::Vendor then
            if Vendor.Get(Rec."Source Account No.") then
                exit(Vendor.Name);

        exit('');
    end;

    local procedure CalcExpRcptDate(): Date;
    var
        PaymentTerms: Record "Payment Terms";
    begin
        if Rec."Payment Terms Code" = '' then
            exit(0D);

        if not PaymentTerms.Get(Rec."Payment Terms Code") then
            exit(0D);

        if Rec."HISPosting Date" <> 0D then
            exit(CalcDate(PaymentTerms."Due Date Calculation", Rec."HISPosting Date"));
        if Rec."Date of Invoice" <> 0D then
            exit(CalcDate(PaymentTerms."Due Date Calculation", Rec."Date of Invoice"));
        exit(0D);
    end;

    local procedure CalcRemainingAmtLCY(): Decimal;
    var
        CustLedgerEntry: Record "Cust. Ledger Entry";
    begin
        if Rec."Advance Invoice No." = '' then
            exit(0);
        CustLedgerEntry.SetRange("Document No.", Rec."Advance Invoice No.");
        CustLedgerEntry.SetRange("Posting Date", Rec."HISPosting Date");
        if not CustLedgerEntry.FindFirst() then
            exit(0);
        if not CustLedgerEntry.Open then
            exit(0);
        CustLedgerEntry.CalcFields("Remaining Amt. (LCY)");
        exit(CustLedgerEntry."Remaining Amt. (LCY)");
    end;

    local procedure CalcRemainingAmtLCYPurch(): Decimal;
    var
        VendorLedgerEntry: Record "Vendor Ledger Entry";
    begin
        if Rec."Advance Invoice No." = '' then
            exit(0);
        VendorLedgerEntry.SetRange("Document No.", Rec."Advance Invoice No.");
        VendorLedgerEntry.SetRange("Posting Date", Rec."HISPosting Date");
        if not VendorLedgerEntry.FindFirst() then
            exit(0);
        if not VendorLedgerEntry.Open then
            exit(0);
        VendorLedgerEntry.CalcFields("Remaining Amt. (LCY)");
        exit(VendorLedgerEntry."Remaining Amt. (LCY)");
    end;

    local procedure CalcExpRcptDatePurch(): Date;
    var
        PaymentTerms: Record "Payment Terms";
    begin
        if Rec."Payment Terms Code" = '' then
            exit(0D);

        if not PaymentTerms.Get(Rec."Payment Terms Code") then
            exit(0D);
        if Rec."HISPosting Date" <> 0D then
            exit(CalcDate(PaymentTerms."Due Date Calculation", Rec."HISPosting Date"));
        if Rec."Date of Invoice" <> 0D then
            exit(CalcDate(PaymentTerms."Due Date Calculation", Rec."Date of Invoice"));
        exit(0D);
    end;
}