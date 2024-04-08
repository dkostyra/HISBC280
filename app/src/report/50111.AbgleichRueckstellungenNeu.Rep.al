report 50111 "Abgleich Rueckstellungen Neu"
{
    ApplicationArea = All;
    Caption = 'Abgleich Rueckstellungen Neu';
    DefaultLayout = RDLC;
    RDLCLayout = './src/layout/AbgleichRueckstellungenNeu.rdlc';
    dataset
    {
        dataitem(Job; Job)
        {
            RequestFilterFields = "No.", "HISFinal Invoice Created", "HISPostings Allowed Until";
            column(ActAmtAN; ActAmtAN)
            {
            }
            column(ActAmtEK; ActAmtEK)
            {
            }
            column(DeActAmtAN; DeActAmtAN)
            {
            }
            column(DeActAmtEK; DeActAmtEK)
            {
            }
            column(DiffAN; DiffAN)
            {
            }
            column(DiffEK; DiffEK)
            {
            }
            column(GLAN; GLAN)
            {
            }
            column(GLEK; GLEK)
            {
            }
            column(GlobalActAmt; GlobalActAmt)
            {
            }
            column(GlobalDeActAmt; GlobalDeActAmt)
            {
            }
            column(IntCodeAN; IntCodeAN)
            {
            }
            column(IntCodeEK; IntCodeEK)
            {
            }
            column(Job_Description; Job.Description)
            {
            }
            column(Job_Description_2; Job."Description 2")
            {
            }
            column(Job_FinalInv; Job."HISFinal Invoice Created")
            {
            }
            column(Job_No; Job."No.")
            {
            }
            column(JobFilterText; JobFilter)
            {
            }
            column(PLine_Total; TotalLineAmt)
            {
            }
            column(SumPLineAmt; SumPLineAmt)
            {
            }
            column(SumResAmt; SumResAmt)
            {
            }
            column(TotalActAmtAN; TotalActAmtAn)
            {
            }
            column(TotalActAmtEK; TotalActAmtEK)
            {
            }
            column(TotalAmt; TotalAmt)
            {
            }
            column(TotalDeactAmtAN; TotalDeactAmtAN)
            {
            }
            column(TotalDeactAmtEK; TotalDeactAmtEK)
            {
            }
            column(TotalDiff; TotalDiff)
            {
            }
            column(TotalDiffAN; TotalDiffAN)
            {
            }
            column(TotalDiffEK; TotalDiffEK)
            {
            }
            column(TotalResAmt; TotalResAmt)
            {
            }
            dataitem("G/L Integration Code"; "KVSPSAG/L Integration Code")
            {
                trigger OnAfterGetRecord()
                var
                    JobEvalEntry: Record "KVSPSAJob Evaluation Entry";
                begin
                    if "G/L Integration Code".Code = IntCodeAN then begin
                        //DiffAN := CalcTotalDiff(Job."No.",IntCodeAN,GlobalActAmtAN,GlobalDeActAmtAN);
                        GLAN := "G/L Integration Code"."Credit Account Activation";
                        JobEvalEntry.Reset();
                        JobEvalEntry.SetRange("Job No.", Job."No.");
                        JobEvalEntry.SetRange("G/L Integration", "G/L Integration Code".Code);
                        JobEvalEntry.SetRange("Evaluation Type", JobEvalEntry."Evaluation Type"::Activation);
                        JobEvalEntry.SetFilter("Posting Date", JobDateFilter);
                        if JobEvalEntry.FindSet() then
                            repeat
                                ActAmtAN += JobEvalEntry."Post. Evaluation Amount";
                                TotalActAmtAn += JobEvalEntry."Post. Evaluation Amount";
                            until JobEvalEntry.Next() = 0;

                        JobEvalEntry.Reset();
                        JobEvalEntry.SetRange("Job No.", Job."No.");
                        JobEvalEntry.SetRange("G/L Integration", "G/L Integration Code".Code);
                        JobEvalEntry.SetRange("Evaluation Type", JobEvalEntry."Evaluation Type"::Deactivation);
                        JobEvalEntry.SetFilter("Posting Date", JobDateFilter);
                        if JobEvalEntry.FindSet() then
                            repeat
                                DeActAmtAN += JobEvalEntry."Post. Evaluation Amount";
                                TotalDeactAmtAN += JobEvalEntry."Post. Evaluation Amount";
                            until JobEvalEntry.Next() = 0;
                    end;
                    if "G/L Integration Code".Code = IntCodeEK then begin
                        GLEK := "G/L Integration Code"."Credit Account Activation";
                        //DiffEK := CalcTotalDiff(Job."No.",IntCodeEK,GlobalActAmtEK,GlobalDeActAmtEK);
                        JobEvalEntry.Reset();
                        JobEvalEntry.SetRange("Job No.", Job."No.");
                        JobEvalEntry.SetRange("G/L Integration", "G/L Integration Code".Code);
                        JobEvalEntry.SetRange("Evaluation Type", JobEvalEntry."Evaluation Type"::Activation);
                        JobEvalEntry.SetFilter("Posting Date", JobDateFilter);
                        if JobEvalEntry.FindSet() then
                            repeat
                                ActAmtEK += JobEvalEntry."Post. Evaluation Amount";
                                TotalActAmtEK += JobEvalEntry."Post. Evaluation Amount";
                            until JobEvalEntry.Next() = 0;

                        JobEvalEntry.Reset();
                        JobEvalEntry.SetRange("Job No.", Job."No.");
                        JobEvalEntry.SetRange("G/L Integration", "G/L Integration Code".Code);
                        JobEvalEntry.SetRange("Evaluation Type", JobEvalEntry."Evaluation Type"::Deactivation);
                        JobEvalEntry.SetFilter("Posting Date", JobDateFilter);
                        if JobEvalEntry.FindSet() then
                            repeat
                                DeActAmtEK += JobEvalEntry."Post. Evaluation Amount";
                                TotalDeactAmtEK += JobEvalEntry."Post. Evaluation Amount";
                            until JobEvalEntry.Next() = 0;
                    end;
                end;

                trigger OnPostDataItem()
                begin
                    GlobalActAmt := ActAmtAN + ActAmtEK;
                    GlobalDeActAmt := DeActAmtAN + DeActAmtEK;
                    DiffAN := ActAmtAN - DeActAmtAN;
                    DiffEK := ActAmtEK - DeActAmtEK;
                    TotalDiffAN += DiffAN;
                    TotalDiffEK += DiffEK;
                end;

                trigger OnPreDataItem()
                begin
                    //"G/L Integration Code".SETFILTER(Code,'%1|%2',IntCodeAN,IntCodeEK);
                end;
            }
            dataitem("Purchase Line"; "Purchase Line")
            {
                DataItemTableView = sorting("Document Type", "Document No.", "Line No.") order(ascending) where("Amt. Rcd. Not Invoiced" = filter(<> 0), "Document Type" = const(Order));
                column(PHeader_DcoDate; DocDate) { }
                column(PLine_Amount; "Purchase Line"."Amt. Rcd. Not Invoiced (LCY)") { }
                column(PLine_Descr; "Purchase Line".Description) { }
                column(PLine_DocNo; "Purchase Line"."Document No.") { }
                column(PLine_JobNo; "Purchase Line"."Job No.") { }

                trigger OnAfterGetRecord()
                var
                    PurchHeader: Record "Purchase Header";
                begin
                    //IF "G/L Integration Code".Code = IntCodeAN THEN
                    //  CurrReport.SKIP;
                    PurchHeader.Get("Purchase Line"."Document Type", "Purchase Line"."Document No.");
                    DocDate := PurchHeader."Document Date";
                end;

                trigger OnPreDataItem()
                begin
                    //IF "G/L Integration Code".Code = IntCodeAN THEN
                    //  CurrReport.BREAK;
                    "Purchase Line".SetRange("Job No.", Job."No.");
                end;
            }
            dataitem("Job Ledger Entry"; "Job Ledger Entry")
            {
                DataItemTableView = sorting("Job No.", "Job Task No.", "Entry Type", "Posting Date") where(Type = const(Resource), "Entry Type" = const(Usage), KVSPSAPostPurchInvLedgEntry = const(0), "Document No." = const(''));
                column(JobEntry_Amount; "Job Ledger Entry"."Total Cost (LCY)" - GlobalJobLedgerEntryAdd."Overhead Level 1 (LCY)") { }
                column(JobEntry_Description; "Job Ledger Entry".Description) { }
                column(JobEntry_EntryNo; "Job Ledger Entry"."Entry No.") { }
                column(JobEntry_JobNo; "Job Ledger Entry"."Job No.") { }
                column(JobEntry_No; "Job Ledger Entry"."No.") { }
                column(JobEntry_PostingDate; "Job Ledger Entry"."Posting Date") { }
                column(JobEntry_ToDoNo; "Job Ledger Entry"."KVSPSATo-Do No.19") { }
                column(JobEntry_Type; "Job Ledger Entry".Type) { }

                trigger OnAfterGetRecord()
                var
                    rResource: Record Resource;
                begin
                    "Job Ledger Entry".GetAdditionEntry(GlobalJobLedgerEntryAdd);

                    rResource.Get("Job Ledger Entry"."No.");
                    if not rResource."KVSPSAUse Purch. Inv. Ledger" then
                        CurrReport.Skip();
                end;

                trigger OnPreDataItem()
                begin
                    "Job Ledger Entry".SetRange("Job No.", Job."No.");
                    //IF "G/L Integration Code".Code = IntCodeEK THEN
                    //  CurrReport.BREAK;
                end;
            }

            trigger OnAfterGetRecord()
            begin
                DiffAmt := 0;
                GlobalActAmt := 0;
                GlobalDeActAmt := 0;
                TotalLineAmt := 0;
                TotalResAmt := 0;
                TotalAmt := 0;
                ActAmtAN := 0;
                DeActAmtAN := 0;
                ActAmtEK := 0;
                DeActAmtEK := 0;

                //DiffAN := CalcTotalDiff(Job."No.",IntCodeAN,GlobalActAmt,GlobalDeActAmt);
                //DiffEK := CalcTotalDiff(Job."No.",IntCodeEK,GlobalActAmt,GlobalDeActAmt);
                //TotalDiff := DiffAN + DiffEK;
                CalcAmtRcpt(Job."No.");
                CalcAmtResource(Job."No.");
                if (TotalLineAmt = 0) and (TotalResAmt = 0) then
                    CurrReport.Skip();
                TotalAmt := TotalLineAmt + TotalResAmt;
                SumPLineAmt += TotalLineAmt;
                SumResAmt += TotalResAmt;
            end;

            trigger OnPreDataItem()
            begin
                JobFilter := Job.GetFilters;
                JobDateFilter := Job.GetFilter("Posting Date Filter");
            end;
        }
    }

    labels
    {
    }

    trigger OnInitReport()
    begin
        IntCodeAN := 'RSTANÜ';
        IntCodeEK := 'RSTAUSEK';
    end;

    var
        GlobalJobLedgerEntryAdd: Record HISJobLedgerEntryAdd;
        GLAN: Code[20];
        GLEK: Code[20];
        IntCodeAN: Code[20];
        IntCodeEK: Code[20];
        DocDate: Date;
        ActAmtAN: Decimal;
        ActAmtEK: Decimal;
        DeActAmtAN: Decimal;
        DeActAmtEK: Decimal;
        DiffAmt: Decimal;
        DiffAN: Decimal;
        DiffEK: Decimal;
        GlobalActAmt: Decimal;
        GlobalDeActAmt: Decimal;
        SumPLineAmt: Decimal;
        SumResAmt: Decimal;
        TotalActAmtAn: Decimal;
        TotalActAmtEK: Decimal;
        TotalAmt: Decimal;
        TotalDeactAmtAN: Decimal;
        TotalDeactAmtEK: Decimal;
        TotalDiff: Decimal;
        TotalDiffAN: Decimal;
        TotalDiffEK: Decimal;
        TotalLineAmt: Decimal;
        TotalResAmt: Decimal;
        NextEntryNo: Integer;
        JobDateFilter: Text[30];
        JobFilter: Text[250];

    local procedure CalcTotalDiff(JobNo: Code[20]; IntCode: Code[20]; var ActAmt: Decimal; var DeActAmt: Decimal): Decimal
    var
        GLIntegration: Record "KVSPSAG/L Integration Code";
        JobEvalEntry: Record "KVSPSAJob Evaluation Entry";
    begin
        if NextEntryNo = 0 then
            NextEntryNo := 1;
        GLIntegration.SetRange(HISEvaluationafterClInvoice, true);
        if GLIntegration.FindSet() then
            repeat

                JobEvalEntry.Reset();
                JobEvalEntry.SetRange("Job No.", JobNo);
                JobEvalEntry.SetRange("G/L Integration", GLIntegration.Code);
                JobEvalEntry.SetRange("Evaluation Type", JobEvalEntry."Evaluation Type"::Activation);
                if JobEvalEntry.FindSet() then
                    repeat
                        ActAmt += JobEvalEntry."Post. Evaluation Amount";
                    until JobEvalEntry.Next() = 0;

                JobEvalEntry.Reset();
                JobEvalEntry.SetRange("Job No.", JobNo);
                JobEvalEntry.SetRange("G/L Integration", GLIntegration.Code);
                JobEvalEntry.SetRange("Evaluation Type", JobEvalEntry."Evaluation Type"::Deactivation);
                if JobEvalEntry.FindSet() then
                    repeat
                        DeActAmt += JobEvalEntry."Post. Evaluation Amount";
                    until JobEvalEntry.Next() = 0;
            until GLIntegration.Next() = 0;

        exit(ActAmt - DeActAmt);
    end;

    local procedure CalcAmtRcpt(JobNo: Code[20]): Decimal
    var
        PurchLine: Record "Purchase Line";
    begin
        TotalLineAmt := 0;
        PurchLine.SetRange("Job No.", JobNo);
        PurchLine.SetFilter("Amt. Rcd. Not Invoiced (LCY)", '<>0');
        //PurchLine.SETFILTER("Qty. Received (Base)",'>0');
        if PurchLine.FindSet() then
            repeat
                TotalLineAmt += PurchLine."Amt. Rcd. Not Invoiced (LCY)";
            until PurchLine.Next() = 0;
        exit(TotalLineAmt);
    end;

    local procedure CalcAmtResource(JobNo: Code[20]): Decimal
    var
        JobLEntry: Record "Job Ledger Entry";
        JobLedgerEntryAdd: Record HISJobLedgerEntryAdd;
        rRes: Record Resource;
    begin
        JobLEntry.SetRange("Job No.", JobNo);
        JobLEntry.SetRange(Type, JobLEntry.Type::Resource);
        JobLEntry.SetFilter("Document No.", '%1', '');
        JobLEntry.SetRange(JobLEntry.KVSPSAPostPurchInvLedgEntry, 0);
        if JobLEntry.FindSet() then
            repeat
                JobLEntry.GetAdditionEntry(JobLedgerEntryAdd);
                rRes.Get(JobLEntry."No.");
                if rRes."KVSPSAUse Purch. Inv. Ledger" then
                    TotalResAmt += JobLEntry."Total Cost (LCY)" - JobLedgerEntryAdd."Overhead Level 1 (LCY)";
            until JobLEntry.Next() = 0;
    end;
}
