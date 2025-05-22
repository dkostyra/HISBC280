report 50111 "Abgleich Rueckstellungen Neu"
{
    ApplicationArea = All;
    Caption = 'Abgleich Rueckstellungen Neu';
    DefaultLayout = RDLC;
    RDLCLayout = './AbgleichRueckstellungenNeu.rdlc';
    UsageCategory = None;

    dataset
    {
        dataitem(Job; Job)
        {
            RequestFilterFields = "No.", "HISFinal Invoice Created", "HISPostings Allowed Until";
            column(ActAmtAN; ActAmtAN) { }
            column(ActAmtEK; ActAmtEK) { }
            column(DeActAmtAN; DeActAmtAN) { }
            column(DeActAmtEK; DeActAmtEK) { }
            column(DiffAN; DiffAN) { }
            column(DiffEK; DiffEK) { }
            column(GLAN; GLAN) { }
            column(GLEK; GLEK) { }
            column(GlobalActAmt; GlobalActAmt) { }
            column(GlobalDeActAmt; GlobalDeActAmt) { }
            column(IntCodeAN; IntCodeAN) { }
            column(IntCodeEK; IntCodeEK) { }
            column(Job_Description; Job.Description) { }
            column(Job_Description_2; Job."Description 2") { }
            column(Job_FinalInv; Job."HISFinal Invoice Created") { }
            column(Job_No; Job."No.") { }
            column(JobFilterText; JobFilter) { }
            column(PLine_Total; TotalLineAmt) { }
            column(SumPLineAmt; SumPLineAmt) { }
            column(SumResAmt; SumResAmt) { }
            column(TotalActAmtAN; TotalActAmtAn) { }
            column(TotalActAmtEK; TotalActAmtEK) { }
            column(TotalAmt; TotalAmt) { }
            column(TotalDeactAmtAN; TotalDeactAmtAN) { }
            column(TotalDeactAmtEK; TotalDeactAmtEK) { }
            column(TotalDiff; TotalDiff) { }
            column(TotalDiffAN; TotalDiffAN) { }
            column(TotalDiffEK; TotalDiffEK) { }
            column(TotalResAmt; TotalResAmt) { }
            dataitem("G/L Integration Code"; "KVSPSAG/L Integration Code")
            {
                trigger OnPreDataItem()
                begin
                    //"G/L Integration Code".SetFilter(Code, '%1|%2', IntCodeAN, IntCodeEK);
                end;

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
            }
            dataitem("Purchase Line"; "Purchase Line")
            {
                DataItemTableView = sorting("Document Type", "Document No.", "Line No.")
                                    order(ascending)
                                    where("Amt. Rcd. Not Invoiced" = filter(<> 0),
                                          "Document Type" = const(Order));

                column(PHeader_DcoDate; DocDate) { }
                column(PLine_Amount; "Purchase Line"."A. Rcd. Not Inv. Ex. VAT (LCY)") { }
                column(PLine_Descr; "Purchase Line".Description) { }
                column(PLine_DocNo; "Purchase Line"."Document No.") { }
                column(PLine_JobNo; "Purchase Line"."Job No.") { }

                trigger OnPreDataItem()
                begin
                    //if "G/L Integration Code".Code = IntCodeAN then
                    //    CurrReport.Break();
                    "Purchase Line".SetRange("Job No.", Job."No.");
                end;

                trigger OnAfterGetRecord()
                var
                    PurchHeader: Record "Purchase Header";
                begin
                    //if "G/L Integration Code".Code = IntCodeAN then
                    //    CurrReport.Skip();
                    PurchHeader.Get("Purchase Line"."Document Type", "Purchase Line"."Document No.");
                    DocDate := PurchHeader."Document Date";
                end;
            }
            dataitem("Job Ledger Entry"; "Job Ledger Entry")
            {
                DataItemTableView = sorting("Job No.", "Job Task No.", "Entry Type", "Posting Date")
                                    where(Type = const(Resource),
                                          "Entry Type" = const(Usage),
                                          KVSPSAPostPurchInvLedgEntry = const(0),
                                          "Document No." = const());

                // ToDo
                //column(JobEntry_Amount; "Job Ledger Entry"."Total Cost (LCY)" - "Job Ledger Entry"."Overhead Level 1 (LCY)") { }
                column(JobEntry_Amount; "Job Ledger Entry"."Total Cost (LCY)" - JobLedgerEntryAdd.OverheadLevel1LCY) { }
                column(JobEntry_Description; "Job Ledger Entry".Description) { }
                column(JobEntry_EntryNo; "Job Ledger Entry"."Entry No.") { }
                column(JobEntry_JobNo; "Job Ledger Entry"."Job No.") { }
                column(JobEntry_No; "Job Ledger Entry"."No.") { }
                column(JobEntry_PostingDate; "Job Ledger Entry"."Posting Date") { }
                //ToDo: Removed
                //column(JobEntry_ToDoNo; "Job Ledger Entry"."To-Do No.") { }
                column(JobEntry_ToDoNo; "Job Ledger Entry"."KVSPSATo-Do No.19") { }
                column(JobEntry_Type; "Job Ledger Entry".Type) { }

                trigger OnPreDataItem()
                begin
                    "Job Ledger Entry".SetRange("Job No.", Job."No.");
                    //IF "G/L Integration Code".Code = IntCodeEK THEN
                    //  CurrReport.BREAK;
                end;

                trigger OnAfterGetRecord()
                var
                    rResource: Record Resource;
                begin
                    rResource.Get("Job Ledger Entry"."No.");

                    if not rResource."KVSPSAUse Purch. Inv. Ledger" then
                        CurrReport.Skip();

                    "Job Ledger Entry".GetAdditionEntry(JobLedgerEntryAdd);
                end;
            }

            trigger OnPreDataItem()
            begin
                JobFilter := Job.GetFilters();
                JobDateFilter := Job.GetFilter("Posting Date Filter");
            end;

            trigger OnAfterGetRecord()
            begin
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
        }
    }

    labels { }

    trigger OnInitReport()
    begin
        IntCodeAN := 'RSTANÜ';
        IntCodeEK := 'RSTAUSEK';
    end;

    var
        JobLedgerEntryAdd: Record HISJobLedgerEntryAdd;
        GLAN: Code[20];
        GLEK: Code[20];
        IntCodeAN: Code[20];
        IntCodeEK: Code[20];
        DocDate: Date;
        ActAmtAN: Decimal;
        ActAmtEK: Decimal;
        DeActAmtAN: Decimal;
        DeActAmtEK: Decimal;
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
        JobDateFilter: Text;
        JobFilter: Text;

    local procedure CalcAmtRcpt(JobNo: Code[20]): Decimal
    var
        PurchHeader: Record "Purchase Header";
        PurchLine: Record "Purchase Line";
    begin
        TotalLineAmt := 0;
        PurchLine.SetRange("Job No.", JobNo);
        PurchLine.SetFilter("A. Rcd. Not Inv. Ex. VAT (LCY)", '<>0');

        //PurchLine.SETFILTER("Qty. Received (Base)",'>0');
        if PurchLine.FindSet() then
            repeat
                PurchHeader.Reset();
                PurchHeader.SetRange("Document Type", PurchLine."Document Type");
                PurchHeader.SetRange("No.", PurchLine."Document No.");
                PurchHeader.SetFilter("Posting Date", JobDateFilter);
                if not PurchHeader.IsEmpty then
                    TotalLineAmt += PurchLine."A. Rcd. Not Inv. Ex. VAT (LCY)"
            until PurchLine.Next() = 0;
        exit(TotalLineAmt);
    end;

    local procedure CalcAmtResource(JobNo: Code[20]): Decimal
    var
        rJobLedgerEntryAdd: Record HISJobLedgerEntryAdd;
        JobLEntry: Record "Job Ledger Entry";
        rRes: Record Resource;
    begin
        JobLEntry.SetRange("Job No.", JobNo);
        JobLEntry.SetRange(Type, JobLEntry.Type::Resource);
        JobLEntry.SetFilter("Document No.", '%1', '');
        JobLEntry.SetRange(JobLEntry.KVSPSAPostPurchInvLedgEntry, 0);
        JobLEntry.SetFilter("Posting Date", JobDateFilter);
        if JobLEntry.FindSet() then
            repeat
                JobLEntry.GetAdditionEntry(rJobLedgerEntryAdd);
                rRes.Get(JobLEntry."No.");
                if rRes."KVSPSAUse Purch. Inv. Ledger" then
                    TotalResAmt += JobLEntry."Total Cost (LCY)" - rJobLedgerEntryAdd.OverheadLevel1LCY;

                if rRes."KVSPSAUse Purch. Inv. Ledger" then
                    TotalResAmt += JobLEntry."Total Cost (LCY)" - rJobLedgerEntryAdd.OverheadLevel1LCY;
            until JobLEntry.Next() = 0;
    end;

    local procedure CalcTotalDiff(JobNo: Code[20]; IntCode: Code[20]; var ActAmt: Decimal; var DeActAmt: Decimal): Decimal
    var
        GLIntegration: Record "KVSPSAG/L Integration Code";
        JobEvalEntry: Record "KVSPSAJob Evaluation Entry";
    begin
        if NextEntryNo = 0 then
            NextEntryNo := 1;
        GLIntegration.SetRange("Eval. After Closing Invoice", true);
        if GLIntegration.FindSet() then
            repeat
                JobEvalEntry.Reset();
                JobEvalEntry.SetRange("Job No.", JobNo);
                JobEvalEntry.SetRange("G/L Integration", GLIntegration.Code);
                JobEvalEntry.SetRange("Evaluation Type", JobEvalEntry."Evaluation Type"::Activation);
                JobEvalEntry.SetFilter("Posting Date", JobDateFilter);
                if JobEvalEntry.FindSet() then
                    repeat
                        ActAmt += JobEvalEntry."Post. Evaluation Amount";
                    until JobEvalEntry.Next() = 0;

                JobEvalEntry.Reset();
                JobEvalEntry.SetRange("Job No.", JobNo);
                JobEvalEntry.SetRange("G/L Integration", GLIntegration.Code);
                JobEvalEntry.SetRange("Evaluation Type", JobEvalEntry."Evaluation Type"::Deactivation);
                JobEvalEntry.SetFilter("Posting Date", JobDateFilter);
                if JobEvalEntry.FindSet() then
                    repeat
                        DeActAmt += JobEvalEntry."Post. Evaluation Amount";
                    until JobEvalEntry.Next() = 0;
            until GLIntegration.Next() = 0;
        exit(ActAmt - DeActAmt);
    end;
}