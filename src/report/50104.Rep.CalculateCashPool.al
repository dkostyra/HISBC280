report 50104 "HISCalculate CashPool"
{
    ProcessingOnly = true;

    dataset
    {
        dataitem("G/L Account"; "G/L Account")
        {
            CalcFields = "Balance at Date";
            DataItemTableView = WHERE ("Account Type" = CONST (Posting));
            RequestFilterFields = Name, "Date Filter";
            dataitem("G/L Account Mapping CshPool"; "G/L Account Mapping CshPool")
            {
                DataItemLink = "G/L Account Request" = FIELD ("No.");

                trigger OnAfterGetRecord()
                var
                    GLAcc: Record "G/L Account";
                    Saldo: Decimal;
                    Amt: Decimal;
                    PostFlag: Boolean;
                begin
                    Amt := 0;
                    if "G/L Account Mapping CshPool"."G/L Account Liability" <> '' then begin
                        GLAcc.Get("G/L Account Mapping CshPool"."G/L Account Liability");
                        GLAcc.SetFilter("Date Filter", "G/L Account".GetFilter("Date Filter"));
                        GLAcc.CalcFields("Balance at Date");
                        AmtVerbindlichkeit := GLAcc."Balance at Date";
                        PostFlag := (AmtForderung > 0) and (AmtVerbindlichkeit < 0);
                        if (AmtForderung <> 0) and (AmtVerbindlichkeit <> 0) then begin
                            Saldo := AmtForderung + AmtVerbindlichkeit;
                            if (PostFlag) and (Saldo < 0) then begin
                                Amt := -AmtForderung;
                                CreateGLJournalLine("G/L Account"."No.", GLAcc."No.", Amt);
                            end else begin
                                Amt := -AmtVerbindlichkeit;
                                CreateGLJournalLine(GLAcc."No.", "G/L Account"."No.", Amt);
                            end;
                        end;
                    end;
                end;
            }

            trigger OnAfterGetRecord()
            begin
                "G/L Account".CalcFields("G/L Account"."Balance at Date");
                AmtForderung := "G/L Account"."Balance at Date";
                AmtVerbindlichkeit := 0;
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

    trigger OnPreReport()
    begin
        "G/L Account".SetFilter(Name, 'Cash Pool*');
        GLJournal.SetRange("Journal Template Name", TemlateName);
        GLJournal.SetRange("Journal Batch Name", BatchName);
        if GLJournal.FindLast then
            NextLineNo := GLJournal."Line No." + 10000
        else
            NextLineNo := 10000;
    end;

    var
        GLJournal: Record "Gen. Journal Line";
        TemlateName: Code[20];
        BatchName: Code[20];
        NextLineNo: Integer;
        AmtForderung: Decimal;
        AmtVerbindlichkeit: Decimal;

    local procedure CreateGLJournalLine(pFordKto: Code[20]; pVerbKto: Code[20]; pAmount: Decimal)
    var
        dPostDate: Date;
    begin
        with GLJournal do begin
            Init;
            "Journal Template Name" := TemlateName;
            "Journal Batch Name" := BatchName;
            "Line No." := NextLineNo;
            "Document No." := 'CASHPOOL';

            dPostDate := "G/L Account".GetRangeMax("Date Filter");
            if dPostDate <> 0D then
                "Posting Date" := dPostDate
            else
                "Posting Date" := WorkDate;
            NextLineNo += 10000;
            Validate("Account Type", "Account Type"::"G/L Account");
            Validate("Account No.", pFordKto);
            Validate(Amount, pAmount);
            Validate("Bal. Account Type", "Bal. Account Type"::"G/L Account");
            Validate("Bal. Account No.", pVerbKto);
            Insert;

        end;
    end;

    [Scope('Internal')]
    procedure SetJnlTemplateBatch(pTempateName: Code[20]; pBatchName: Code[20])
    begin
        TemlateName := pTempateName;
        BatchName := pBatchName;
    end;
}

