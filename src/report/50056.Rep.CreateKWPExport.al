report 50056 "HISCreate KWP Export"
{
    // HIS!

    Permissions = TableData "HISExport KWP" = rimd;
    ProcessingOnly = true;

    dataset
    {
        dataitem(Customer; Customer)
        {
            RequestFilterFields = "No.";
            dataitem("Cust. Ledger Entry"; "Cust. Ledger Entry")
            {
                CalcFields = "Amount (LCY)", "Remaining Amt. (LCY)";
                DataItemLink = "Customer No." = FIELD("No.");
                DataItemTableView = SORTING("Customer No.", "Document No.") ORDER(Ascending) WHERE("Document Type" = FILTER(Invoice | "Credit Memo" | Payment | Refund));
                RequestFilterFields = "Posting Date";

                trigger OnAfterGetRecord()
                var
                    AlreadyExported: Boolean;
                begin
                    if GuiAllowed then
                        f.Update(2, "Cust. Ledger Entry"."Entry No.");
                    AlreadyExported := CheckAlreadyExported("Cust. Ledger Entry"."Entry No.");
                    if (SkipAlreadyExported) and (AlreadyExported) then
                        CurrReport.Skip;

                    KWPExportLine.Init;
                    KWPExportLine."Export No." := ExportNo;
                    KWPExportLine."Ledger Entry No." := "Cust. Ledger Entry"."Entry No.";
                    KWPExportLine."Account No." := "Cust. Ledger Entry"."Customer No.";
                    if "Cust. Ledger Entry"."Document Type" <> "Cust. Ledger Entry"."Document Type"::Payment then begin
                        KWPExportLine."Invoice No." := "Cust. Ledger Entry"."Document No.";
                    end else begin
                        KWPExportLine."Invoice No." := GetDocNoForPayment("Cust. Ledger Entry"."Entry No.", "Cust. Ledger Entry"."Customer No.");
                        if CheckOpenInvoice(KWPExportLine."Invoice No.") then
                            KWPExportLine."Balance Indicator" := 'O'
                        else
                            KWPExportLine."Balance Indicator" := 'A';
                    end;
                    KWPExportLine."Invoice Date" := "Cust. Ledger Entry"."Posting Date";
                    KWPExportLine."Due Date" := "Cust. Ledger Entry"."Due Date";
                    KWPExportLine."Bal. Account No." := GetBalAccNo("Cust. Ledger Entry");

                    if "Cust. Ledger Entry"."Amount (LCY)" > 0 then begin
                        KWPExportLine."Debit Amount" := Abs("Cust. Ledger Entry"."Amount (LCY)");
                        KWPExportLine."Deb./Kred. Rem. Amount" := 'S';
                    end else begin
                        KWPExportLine."Credit Amount" := Abs("Cust. Ledger Entry"."Amount (LCY)");
                        KWPExportLine."Deb./Kred. Rem. Amount" := 'H';
                    end;
                    KWPExportLine."Remaining Amount" := "Cust. Ledger Entry"."Remaining Amt. (LCY)";
                    if "Cust. Ledger Entry"."Due Date" - WorkDate < 0 then
                        KWPExportLine."Days Overdue" := ("Cust. Ledger Entry"."Due Date" - WorkDate) * (-1);
                    KWPExportLine."Document No." := "Cust. Ledger Entry"."Document No.";
                    KWPExportLine.Description := "Cust. Ledger Entry".Description;
                    if "Cust. Ledger Entry".Description = '' then
                        KWPExportLine.Description := GetEntryDescr("Cust. Ledger Entry");

                    KWPExportLine."VAT Percent" := GetVatPrdGrp("Cust. Ledger Entry");
                    KWPExportLine."User ID" := UserId;
                    KWPExportLine."Export Date Time" := CurrentDateTime;
                    KWPExportLine.Insert(true);
                end;
            }

            trigger OnPreDataItem()
            begin
                GetNextExportNo;
                if GuiAllowed then begin
                    f.Open(TextDialog);
                    f.Update(1, ExportNo);
                end;
            end;
        }
    }

    requestpage
    {

        layout
        {
        }

        actions
        {
        }
    }

    labels
    {
    }

    trigger OnPostReport()
    var
        xmlPortKWP: XMLport "Export KWP Cust. Ledg. Entries";
    begin
        if GuiAllowed then
            f.Close;
        xmlPortKWP.SetExportID(ExportNo);
        xmlPortKWP.Run;
    end;

    trigger OnPreReport()
    begin
        SkipAlreadyExported := false;
    end;

    var
        KWPExportLine: Record "HISExport KWP";
        ExportNo: Integer;
        SkipAlreadyExported: Boolean;
        Text001: Label 'Cust. Ledger Entry No. %1 was already exported. Do you want to skip already exportded Ledger Entries?';
        DoNotAskAgain: Boolean;
        f: Dialog;
        TextDialog: Label 'Export ########1 ########2';

    local procedure GetBalAccNo(pCustLEntry: Record "Cust. Ledger Entry"): Code[20]
    var
        rGLEntry: Record "G/L Entry";
    begin
        if pCustLEntry."Document Type" = pCustLEntry."Document Type"::Payment then
            exit(pCustLEntry."Bal. Account No.");
        rGLEntry.SetRange("Document No.", pCustLEntry."Document No.");
        rGLEntry.SetRange("Document Type", pCustLEntry."Document Type");  //DAKO++
        rGLEntry.SetRange("Posting Date", pCustLEntry."Posting Date");
        if rGLEntry.FindFirst then
            exit(rGLEntry."G/L Account No.");
        exit('');
    end;

    local procedure GetEntryDescr(pCustLEntry: Record "Cust. Ledger Entry"): Text[50]
    var
        rGLEntry: Record "G/L Entry";
    begin
        rGLEntry.SetRange("Document No.", pCustLEntry."Document No.");
        rGLEntry.SetRange("Posting Date", pCustLEntry."Posting Date");
        rGLEntry.SetRange("Document Type", pCustLEntry."Document Type");
        //rGLEntry.SETRANGE("Gen. Posting Type",rGLEntry."Gen. Posting Type"::Sale);
        if rGLEntry.FindFirst then
            exit(rGLEntry.Description);
        exit('');
    end;

    local procedure GetVatPrdGrp(pCustLEntry: Record "Cust. Ledger Entry"): Decimal
    var
        rGLEntry: Record "G/L Entry";
        rVATPostingSetup: Record "VAT Posting Setup";
    begin
        rGLEntry.SetRange("Document No.", pCustLEntry."Document No.");
        rGLEntry.SetRange("Posting Date", pCustLEntry."Posting Date");
        rGLEntry.SetRange("Gen. Posting Type", rGLEntry."Gen. Posting Type"::Sale);
        if rGLEntry.FindFirst then begin
            rVATPostingSetup.Get(rGLEntry."VAT Bus. Posting Group", rGLEntry."VAT Prod. Posting Group");
            exit(rVATPostingSetup."VAT %");
        end;
        exit(0);
    end;

    local procedure GetNextExportNo()
    var
        ExportLine: Record "HISExport KWP";
    begin
        if ExportLine.FindLast then
            ExportNo := ExportLine."Export No." + 1
        else
            ExportNo := 1;
    end;

    local procedure GetDocNoForPayment(pEntryNo: Integer; pCustNo: Code[20]): Code[20]
    var
        DetailedCustLedgEntry: Record "Detailed Cust. Ledg. Entry";
        CustLEntry: Record "Cust. Ledger Entry";
    begin
        exit(FindApplnEntriesDtldtLedgEntry("Cust. Ledger Entry"));
    end;

    local procedure FindApplnEntriesDtldtLedgEntry(pCustLEntry: Record "Cust. Ledger Entry"): Code[20]
    var
        DtldCustLedgEntry1: Record "Detailed Cust. Ledg. Entry";
        DtldCustLedgEntry2: Record "Detailed Cust. Ledg. Entry";
    begin
        DtldCustLedgEntry1.SetCurrentKey("Cust. Ledger Entry No.");
        DtldCustLedgEntry1.SetRange("Cust. Ledger Entry No.", pCustLEntry."Entry No.");
        DtldCustLedgEntry1.SetRange(Unapplied, false);
        if DtldCustLedgEntry1.Find('-') then
            repeat
                if DtldCustLedgEntry1."Cust. Ledger Entry No." =
                   DtldCustLedgEntry1."Applied Cust. Ledger Entry No."
                then begin
                    DtldCustLedgEntry2.Reset;
                    DtldCustLedgEntry2.SetCurrentKey("Applied Cust. Ledger Entry No.", "Entry Type");
                    DtldCustLedgEntry2.SetRange(
                      "Applied Cust. Ledger Entry No.", DtldCustLedgEntry1."Applied Cust. Ledger Entry No.");
                    DtldCustLedgEntry2.SetRange("Entry Type", DtldCustLedgEntry2."Entry Type"::Application);
                    DtldCustLedgEntry2.SetRange(Unapplied, false);
                    if DtldCustLedgEntry2.Find('-') then
                        repeat
                            if DtldCustLedgEntry2."Cust. Ledger Entry No." <>
                               DtldCustLedgEntry2."Applied Cust. Ledger Entry No."
                            then begin
                                pCustLEntry.SetCurrentKey("Entry No.");
                                pCustLEntry.SetRange("Entry No.", DtldCustLedgEntry2."Cust. Ledger Entry No.");
                                if pCustLEntry.Find('-') then
                                    exit(pCustLEntry."Document No.");
                            end;
                        until DtldCustLedgEntry2.Next = 0;
                end else begin
                    pCustLEntry.SetCurrentKey("Entry No.");
                    pCustLEntry.SetRange("Entry No.", DtldCustLedgEntry1."Applied Cust. Ledger Entry No.");
                    if pCustLEntry.Find('-') then
                        exit(pCustLEntry."Document No.");
                end;
            until DtldCustLedgEntry1.Next = 0;
    end;

    local procedure CheckAlreadyExported(pEntryNo: Integer): Boolean
    var
        rExpKWP: Record "HISExport KWP";
        bFound: Boolean;
    begin
        rExpKWP.SetCurrentKey("Ledger Entry No.");
        rExpKWP.SetRange("Ledger Entry No.", pEntryNo);
        rExpKWP.SetRange(Exported, true);
        bFound := false;
        if rExpKWP.FindFirst then begin
            bFound := true;
            if DoNotAskAgain = false then begin
                if Confirm(Text001, true, pEntryNo) then
                    SkipAlreadyExported := true;
                DoNotAskAgain := true;
            end;
        end;
        exit(bFound);
    end;

    local procedure CheckOpenInvoice(pInvNo: Code[20]): Boolean
    var
        CustLEntry: Record "Cust. Ledger Entry";
    begin
        CustLEntry.SetCurrentKey("Document No.");
        CustLEntry.SetRange("Document Type", CustLEntry."Document Type"::Invoice);
        CustLEntry.SetRange("Document No.", pInvNo);
        if CustLEntry.FindFirst then
            exit(CustLEntry.Open);
        exit(false);
    end;
}

