report 50104 "HISCalculate CashPool"
{
    ApplicationArea = All;
    Caption = 'Calculate CashPool';
    ProcessingOnly = true;
    UsageCategory = None;
    dataset
    {
        dataitem("G/L Account"; "G/L Account")
        {
            CalcFields = "Balance at Date";
            DataItemTableView = where("Account Type" = const(Posting));
            RequestFilterFields = Name, "Date Filter";
            dataitem("G/L Account Mapping CshPool"; "HISG/L Account Mapping CshPool")
            {
                DataItemLink = "G/L Account Request" = field("No.");

                trigger OnAfterGetRecord()
                var
                    GLAcc: Record "G/L Account";
                    PostFlag: Boolean;
                    Amt: Decimal;
                    Saldo: Decimal;
                begin
                    Amt := 0;
                    if "G/L Account Mapping CshPool"."G/L Account Liability" <> '' then begin
                        GLAcc.Get("G/L Account Mapping CshPool"."G/L Account Liability");
                        GLAcc.SetFilter("Date Filter", "G/L Account".GetFilter("Date Filter"));
                        GLAcc.CalcFields("Balance at Date");
                        AmountPayables := GLAcc."Balance at Date";
                        PostFlag := (AmountReceivables > 0) and (AmountPayables < 0);
                        if (AmountReceivables <> 0) and (AmountPayables <> 0) then begin
                            Saldo := AmountReceivables + AmountPayables;
                            if (PostFlag) and (Saldo < 0) then begin
                                Amt := -AmountReceivables;
                                CreateGLJournalLine("G/L Account"."No.", GLAcc."No.", Amt);
                            end else begin
                                Amt := -AmountPayables;
                                CreateGLJournalLine(GLAcc."No.", "G/L Account"."No.", Amt);
                            end;
                        end;
                    end;
                end;
            }

            trigger OnAfterGetRecord()
            begin
                "G/L Account".CalcFields("G/L Account"."Balance at Date");
                AmountReceivables := "G/L Account"."Balance at Date";
                AmountPayables := 0;
            end;
        }
    }

    labels { }

    trigger OnPreReport()
    begin
        "G/L Account".SetFilter(Name, 'Cash Pool*');
        GLJournal.SetRange("Journal Template Name", GlobalTemplateName);
        GLJournal.SetRange("Journal Batch Name", GlobalBatchName);
        if GLJournal.FindLast() then
            NextLineNo := GLJournal."Line No." + 10000
        else
            NextLineNo := 10000;
    end;

    var
        GLJournal: Record "Gen. Journal Line";
        GlobalBatchName, GlobalTemplateName : Code[10];
        AmountReceivables, AmountPayables : Decimal;
        NextLineNo: Integer;

    internal procedure SetJnlTemplateBatch(NewTempateName: Code[10]; NewBatchName: Code[10])
    begin
        GlobalTemplateName := NewTempateName;
        GlobalBatchName := NewBatchName;
    end;

    local procedure CreateGLJournalLine(pFordKto: Code[20]; pVerbKto: Code[20]; pAmount: Decimal)
    var
        dPostDate: Date;
    begin
        GLJournal.Init();
        GLJournal."Journal Template Name" := GlobalTemplateName;
        GLJournal."Journal Batch Name" := GlobalBatchName;
        GLJournal."Line No." := NextLineNo;
        GLJournal."Document No." := 'CASHPOOL';

        dPostDate := "G/L Account".GetRangeMax("Date Filter");
        if dPostDate <> 0D then
            GLJournal."Posting Date" := dPostDate
        else
            GLJournal."Posting Date" := WorkDate();
        NextLineNo += 10000;
        GLJournal.Validate(GLJournal."Account Type", GLJournal."Account Type"::"G/L Account");
        GLJournal.Validate(GLJournal."Account No.", pFordKto);
        GLJournal.Validate(GLJournal.Amount, pAmount);
        GLJournal.Validate(GLJournal."Bal. Account Type", GLJournal."Bal. Account Type"::"G/L Account");
        GLJournal.Validate(GLJournal."Bal. Account No.", pVerbKto);
        GLJournal.Insert();
    end;
}
