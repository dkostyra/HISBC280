report 50106 "HISAbgleich Rueckstellungen"
{
    ApplicationArea = All;
    Caption = 'Abgleich Rueckstellungen';
    DefaultLayout = RDLC;
    RDLCLayout = './src/layout/AbgleichRueckstellungen.rdlc';
    dataset
    {
        dataitem(Job; Job)
        {
            RequestFilterFields = "No.", "HISFinal Invoice Created", "HISPostings Allowed Until";
            column(GlobalActAmt; GlobalActAmt)
            {
            }
            column(GlobalDeActAmt; GlobalDeActAmt)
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
            column(TotalAmt; TotalAmt)
            {
            }
            column(TotalDiff; TotalDiff)
            {
            }
            dataitem("Purchase Line"; "Purchase Line")
            {
                DataItemLink = "Job No." = field("No.");
                DataItemTableView = sorting("Document Type", "Document No.", "Line No.") order(ascending) where("Amt. Rcd. Not Invoiced" = filter(<> 0), "Document Type" = const(Order));
                column(PHeader_DcoDate; DocDate) { }
                column(PLine_Amount; "Purchase Line"."Amt. Rcd. Not Invoiced (LCY)") { }
                column(PLine_Descr; "Purchase Line".Description) { }
                column(PLine_DocNo; "Purchase Line"."Document No.") { }
                column(PLine_Total; TotalLineAmt) { }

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
                DataItemLink = "Job No." = field("No.");
                DataItemTableView = sorting("Job No.", "Job Task No.", "Entry Type", "Posting Date") where(Type = const(Resource), "Entry Type" = const(Usage), KVSPSAPostPurchInvLedgEntry = const(0));
                column(JobEntry_Amount; "Job Ledger Entry"."Total Cost (LCY)") { }
                column(JobEntry_Description; "Job Ledger Entry".Description) { }
                column(JobEntry_EntryNo; "Job Ledger Entry"."Entry No.") { }
                column(JobEntry_JobNo; "Job Ledger Entry"."Job No.") { }
                column(JobEntry_No; "Job Ledger Entry"."No.") { }
                column(JobEntry_PostingDate; "Job Ledger Entry"."Posting Date") { }
                column(JobEntry_ToDoNo; "Job Ledger Entry"."KVSPSATo-Do No.19") { }
                column(JobEntry_Type; "Job Ledger Entry".Type) { }
                column(TotalResAmt; TotalResAmt) { }

                trigger OnAfterGetRecord()
                var
                    rResource: Record Resource;
                begin
                    rResource.Get("Job Ledger Entry"."No.");
                    //IF rResource.Type <> rResource.Type::Extern THEN
                    //  CurrReport.SKIP;
                    if not rResource."KVSPSAUse Purch. Inv. Ledger" then
                        CurrReport.Skip();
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
                    CurrReport.Skip();
                TotalAmt := TotalLineAmt + TotalResAmt;
                TempLedgerEntryMatchBuffer.SetRange("Document No.", Job."No.");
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

    labels
    {
    }

    var
#pragma warning disable AL0432
        TempLedgerEntryMatchBuffer: Record "Ledger Entry Matching Buffer" temporary;
#pragma warning restore AL0432
        DocDate: Date;
        DiffAmt: Decimal;
        GlobalActAmt: Decimal;
        GlobalDeActAmt: Decimal;
        TotalAmt: Decimal;
        TotalDiff: Decimal;
        TotalLineAmt: Decimal;
        TotalResAmt: Decimal;
        NextEntryNo: Integer;
        JobFilter: Text[250];

    local procedure CalcTotalDiff(JobNo: Code[20]; var ActAmt: Decimal; var DeActAmt: Decimal): Decimal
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
                if JobEvalEntry.FindSet() then begin
                    repeat
                        ActAmt += JobEvalEntry."Post. Evaluation Amount";
                    until JobEvalEntry.Next() = 0;
                    if ActAmt <> 0 then begin
                        TempLedgerEntryMatchBuffer.Init();
                        TempLedgerEntryMatchBuffer."Entry No." := NextEntryNo;
                        NextEntryNo += 1;
                        TempLedgerEntryMatchBuffer."Bal. Account No." := GLIntegration.Code;
                        TempLedgerEntryMatchBuffer."Account Type" := Enum::"Matching Ledger Account Type"::Customer;
                        TempLedgerEntryMatchBuffer."Document No." := JobNo;
                        if ActAmt > 0 then
                            TempLedgerEntryMatchBuffer."Account No." := GLIntegration."Debit Account Activation"
                        else
                            TempLedgerEntryMatchBuffer."Account No." := GLIntegration."Credit Account Activation";
                        TempLedgerEntryMatchBuffer."Remaining Amount" := ActAmt;
                        TempLedgerEntryMatchBuffer.Insert();
                    end;
                end;

                JobEvalEntry.Reset();
                JobEvalEntry.SetRange("Job No.", JobNo);
                JobEvalEntry.SetRange("G/L Integration", GLIntegration.Code);
                JobEvalEntry.SetRange("Evaluation Type", JobEvalEntry."Evaluation Type"::Deactivation);
                if JobEvalEntry.FindSet() then begin
                    repeat
                        DeActAmt += JobEvalEntry."Post. Evaluation Amount";
                    until JobEvalEntry.Next() = 0;
                    if DeActAmt <> 0 then begin
                        TempLedgerEntryMatchBuffer.Init();
                        TempLedgerEntryMatchBuffer."Entry No." := NextEntryNo;
                        NextEntryNo += 1;
                        TempLedgerEntryMatchBuffer."Bal. Account No." := GLIntegration.Code;
                        TempLedgerEntryMatchBuffer."Account Type" := ENum::"Matching Ledger Account Type"::vendor;
                        TempLedgerEntryMatchBuffer."Document No." := JobNo;
                        if DeActAmt > 0 then
                            TempLedgerEntryMatchBuffer."Account No." := GLIntegration."Debit Account Deactivation"
                        else
                            TempLedgerEntryMatchBuffer."Account No." := GLIntegration."Credit Account Deactivation";
                        TempLedgerEntryMatchBuffer."Remaining Amount" := DeActAmt;
                        TempLedgerEntryMatchBuffer.Insert();
                    end;
                end;
            until GLIntegration.Next() = 0;
        if ActAmt - DeActAmt = 0 then begin
            TempLedgerEntryMatchBuffer.SetRange("Document No.", JobNo);
            TempLedgerEntryMatchBuffer.DeleteAll();
            TempLedgerEntryMatchBuffer.SetRange("Document No.");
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
        if PurchLine.FindSet() then
            repeat
                TotalLineAmt += PurchLine."Amt. Rcd. Not Invoiced (LCY)";
            until PurchLine.Next() = 0;
        exit(TotalLineAmt);
    end;

    local procedure CalcAmtResource(JobNo: Code[20]): Decimal
    var
        JobLedgerEntry: Record "Job Ledger Entry";
        JobLedgerEntryAdd: record HISJobLedgerEntryAdd;
        Resource: Record Resource;
    begin
        JobLedgerEntry.SetRange("Job No.", JobNo);
        JobLedgerEntry.SetRange(Type, JobLedgerEntry.Type::Resource);
        //JobLEntry.SETFILTER("Document No.",'%1','');
        JobLedgerEntry.SetRange(JobLedgerEntry.KVSPSAPostPurchInvLedgEntry, 0);
        if JobLedgerEntry.FindSet() then
            repeat
                JobLedgerEntry.GetAdditionEntry(JobLedgerEntryAdd);
                Resource.Get(JobLedgerEntry."No.");
                if Resource."KVSPSAUse Purch. Inv. Ledger" then
                    TotalResAmt += JobLedgerEntry."Total Cost (LCY)" - JobLedgerEntryAdd."Overhead Level 1 (LCY)";
            until JobLedgerEntry.Next() = 0;
    end;
}
