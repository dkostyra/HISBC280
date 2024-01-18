report 50111 "Abgleich Rueckstellungen Neu"
{
    DefaultLayout = RDLC;
    RDLCLayout = './src/layout/AbgleichRueckstellungenNeu.rdlc';

    dataset
    {
        dataitem(Job; Job)
        {
            RequestFilterFields = "No.", "Final Invoice Created", "Postings Allowed Until";
            column(Job_No; Job."No.")
            {
            }
            column(Job_Description; Job.Description)
            {
            }
            column(Job_Description_2; Job."Description 2")
            {
            }
            column(Job_FinalInv; Job."Final Invoice Created")
            {
            }
            column(TotalDiff; TotalDiff)
            {
            }
            column(GlobalActAmt; GlobalActAmt)
            {
            }
            column(GlobalDeActAmt; GlobalDeActAmt)
            {
            }
            column(TotalAmt; TotalAmt)
            {
            }
            column(IntCodeAN; IntCodeAN)
            {
            }
            column(IntCodeEK; IntCodeEK)
            {
            }
            column(JobFilterText; JobFilter)
            {
            }
            column(PLine_Total; TotalLineAmt)
            {
            }
            column(TotalResAmt; TotalResAmt)
            {
            }
            column(DiffAN; DiffAN)
            {
            }
            column(DiffEK; DiffEK)
            {
            }
            column(ActAmtAN; ActAmtAN)
            {
            }
            column(DeActAmtAN; DeActAmtAN)
            {
            }
            column(ActAmtEK; ActAmtEK)
            {
            }
            column(DeActAmtEK; DeActAmtEK)
            {
            }
            column(GLAN; GLAN)
            {
            }
            column(GLEK; GLEK)
            {
            }
            column(TotalActAmtAN; TotalActAmtAn)
            {
            }
            column(TotalDeactAmtAN; TotalDeactAmtAN)
            {
            }
            column(TotalActAmtEK; TotalActAmtEK)
            {
            }
            column(TotalDeactAmtEK; TotalDeactAmtEK)
            {
            }
            column(TotalDiffAN; TotalDiffAN)
            {
            }
            column(TotalDiffEK; TotalDiffEK)
            {
            }
            column(SumPLineAmt; SumPLineAmt)
            {
            }
            column(SumResAmt; SumResAmt)
            {
            }
            dataitem("G/L Integration Code"; "G/L Integration Code")
            {

                trigger OnAfterGetRecord()
                var
                    JobEvalEntry: Record "Job Evaluation Entry";
                begin
                    if "G/L Integration Code".Code = IntCodeAN then begin
                        //DiffAN := CalcTotalDiff(Job."No.",IntCodeAN,GlobalActAmtAN,GlobalDeActAmtAN);
                        GLAN := "G/L Integration Code"."Credit Account Activation";
                        JobEvalEntry.Reset;
                        JobEvalEntry.SetRange("Job No.", Job."No.");
                        JobEvalEntry.SetRange("G/L Integration", "G/L Integration Code".Code);
                        JobEvalEntry.SetRange("Evaluation Type", JobEvalEntry."Evaluation Type"::Activation);
                        JobEvalEntry.SetFilter("Posting Date", JobDateFilter);
                        if JobEvalEntry.FindSet then begin
                            repeat
                                ActAmtAN += JobEvalEntry."Post. Evaluation Amount";
                                TotalActAmtAn += JobEvalEntry."Post. Evaluation Amount";
                            until JobEvalEntry.Next = 0;
                        end;

                        JobEvalEntry.Reset;
                        JobEvalEntry.SetRange("Job No.", Job."No.");
                        JobEvalEntry.SetRange("G/L Integration", "G/L Integration Code".Code);
                        JobEvalEntry.SetRange("Evaluation Type", JobEvalEntry."Evaluation Type"::Deactivation);
                        JobEvalEntry.SetFilter("Posting Date", JobDateFilter);
                        if JobEvalEntry.FindSet then begin
                            repeat
                                DeActAmtAN += JobEvalEntry."Post. Evaluation Amount";
                                TotalDeactAmtAN += JobEvalEntry."Post. Evaluation Amount";
                            until JobEvalEntry.Next = 0;
                        end;
                    end;
                    if "G/L Integration Code".Code = IntCodeEK then begin
                        GLEK := "G/L Integration Code"."Credit Account Activation";
                        //DiffEK := CalcTotalDiff(Job."No.",IntCodeEK,GlobalActAmtEK,GlobalDeActAmtEK);
                        JobEvalEntry.Reset;
                        JobEvalEntry.SetRange("Job No.", Job."No.");
                        JobEvalEntry.SetRange("G/L Integration", "G/L Integration Code".Code);
                        JobEvalEntry.SetRange("Evaluation Type", JobEvalEntry."Evaluation Type"::Activation);
                        JobEvalEntry.SetFilter("Posting Date", JobDateFilter);
                        if JobEvalEntry.FindSet then begin
                            repeat
                                ActAmtEK += JobEvalEntry."Post. Evaluation Amount";
                                TotalActAmtEK += JobEvalEntry."Post. Evaluation Amount";
                            until JobEvalEntry.Next = 0;
                        end;

                        JobEvalEntry.Reset;
                        JobEvalEntry.SetRange("Job No.", Job."No.");
                        JobEvalEntry.SetRange("G/L Integration", "G/L Integration Code".Code);
                        JobEvalEntry.SetRange("Evaluation Type", JobEvalEntry."Evaluation Type"::Deactivation);
                        JobEvalEntry.SetFilter("Posting Date", JobDateFilter);
                        if JobEvalEntry.FindSet then begin
                            repeat
                                DeActAmtEK += JobEvalEntry."Post. Evaluation Amount";
                                TotalDeactAmtEK += JobEvalEntry."Post. Evaluation Amount";
                            until JobEvalEntry.Next = 0;
                        end;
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
                DataItemTableView = SORTING("Document Type", "Document No.", "Line No.") ORDER(Ascending) WHERE("Amt. Rcd. Not Invoiced" = FILTER(<> 0), "Document Type" = CONST(Order));
                column(PLine_DocNo; "Purchase Line"."Document No.")
                {
                }
                column(PLine_Amount; "Purchase Line"."Amt. Rcd. Not Invoiced (LCY)")
                {
                }
                column(PLine_Descr; "Purchase Line".Description)
                {
                }
                column(PHeader_DcoDate; DocDate)
                {
                }
                column(PLine_JobNo; "Purchase Line"."Job No.")
                {
                }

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
                DataItemTableView = SORTING("Job No.", "Job Task No.", "Entry Type", "Posting Date") WHERE(Type = CONST(Resource), "Entry Type" = CONST(Usage), "Post. Purch. Inv. Ledg. Entry" = CONST(0), "Document No." = CONST(''));
                column(JobEntry_JobNo; "Job Ledger Entry"."Job No.")
                {
                }
                column(JobEntry_EntryNo; "Job Ledger Entry"."Entry No.")
                {
                }
                column(JobEntry_PostingDate; "Job Ledger Entry"."Posting Date")
                {
                }
                column(JobEntry_ToDoNo; "Job Ledger Entry"."To-Do No.")
                {
                }
                column(JobEntry_Type; "Job Ledger Entry".Type)
                {
                }
                column(JobEntry_No; "Job Ledger Entry"."No.")
                {
                }
                column(JobEntry_Description; "Job Ledger Entry".Description)
                {
                }
                column(JobEntry_Amount; "Job Ledger Entry"."Total Cost (LCY)" - "Job Ledger Entry"."Overhead Level 1 (LCY)")
                {
                }

                trigger OnAfterGetRecord()
                var
                    rResource: Record Resource;
                begin


                    rResource.Get("Job Ledger Entry"."No.");
                    if not rResource."Use Purch. Inv. Ledger" then
                        CurrReport.Skip;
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
                    CurrReport.Skip;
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

    trigger OnInitReport()
    begin
        IntCodeAN := 'RSTANÜ';
        IntCodeEK := 'RSTAUSEK';
    end;

    var
        GlobalActAmt: Decimal;
        GlobalDeActAmt: Decimal;
        GlobalActAmtEK: Decimal;
        GlobalDeActAmtEK: Decimal;
        GlobalActAmtAN: Decimal;
        GlobalDeActAmtAN: Decimal;
        DiffAmt: Decimal;
        TotalDiff: Decimal;
        TotalLineAmt: Decimal;
        TotalResAmt: Decimal;
        TotalAmt: Decimal;
        DocDate: Date;
        GLAccountNo: Code[20];
        NextEntryNo: Integer;
        JobFilter: Text[250];
        IntCodeAN: Code[20];
        IntCodeEK: Code[20];
        DiffAN: Decimal;
        DiffEK: Decimal;
        ActAmtEK: Decimal;
        DeActAmtEK: Decimal;
        ActAmtAN: Decimal;
        DeActAmtAN: Decimal;
        GLAN: Code[20];
        GLEK: Code[20];
        TotalActAmtAn: Decimal;
        TotalDeactAmtAN: Decimal;
        TotalActAmtEK: Decimal;
        TotalDeactAmtEK: Decimal;
        TotalDiffAN: Decimal;
        TotalDiffEK: Decimal;
        SumPLineAmt: Decimal;
        SumResAmt: Decimal;
        JobDateFilter: Text[30];

    local procedure CalcTotalDiff(JobNo: Code[20]; IntCode: Code[20]; var ActAmt: Decimal; var DeActAmt: Decimal): Decimal
    var
        JobEvalEntry: Record "Job Evaluation Entry";
        GLIntegration: Record "G/L Integration Code";
        Amt: Decimal;
    begin
        if NextEntryNo = 0 then
            NextEntryNo := 1;
        GLIntegration.SetRange("Evaluation after Cl. Invoice", true);
        if GLIntegration.FindSet then
            repeat

                JobEvalEntry.Reset;
                JobEvalEntry.SetRange("Job No.", JobNo);
                JobEvalEntry.SetRange("G/L Integration", GLIntegration.Code);
                JobEvalEntry.SetRange("Evaluation Type", JobEvalEntry."Evaluation Type"::Activation);
                if JobEvalEntry.FindSet then begin
                    repeat
                        ActAmt += JobEvalEntry."Post. Evaluation Amount";
                    until JobEvalEntry.Next = 0;
                end;

                JobEvalEntry.Reset;
                JobEvalEntry.SetRange("Job No.", JobNo);
                JobEvalEntry.SetRange("G/L Integration", GLIntegration.Code);
                JobEvalEntry.SetRange("Evaluation Type", JobEvalEntry."Evaluation Type"::Deactivation);
                if JobEvalEntry.FindSet then begin
                    repeat
                        DeActAmt += JobEvalEntry."Post. Evaluation Amount";
                    until JobEvalEntry.Next = 0;
                end;

            until GLIntegration.Next = 0;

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
        if PurchLine.FindSet then
            repeat
                TotalLineAmt += PurchLine."Amt. Rcd. Not Invoiced (LCY)";
            until PurchLine.Next = 0;
        exit(TotalLineAmt);
    end;

    local procedure CalcAmtResource(JobNo: Code[20]): Decimal
    var
        JobLEntry: Record "Job Ledger Entry";
        rRes: Record Resource;
    begin
        JobLEntry.SetRange("Job No.", JobNo);
        JobLEntry.SetRange(Type, JobLEntry.Type::Resource);
        JobLEntry.SetFilter("Document No.", '%1', '');
        JobLEntry.SetRange(JobLEntry."Post. Purch. Inv. Ledg. Entry", 0);
        if JobLEntry.FindSet then
            repeat
                rRes.Get(JobLEntry."No.");
                if rRes."Use Purch. Inv. Ledger" then
                    TotalResAmt += JobLEntry."Total Cost (LCY)" - JobLEntry."Overhead Level 1 (LCY)";
            until JobLEntry.Next = 0;
    end;
}

