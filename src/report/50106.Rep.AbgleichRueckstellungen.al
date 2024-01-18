report 50106 "HISAbgleich Rueckstellungen"
{
    DefaultLayout = RDLC;
    RDLCLayout = './src/layout/AbgleichRueckstellungen.rdlc';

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
            column(JobFilterText; JobFilter)
            {
            }
            dataitem("Purchase Line"; "Purchase Line")
            {
                DataItemLink = "Job No." = FIELD ("No.");
                DataItemTableView = SORTING ("Document Type", "Document No.", "Line No.") ORDER(Ascending) WHERE ("Amt. Rcd. Not Invoiced" = FILTER (<> 0), "Document Type" = CONST (Order));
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
                column(PLine_Total; TotalLineAmt)
                {
                }

                trigger OnAfterGetRecord()
                var
                    PurchHeader: Record "Purchase Header";
                begin
                    PurchHeader.Get("Purchase Line"."Document Type", "Purchase Line"."Document No.");
                    DocDate := PurchHeader."Document Date";
                end;
            }
            dataitem("Job Ledger Entry"; "Job Ledger Entry")
            {
                DataItemLink = "Job No." = FIELD ("No.");
                DataItemTableView = SORTING ("Job No.", "Job Task No.", "Entry Type", "Posting Date") WHERE (Type = CONST (Resource), "Entry Type" = CONST (Usage), "Post. Purch. Inv. Ledg. Entry" = CONST (0));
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
                column(JobEntry_Amount; "Job Ledger Entry"."Total Cost (LCY)")
                {
                }
                column(TotalResAmt; TotalResAmt)
                {
                }

                trigger OnAfterGetRecord()
                var
                    rResource: Record Resource;
                begin
                    rResource.Get("Job Ledger Entry"."No.");
                    //IF rResource.Type <> rResource.Type::Extern THEN
                    //  CurrReport.SKIP;
                    if not rResource."Use Purch. Inv. Ledger" then
                        CurrReport.Skip;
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
                TotalDiff := CalcTotalDiff(Job."No.", GlobalActAmt, GlobalDeActAmt);
                CalcAmtRcpt(Job."No.");
                CalcAmtResource(Job."No.");
                if (TotalDiff = 0) and (TotalLineAmt = 0) and (TotalResAmt = 0) then
                    CurrReport.Skip;
                TotalAmt := TotalLineAmt + TotalResAmt;
                MatchBuffer.SetRange("Document No.", Job."No.");
                //IF MatchBuffer.FINDFIRST THEN REPEAT
                //  MESSAGE('Kto %1 Amt %2 Int %3',MatchBuffer."Account No.",MatchBuffer."Remaining Amount",MatchBuffer."Bal. Account No.");
                //UNTIL MatchBuffer.NEXT = 0;
            end;

            trigger OnPreDataItem()
            begin
                JobFilter := Job.GetFilters;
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

    var
        GlobalActAmt: Decimal;
        GlobalDeActAmt: Decimal;
        DiffAmt: Decimal;
        TotalDiff: Decimal;
        TotalLineAmt: Decimal;
        TotalResAmt: Decimal;
        TotalAmt: Decimal;
        DocDate: Date;
        GLAccountNo: Code[20];
        MatchBuffer: Record "Ledger Entry Matching Buffer" temporary;
        NextEntryNo: Integer;
        JobFilter: Text[250];

    local procedure CalcTotalDiff(JobNo: Code[20]; var ActAmt: Decimal; var DeActAmt: Decimal): Decimal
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
                    if ActAmt <> 0 then begin
                        MatchBuffer.Init;
                        MatchBuffer."Entry No." := NextEntryNo;
                        NextEntryNo += 1;
                        MatchBuffer."Bal. Account No." := GLIntegration.Code;
                        MatchBuffer."Account Type" := 0;
                        MatchBuffer."Document No." := JobNo;
                        if ActAmt > 0 then
                            MatchBuffer."Account No." := GLIntegration."Debit Account Activation"
                        else
                            MatchBuffer."Account No." := GLIntegration."Credit Account Activation";
                        MatchBuffer."Remaining Amount" := ActAmt;
                        MatchBuffer.Insert;
                    end;
                end;

                JobEvalEntry.Reset;
                JobEvalEntry.SetRange("Job No.", JobNo);
                JobEvalEntry.SetRange("G/L Integration", GLIntegration.Code);
                JobEvalEntry.SetRange("Evaluation Type", JobEvalEntry."Evaluation Type"::Deactivation);
                if JobEvalEntry.FindSet then begin
                    repeat
                        DeActAmt += JobEvalEntry."Post. Evaluation Amount";
                    until JobEvalEntry.Next = 0;
                    if DeActAmt <> 0 then begin
                        MatchBuffer.Init;
                        MatchBuffer."Entry No." := NextEntryNo;
                        NextEntryNo += 1;
                        MatchBuffer."Bal. Account No." := GLIntegration.Code;
                        MatchBuffer."Account Type" := 1;
                        MatchBuffer."Document No." := JobNo;
                        if DeActAmt > 0 then
                            MatchBuffer."Account No." := GLIntegration."Debit Account Deactivation"
                        else
                            MatchBuffer."Account No." := GLIntegration."Credit Account Deactivation";
                        MatchBuffer."Remaining Amount" := DeActAmt;
                        MatchBuffer.Insert;
                    end;
                end;
            until GLIntegration.Next = 0;
        if ActAmt - DeActAmt = 0 then begin
            MatchBuffer.SetRange("Document No.", JobNo);
            MatchBuffer.DeleteAll;
            MatchBuffer.SetRange("Document No.");
        end;
        exit(ActAmt - DeActAmt);
    end;

    local procedure CalcAmtRcpt(JobNo: Code[20]): Decimal
    var
        PurchLine: Record "Purchase Line";
    begin
        TotalLineAmt := 0;
        PurchLine.SetRange("Job No.", JobNo);
        PurchLine.SetFilter("Amt. Rcd. Not Invoiced (LCY)", '<>0');
        PurchLine.SetFilter("Qty. Received (Base)", '>0');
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
        //JobLEntry.SETFILTER("Document No.",'%1','');
        JobLEntry.SetRange(JobLEntry."Post. Purch. Inv. Ledg. Entry", 0);
        if JobLEntry.FindSet then
            repeat
                rRes.Get(JobLEntry."No.");
                if rRes."Use Purch. Inv. Ledger" then
                    TotalResAmt += JobLEntry."Total Cost (LCY)" - JobLEntry."Overhead Level 1 (LCY)";
            until JobLEntry.Next = 0;
    end;
}

