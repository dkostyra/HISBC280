report 50105 "Build up Individual Commission"
{
    ApplicationArea = All;
    Caption = 'Build up Individual Commission';
    ProcessingOnly = true;

    dataset
    {
        dataitem(Job; Job)
        {
            DataItemTableView = sorting("No.") where("HISFinal Invoice Created" = const(true));
            RequestFilterFields = "No.", "Person Responsible", Status, "KVSPSAClosing Date";

            trigger OnAfterGetRecord()
            var
                KVSKBACommissionJournalLine: Record KVSKBACommissionJournalLine;
                TempKVSKBAComRate: Record KVSKBAComRate temporary;
            begin
                Window.Update(1, "No.");
                if ComLib.CreateNewJnlLineToJob(KVSKBACommissionJournalLine, ComJnlBatch."Journal Template Name", ComJnlBatch.Name, NextLineNo, Job) then begin
                    KVSKBACommissionJournalLine."Salesperson Code" := inpSalesPerson;
                    KVSKBACommissionJournalLine."Posting Date" := PostDate;
                    KVSKBACommissionJournalLine."Posting Description" := Job.Description;
                    KVSKBACommissionJournalLine."HISJob Postings Allowed Until" := Job."HISPostings Allowed Until";

                    KVSKBACommissionJournalLine."Product Commission Group" := Job."HISProduct Comm. Grp. Code";
                    KVSKBACommissionJournalLine.Validate("Commission Base", inpComRate);
                    KVSKBACommissionJournalLine.Validate("Commission %", inpComPercent);
                    KVSKBACommissionJournalLine."Count of valid Comm.-Rates" := 1;
                    KVSKBACommissionJournalLine.Insert(true);
                    NextLineNo := NextLineNo + 10000;
                end;
            end;

            trigger OnPreDataItem()
            begin
                //Job.SETRANGE("Person Responsible",Resource."No.");
                if DocDateFilter <> '' then
                    SetFilter("HISPostings Allowed Until", DocDateFilter)
                else
                    SetRange("HISPostings Allowed Until");
            end;
        }
    }

    requestpage
    {
        Caption = 'As Salesperson Code';
        SaveValues = true;

        layout
        {
            area(Content)
            {
                group(Optionen)
                {
                    Caption = 'Options';
                    group("Weitere Belegfilter:")
                    {
                        Caption = 'Other document filters:';
                        field(DocDateFilter; DocDateFilter)
                        {
                            ApplicationArea = KVSComm;
                            Caption = 'Document Date Filter';

                            trigger OnValidate()
                            begin
                                SetDate(DocDateFilter);
                            end;
                        }
                        field(inpSalesPerson; inpSalesPerson)
                        {
                            ApplicationArea = All;
                            Caption = 'Salesperson';
                            TableRelation = "Salesperson/Purchaser";
                        }
                        field(inpComRate; inpComRate)
                        {
                            ApplicationArea = All;
                            Caption = 'Commission Rate';
                        }
                        field(inpComPercent; inpComPercent)
                        {
                            ApplicationArea = All;
                            Caption = 'Commission %';
                        }
                        field(inpProdComGrp; inpProdComGrp)
                        {
                            ApplicationArea = All;
                            Caption = 'Product Code';
                            TableRelation = KVSKBAProductCommissionGroup;
                        }
                    }
                    group("Daten für Buchblatt:")
                    {
                        Caption = 'Data for Journal:';
                        field(PostDate; PostDate)
                        {
                            ApplicationArea = KVSComm;
                            Caption = 'Posting Date';
                        }
                        field(PostDescript; PostDescript)
                        {
                            ApplicationArea = KVSComm;
                            Caption = 'Posting Description';
                            Visible = false;
                        }
                    }
                }
            }
        }

        trigger OnOpenPage()
        begin
            if ComJnlBatch.Name = '' then
                Error(Text000);
        end;
    }

    labels { }

    trigger OnPostReport()
    begin
        Window.Close();
    end;

    trigger OnPreReport()
    var
        comJnlLineLoc: Record KVSKBACommissionJournalLine;
    begin
        if ComJnlBatch.Name = '' then
            Error(Text000);

        if PostDate = 0D then
            Error(Text003);

        comJnlLineLoc.LockTable();
        comJnlLineLoc.Reset();
        comJnlLineLoc.SetRange("Journal Template Name", ComJnlBatch."Journal Template Name");
        comJnlLineLoc.SetRange("Journal Batch Name", ComJnlBatch.Name);
        if comJnlLineLoc.FindLast() then
            NextLineNo := comJnlLineLoc."Line No." + 10000
        else
            NextLineNo := 10000;

        Window.Open(
        Text010 + '\' +
        Text011 + '\' +
        Text012);
    end;

    var
        CustLedgEntry: Record "Cust. Ledger Entry";
        ComJnlBatch: Record KVSKBACommissionJournalBatch;
        Salesperson: Record "Salesperson/Purchaser";
        UserSetup: Record "User Setup";
        ComLib: Codeunit HISComLib;
        inpProdComGrp: Code[20];
        inpSalesPerson: Code[20];
        PostDate: Date;
        inpComPercent: Decimal;
        Window: Dialog;
        NextLineNo: Integer;
        Text000: Label 'Calling the report is not valid on this place.';
        Text001: Label 'You must choose a Salesperson.';
        Text002: Label 'You must put in a Document Date Filter.';
        Text003: Label 'You must put in a Posting Date.';
        Text010: Label 'Posted Sales Documents will be handeld ...';
        Text011: Label 'Invoices #1########';
        Text012: Label 'Cr. Memos #2########';
        Text19009275: Label 'Calculation for';
        Text19014806: Label 'Other document filters:';
        Text19051443: Label 'Data for Journal:';
        inpComRate: Option " ","Amount excl. VAT",Profit;
        CreditMemoStatusOnly: Option All,Open,Closed;
        InvoiceStatusOnly: Option All,Open,Closed;
        CalculationForSP: Option Both,SP,SP2;
        PostDescript: Text[30];
        DocDateFilter: Text[250];

    internal procedure SetCurrentJnlBatch(comJnlBatchPar: Record KVSKBACommissionJournalBatch)
    begin
        ComJnlBatch := comJnlBatchPar;
    end;

    internal procedure SetDate(dateFilterTextPar: Text[250])
    var
        GLAccount: Record "G/L Account";
        FilterTokens: Codeunit "Filter Tokens";
    begin
        FilterTokens.MakeDateFilter(dateFilterTextPar);
        GLAccount.SetFilter("Date Filter", dateFilterTextPar);
        DocDateFilter := GLAccount.GetFilter("Date Filter");
    end;
}
