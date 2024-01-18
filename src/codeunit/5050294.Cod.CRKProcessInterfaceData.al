codeunit 5050294 "HISCRK Process Interface Data"
{
    // Default codeunit for processing account import interface records

    Permissions = TableData "CRK Account Import Entry" = ri;
    TableNo = "CRK Account Import Interface";

    trigger OnRun()
    begin
        SetProcessStatusToError(Rec);
        ProcessRecords(Rec);
    end;

    var
        ProcessImportInterfaceDataTxt: Label 'Process %1 records from import interface';
        AccountsCreatedTxt: Label '%1 accounts created';
        ImportHooks: Codeunit "CRK Import Hooks";
        AccountStateNotEntryErr: Label '"%1" in Account "%2" must be "%3". Data cannot be processed.';

    local procedure SetProcessStatusToError(var pAccountImportInterface: Record "CRK Account Import Interface")
    var
        lAccountImportInterface: Record "CRK Account Import Interface";
    begin
        pAccountImportInterface.SetCurrentKey("Entry Type", "Account No.");
        pAccountImportInterface.SetRange("Entry Type", pAccountImportInterface."Entry Type"::Account);
        if pAccountImportInterface.FindSet() then
            repeat
                lAccountImportInterface.SetRange("Account No.", pAccountImportInterface."Account No.");
                if lAccountImportInterface.FindSet() then
                    repeat
                        lAccountImportInterface.ProcessingStatus := lAccountImportInterface.ProcessingStatus::"process error";
                        lAccountImportInterface.Modify();
                    until lAccountImportInterface.Next() = 0;
            until pAccountImportInterface.Next() = 0;
        Commit();
    end;

    local procedure ProcessRecords(var pAccountImportInterface: Record "CRK Account Import Interface")
    var
        lActivityEntry: Record "CRK Activity Entry";
        lNoOfRecsProcessed: Integer;
        lNoOfAccounts: Integer;
    begin
        lActivityEntry."Entry No." := lActivityEntry.NewActivityEntry(lActivityEntry."Source Type"::Codeunit, 5050294, StrSubstNo(ProcessImportInterfaceDataTxt, pAccountImportInterface.Count()));

        lNoOfAccounts := 0;
        lNoOfRecsProcessed := 0;
        pAccountImportInterface.SetCurrentKey("Entry Type", "Account No.");
        pAccountImportInterface.SetRange("Entry Type", pAccountImportInterface."Entry Type"::Account);
        if pAccountImportInterface.FindSet() then
            repeat
                lNoOfRecsProcessed += ProcessAccount(pAccountImportInterface."Account No.");
                lNoOfRecsProcessed += ProcessPartAccount(pAccountImportInterface."Account No.");
                lNoOfRecsProcessed += ProcessPartAccountLine(pAccountImportInterface."Account No.");
                MoveToHistory(pAccountImportInterface."Account No.");
                lNoOfAccounts += 1;
            until pAccountImportInterface.Next() = 0;

        lActivityEntry.UpdateActivityEntry(lActivityEntry."Entry No.", StrSubstNo(AccountsCreatedTxt, lNoOfAccounts), lNoOfRecsProcessed);
        Message(AccountsCreatedTxt, lNoOfAccounts);
    end;

    local procedure ProcessAccount(pAccountNo: Code[20]) rNoOfRecs: Integer
    var
        lAccountImportInterface: Record "CRK Account Import Interface";
        lAccount: Record "CRK Account";
        lPartAccount: Record "CRK Part Account";
    begin
        rNoOfRecs := 0;
        ImportHooks.ErrorIfPostedAccountExists(pAccountNo);

        lAccountImportInterface.SetCurrentKey("Entry Type", "Account No.");
        lAccountImportInterface.SetRange("Entry Type", lAccountImportInterface."Entry Type"::Account);
        lAccountImportInterface.SetRange("Account No.", pAccountNo);
        lAccountImportInterface.FindFirst();
        rNoOfRecs += 1;
        lAccount.Init();
        if lAccount.Get(pAccountNo) then begin
            //die ganze Abrechnung löschen könnte Lücken in der Nummernserie verursachen und damit eine gebuchte Abrechnung mit dieser Nummer verursachen.
            //Daher nur Reisen löschen.
            lPartAccount.SetRange("Account No.", lAccount."No.");
            lPartAccount.DeleteAll(true);
        end;
        FillAccountHeader(lAccountImportInterface, lAccount);
        if not lAccount.Insert(true) then
            lAccount.Modify(true);
    end;

    local procedure ProcessPartAccount(pAccountNo: Code[20]) rNoOfRecs: Integer
    var
        lAccountImportInterface: Record "CRK Account Import Interface";
        lPartAccount: Record "CRK Part Account";
    begin
        rNoOfRecs := 0;
        lAccountImportInterface.SetCurrentKey("Entry Type", "Account No.");
        lAccountImportInterface.SetRange("Entry Type", lAccountImportInterface."Entry Type"::"Part Account");
        lAccountImportInterface.SetRange("Account No.", pAccountNo);
        if lAccountImportInterface.FindSet() then
            repeat
                rNoOfRecs += 1;
                lPartAccount.Init();
                lPartAccount.Validate("Account No.", lAccountImportInterface."Account No.");
                lPartAccount."Part Account No." := 0;
                lPartAccount.Insert(true);
                FillPartAccount(lAccountImportInterface, lPartAccount);
                lPartAccount.Modify(true);
            until lAccountImportInterface.Next = 0;
    end;

    local procedure ProcessPartAccountLine(pAccountNo: Code[20]) rNoOfRecs: Integer
    var
        lAccountImportInterface: Record "CRK Account Import Interface";
        lPartAccount: Record "CRK Part Account";
        lPartAccountLine: Record "CRK Part Account Line";
    begin
        rNoOfRecs := 0;
        lAccountImportInterface.SetCurrentKey("Entry Type", "Account No.");
        lAccountImportInterface.SetRange("Entry Type", lAccountImportInterface."Entry Type"::"Part Account Line");
        lAccountImportInterface.SetRange("Account No.", pAccountNo);
        if lAccountImportInterface.FindSet() then
            repeat
                //zum Beleg passende Reise suchen...
                lPartAccount.SetRange("Account No.", lAccountImportInterface."Account No.");
                lPartAccount.SetRange("Travel No.", lAccountImportInterface."Travel No.");
                lPartAccount.FindFirst();

                //Beleg eintragen...
                rNoOfRecs += 1;
                lPartAccountLine.Init();
                lPartAccountLine."Account No." := lPartAccount."Account No.";
                lPartAccountLine."Part Account No." := lPartAccount."Part Account No.";
                lPartAccountLine."Line No." := 0;
                lPartAccountLine.Insert(true);
                FillPartAccountLine(lAccountImportInterface, lPartAccountLine);
                lPartAccountLine.Modify(true);
            until lAccountImportInterface.Next = 0;
    end;

    local procedure MoveToHistory(pAccountNo: Code[20])
    var
        lAccountImportInterface: Record "CRK Account Import Interface";
        lAccountImportEntry: Record "CRK Account Import Entry";
    begin
        lAccountImportInterface.SetCurrentKey("Entry Type", "Account No.");
        lAccountImportInterface.SetRange("Account No.", pAccountNo);
        if lAccountImportInterface.FindSet() then
            repeat
                lAccountImportEntry.TransferFields(lAccountImportInterface);
                lAccountImportEntry.ProcessingStatus := lAccountImportEntry.ProcessingStatus::processed;
                lAccountImportEntry.Insert(true);

                lAccountImportInterface.Delete();
            until lAccountImportInterface.Next() = 0;
    end;

    local procedure FillAccountHeader(pAccountImportInterface: Record "CRK Account Import Interface"; var pAccount: Record "CRK Account")
    begin
        ErrorIfAccountStatusNotEntry(pAccount."No.");
        pAccountImportInterface.TestField("Account No.");
        pAccountImportInterface.TestField("Employee No.");
        pAccountImportInterface.TestField("Account Date");
        pAccountImportInterface.TestField("Posting Date");
        pAccountImportInterface.TestField("Pay Date");

        pAccount.Validate("No.", pAccountImportInterface."Account No.");
        pAccount.Validate("Employee-No.", pAccountImportInterface."Employee No.");
        pAccount.Validate("Account Date", pAccountImportInterface."Account Date");
        pAccount.Validate("Posting Date", pAccountImportInterface."Posting Date");
        pAccount.Validate("Pay Date", pAccountImportInterface."Pay Date");
        pAccount.Validate("External Document-No.", pAccountImportInterface."External Document No.");
        pAccount.Validate(Description, pAccountImportInterface."Account Postdescription");
        if pAccountImportInterface."Global Dimension 1 Code" <> '' then
            pAccount.Validate("Shortcut Dimension 1 Code", pAccountImportInterface."Global Dimension 1 Code");
        if pAccountImportInterface."Global Dimension 2 Code" <> '' then
            pAccount.Validate("Shortcut Dimension 2 Code", pAccountImportInterface."Global Dimension 2 Code");
        if pAccountImportInterface."Job No." <> '' then
            pAccount.Validate("Job No./ Customer", pAccountImportInterface."Job No.");
        if pAccountImportInterface."Job Task" <> '' then
            pAccount.Validate("Job Task", pAccountImportInterface."Job Task");
    end;

    local procedure FillPartAccount(pAccountImportInterface: Record "CRK Account Import Interface"; var pPartAccount: Record "CRK Part Account")
    begin
        ErrorIfAccountStatusNotEntry(pPartAccount."Account No.");
        pAccountImportInterface.TestField("Account No.");
        pAccountImportInterface.TestField("Travel No.");

        pPartAccount.Validate("Travel No.", pAccountImportInterface."Travel No.");
        if pAccountImportInterface."Travel-Type" <> '' then
            pPartAccount.Validate("Travel-Type", pAccountImportInterface."Travel-Type");
        if pAccountImportInterface."Country Code" <> '' then
            pPartAccount.Validate("Country Code", pAccountImportInterface."Country Code");
        if pAccountImportInterface."Expenses Group" <> '' then
            pPartAccount.Validate("Expenses Group", pAccountImportInterface."Expenses Group");
        pPartAccount.Validate("Departure-Place", pAccountImportInterface."Departure-Place");
        pPartAccount.Validate(Destination, pAccountImportInterface.Destination);
        pPartAccount.Validate("Travel-Purpose", pAccountImportInterface."Travel-Purpose");
        if pAccountImportInterface."Departure Date" <> 0D then
            pPartAccount.Validate("Departure Date", pAccountImportInterface."Departure Date");
        if pAccountImportInterface."Departure Time" <> 0T then
            pPartAccount.Validate("Departure Time", pAccountImportInterface."Departure Time");
        if pAccountImportInterface."Arrival Date" <> 0D then
            pPartAccount.Validate("Arrival Date", pAccountImportInterface."Arrival Date");
        if pAccountImportInterface."Arrival Time" <> 0T then
            pPartAccount.Validate("Arrival Time", pAccountImportInterface."Arrival Time");
        if pAccountImportInterface.Kilometers <> 0 then
            pPartAccount.Validate(Kilometers, pAccountImportInterface.Kilometers);
        if pAccountImportInterface."Global Dimension 1 Code" <> '' then
            pPartAccount.Validate("Shortcut Dimension 1 Code", pAccountImportInterface."Global Dimension 1 Code");
        if pAccountImportInterface."Global Dimension 2 Code" <> '' then
            pPartAccount.Validate("Shortcut Dimension 2 Code", pAccountImportInterface."Global Dimension 2 Code");
        if pAccountImportInterface."Job No." <> '' then
            pPartAccount.Validate("Job No./Customer", pAccountImportInterface."Job No.");
        if pAccountImportInterface."Job Task" <> '' then
            pPartAccount.Validate("Job Task Code", pAccountImportInterface."Job Task");
    end;

    local procedure FillPartAccountLine(pAccountImportInterface: Record "CRK Account Import Interface"; var pPartAccountLine: Record "CRK Part Account Line")
    begin
        ErrorIfAccountStatusNotEntry(pPartAccountLine."Account No.");
        pAccountImportInterface.TestField("Account No.");
        pAccountImportInterface.TestField("Travel No.");
        pAccountImportInterface.TestField("Document Date");
        pAccountImportInterface.TestField("Voucher Type");
        pAccountImportInterface.TestField(Quantity);

        pPartAccountLine.Validate(Date, pAccountImportInterface."Document Date");
        pPartAccountLine.Validate("Voucher Type", pAccountImportInterface."Voucher Type");
        if pAccountImportInterface."Voucher Postdescription" <> '' then
            pPartAccountLine.Validate(Description, pAccountImportInterface."Voucher Postdescription");
        pPartAccountLine."Paid By" := pAccountImportInterface."Paid By";
        if pAccountImportInterface."Currency Code" <> '' then
            pPartAccountLine.Validate("Currency Code", pAccountImportInterface."Currency Code");
        pPartAccountLine."Currency Factor" := 1;
        if pAccountImportInterface."Currency Factor" <> 0 then
            pPartAccountLine.Validate("Currency Factor", pAccountImportInterface."Currency Factor");
        pPartAccountLine.Validate(Quantity, pAccountImportInterface.Quantity);
        pPartAccountLine.Validate(Amount, pAccountImportInterface.Amount);
        if pAccountImportInterface."VAT %" <> 0 then
            pPartAccountLine.Validate("VAT %", pAccountImportInterface."VAT %");
        pPartAccountLine.Validate("VAT Amount", pAccountImportInterface."VAT Amount");
        if pAccountImportInterface."Global Dimension 1 Code" <> '' then
            pPartAccountLine.Validate("Shortcut Dimension 1 Code", pAccountImportInterface."Global Dimension 1 Code");
        if pAccountImportInterface."Global Dimension 2 Code" <> '' then
            pPartAccountLine.Validate("Shortcut Dimension 2 Code", pAccountImportInterface."Global Dimension 2 Code");
        if pAccountImportInterface."Job No." <> '' then
            pPartAccountLine.Validate("Job No./Customer", pAccountImportInterface."Job No.");
        if pAccountImportInterface."Job Task" <> '' then
            pPartAccountLine.Validate("Job Task Code", pAccountImportInterface."Job Task");
    end;

    local procedure ErrorIfAccountStatusNotEntry(pAccountNo: Code[20])
    var
        lAccount: Record "CRK Account";
    begin
        if not lAccount.Get(pAccountNo) then
            exit;

        if lAccount."Account State" <> lAccount."Account State"::Entry then
            Error(AccountStateNotEntryErr, lAccount.FieldCaption("Account State"), pAccountNo, lAccount."Account State"::Entry);
    end;
}

