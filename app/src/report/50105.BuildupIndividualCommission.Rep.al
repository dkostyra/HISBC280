report 50105 "Build up Individual Commission"
{
    ApplicationArea = All;
    UsageCategory = None;
    Caption = 'Build up Individual Commission';
    ProcessingOnly = true;

    dataset
    {
        dataitem(Job; Job)
        {
            DataItemTableView = sorting("No.") where("HISFinal Invoice Created" = const(true));
            RequestFilterFields = "No.", "Person Responsible", Status, "KVSPSAClosing Date";

            trigger OnPreDataItem()
            begin
                if DocDateFilterVar <> '' then
                    SetFilter("HISPostings Allowed Until", DocDateFilterVar)
                else
                    SetRange("HISPostings Allowed Until");
            end;

            trigger OnAfterGetRecord()
            var
                KVSKBACommissionJournalLine: Record KVSKBACommissionJournalLine;
            begin
                Window.Update(1, "No.");
                if ComLib.CreateNewJnlLineToJob(KVSKBACommissionJournalLine, ComJnlBatch."Journal Template Name", ComJnlBatch.Name, NextLineNo, Job) then begin
                    KVSKBACommissionJournalLine."Salesperson Code" := inpSalesPersonVar;
                    KVSKBACommissionJournalLine."Posting Date" := PostDateVar;
                    KVSKBACommissionJournalLine."Posting Description" := Job.Description;
                    KVSKBACommissionJournalLine."HISJob Postings Allowed Until" := Job."HISPostings Allowed Until";

                    KVSKBACommissionJournalLine."Product Commission Group" := Job."HISProduct Comm. Grp. Code";
                    KVSKBACommissionJournalLine.Validate("Commission Base", inpComRateVar);
                    KVSKBACommissionJournalLine.Validate("Commission %", inpComPercentVar);
                    KVSKBACommissionJournalLine."Count of valid Comm.-Rates" := 1;
                    KVSKBACommissionJournalLine.Insert(true);
                    NextLineNo := NextLineNo + 10000;
                end;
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
                        field(DocDateFilter; DocDateFilterVar)
                        {
                            ApplicationArea = All;
                            Caption = 'Document Date Filter';

                            trigger OnValidate()
                            begin
                                SetDate(DocDateFilterVar);
                            end;
                        }
                        field(inpSalesPerson; inpSalesPersonVar)
                        {
                            ApplicationArea = All;
                            Caption = 'Salesperson';
                            TableRelation = "Salesperson/Purchaser";
                        }
                        field(inpComRate; inpComRateVar)
                        {
                            ApplicationArea = All;
                            Caption = 'Commission Rate';
                            OptionCaption = ' ,Amount excl. VAT,Profit';
                        }
                        field(inpComPercent; inpComPercentVar)
                        {
                            ApplicationArea = All;
                            Caption = 'Commission %';
                        }
                        field(inpProdComGrp; inpProdComGrpVar)
                        {
                            ApplicationArea = All;
                            Caption = 'Product Code';
                            TableRelation = KVSKBAProductCommissionGroup;
                        }
                    }
                    group("Daten für Buchblatt:")
                    {
                        Caption = 'Data for Journal:';
                        field(PostDate; PostDateVar)
                        {
                            ApplicationArea = All;
                            Caption = 'Posting Date';
                        }
                        field(PostDescript; PostDescriptVar)
                        {
                            ApplicationArea = All;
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

    trigger OnPreReport()
    var
        comJnlLineLoc: Record KVSKBACommissionJournalLine;
    begin
        if ComJnlBatch.Name = '' then
            Error(Text000);

        if PostDateVar = 0D then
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

    trigger OnPostReport()
    begin
        Window.Close();
    end;

    var
        ComJnlBatch: Record KVSKBACommissionJournalBatch;
        ComLib: Codeunit HISComLib;
        inpProdComGrpVar: Code[20];
        inpSalesPersonVar: Code[20];
        PostDateVar: Date;
        inpComPercentVar: Decimal;
        Window: Dialog;
        NextLineNo: Integer;
        Text000: Label 'Calling the report is not valid on this place.';
        Text003: Label 'You must put in a Posting Date.';
        Text010: Label 'Posted Sales Documents will be handeld ...';
        Text011: Label 'Invoices #1########';
        Text012: Label 'Cr. Memos #2########';
        inpComRateVar: Option " ","Amount excl. VAT",Profit;
        PostDescriptVar: Text[30];
        DocDateFilterVar: Text;

    internal procedure SetCurrentJnlBatch(comJnlBatchPar: Record KVSKBACommissionJournalBatch)
    begin
        ComJnlBatch := comJnlBatchPar;
    end;

    internal procedure SetDate(dateFilterTextPar: Text)
    var
        GLAccount: Record "G/L Account";
        FilterTokens: Codeunit "Filter Tokens";
    begin
        FilterTokens.MakeDateFilter(dateFilterTextPar);
        GLAccount.SetFilter("Date Filter", dateFilterTextPar);
        DocDateFilterVar := GLAccount.GetFilter("Date Filter");
    end;
}
