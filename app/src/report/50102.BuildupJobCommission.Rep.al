report 50102 "HISBuild up Job Commission"
{
    ApplicationArea = All;
    UsageCategory = None;
    Caption = 'Build up Job Commission';
    ProcessingOnly = true;

    dataset
    {
        dataitem("Salesperson/Purchaser"; "Salesperson/Purchaser")
        {
            RequestFilterFields = "Code";
            dataitem("User Setup"; "User Setup")
            {
                DataItemLink = "Salespers./Purch. Code" = field(Code);
                DataItemTableView = sorting("Salespers./Purch. Code") where("KVSPSAResource No." = filter(<> ''));
                dataitem(Resource; Resource)
                {
                    DataItemLink = "No." = field("KVSPSAResource No.");
                    DataItemTableView = sorting("No.");
                    dataitem(CalculationForSPLoop; "Integer")
                    {
                        DataItemTableView = sorting(Number);
                        dataitem(Job; Job)
                        {
                            DataItemTableView = sorting("No.") where("KVSPSAClosing Invoice created" = const(true));
                            RequestFilterFields = "No.", "Person Responsible", Status, "KVSPSAClosing Date";

                            trigger OnPreDataItem()
                            begin
                                case CalculationForSPLoop.Number of
                                    1:
                                        begin
                                            //SETCURRENTKEY("Salesperson Code", "Document Date");
                                            SetRange("Person Responsible", Resource."No.");
                                            SetRange(KVSPSAPersonResponsibleSubstit);
                                        end;
                                    2:
                                        begin
                                            //SETCURRENTKEY("Salesperson Code 2", "Document Date");
                                            SetRange(KVSPSAPersonResponsibleSubstit, Resource."No.");
                                            SetRange("Person Responsible");
                                        end;
                                end;

                                //Job.SETRANGE("Person Responsible",Resource."No.");
                                if DocDateFilter <> '' then
                                    SetFilter("HISPostings Allowed Until", DocDateFilter)
                                else
                                    SetRange("HISPostings Allowed Until");
                            end;

                            trigger OnAfterGetRecord()
                            var
                                comJnlLineLoc: Record KVSKBACommissionJournalLine;
                                TempComRateTempLoc: Record KVSKBAComRate temporary;
                            begin
                                Window.Update(1, "No.");

                                case CalculationForSPLoop.Number of
                                    1:
                                        begin
                                            if "HISCommission Posted (SP)" then
                                                CurrReport.Skip();
                                            if not ComLib.CreateNewJnlLineToJob(
                                              comJnlLineLoc,
                                              KVSKBACommissionJournalBatch."Journal Template Name", KVSKBACommissionJournalBatch.Name, NextLineNo,
                                              Job) then
                                                CurrReport.Skip();
                                            comJnlLineLoc."Calculation For" := comJnlLineLoc."Calculation For"::Salesperson;
                                            comJnlLineLoc."Salesperson Code" := "Salesperson/Purchaser".Code;
                                            comJnlLineLoc."Posting Date" := PostDate;
                                            comJnlLineLoc."Posting Description" := Job.Description;
                                            comJnlLineLoc."HISJob Postings Allowed Until" := Job."HISPostings Allowed Until";
                                        end;
                                    2:
                                        begin
                                            if "HISCommission Posted (SP2)" then
                                                CurrReport.Skip();
                                            if not ComLib.CreateNewJnlLineToJob(
                                              comJnlLineLoc,
                                              KVSKBACommissionJournalBatch."Journal Template Name", KVSKBACommissionJournalBatch.Name, NextLineNo,
                                              Job) then
                                                CurrReport.Skip();
                                            comJnlLineLoc."Calculation For" := comJnlLineLoc."Calculation For"::"2. Salesperson";
                                            comJnlLineLoc."Salesperson Code" := "Salesperson/Purchaser".Code;
                                            comJnlLineLoc."Posting Date" := PostDate;
                                            comJnlLineLoc."Posting Description" := Job.Description;
                                            comJnlLineLoc."HISJob Postings Allowed Until" := Job."HISPostings Allowed Until";
                                        end;
                                end;

                                if ComLib.FindJobCommissionRate(
                                  comJnlLineLoc."Calculation For", comJnlLineLoc."Salesperson Code",
                                  comJnlLineLoc."Customer No.", comJnlLineLoc."Customer Commission Group",
                                  Job."HISProduct Comm. Grp. Code", comJnlLineLoc.Type, comJnlLineLoc."No.",
                                  comJnlLineLoc."Document Date",
                                  TempComRateTempLoc) > 0
                                then begin
                                    TempComRateTempLoc.Reset();
                                    TempComRateTempLoc.SetCurrentKey("Level of Detail", "Starting Date");
                                    TempComRateTempLoc.FindLast();
                                    comJnlLineLoc."Product Commission Group" := Job."HISProduct Comm. Grp. Code";
                                    comJnlLineLoc.Validate("Commission Base", TempComRateTempLoc."Commission Base");
                                    comJnlLineLoc.Validate("Commission %", TempComRateTempLoc."Commission %");
                                    comJnlLineLoc."Count of valid Comm.-Rates" := TempComRateTempLoc.Count;
                                end else
                                    comJnlLineLoc."Count of valid Comm.-Rates" := 0;
                                if comJnlLineLoc."Commission %" <> 0 then begin
                                    comJnlLineLoc.Insert(true);
                                    NextLineNo := NextLineNo + 10000;
                                end;
                            end;
                        }

                        trigger OnPreDataItem()
                        begin
                            SetRange(Number, 1, 2);
                        end;

                        trigger OnAfterGetRecord()
                        begin
                            case Number of
                                1:

                                    if not (CalculationForSP in [CalculationForSP::Both, CalculationForSP::SP]) then
                                        CurrReport.Skip();
                                2:

                                    if not (CalculationForSP in [CalculationForSP::Both, CalculationForSP::SP2]) then
                                        CurrReport.Skip();
                                else
                                    CurrReport.Skip();
                            end;
                        end;
                    }
                }
            }

            trigger OnAfterGetRecord()
            begin

                // UserSetup.RESET;
                // UserSetup.SETRANGE("Salespers./Purch. Code","Salesperson/Purchaser".Code);
                // IF NOT UserSetup.FINDFIRST THEN
                //   CurrReport.SKIP;
                // IF NOT Resource.GET(UserSetup."KVSPSAResource No.") THEN
                //   CurrReport.SKIP;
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
                        field(DocDateFilterCtrl; DocDateFilter)
                        {
                            ApplicationArea = All;
                            Caption = 'Document Date Filter';

                            trigger OnValidate()
                            begin
                                SetDate(DocDateFilter);
                            end;
                        }
                        field(InvoiceStatusOnlyCtrl; InvoiceStatusOnly)
                        {
                            ApplicationArea = All;
                            Caption = 'Consider Invoices only if  Cust.-Ledger Entry has Status';
                            OptionCaption = 'Open or Closed,Open Entries only,Closed Entries Only';
                            Visible = false;
                        }
                    }
                    field(CreditMemoStatusOnlyCtrl; CreditMemoStatusOnly)
                    {
                        ApplicationArea = All;
                        Caption = 'ConsiderCredit Memos only if  Cust.-Ledger Entry has Status';
                        OptionCaption = 'Open or Closed,Open Entries only,Closed Entries Only';
                        Visible = false;
                    }
                    field(CalculationForSPCtrl; CalculationForSP)
                    {
                        ApplicationArea = All;
                        Caption = 'Calculation for';
                        OptionCaption = 'Both Salesperson Codes,Salesperson Code,Salesperson Code 2';
                    }
                    group("Daten für Buchblatt:")
                    {
                        Caption = 'Data for Journal:';
                        field(PostDateCtrl; PostDate)
                        {
                            ApplicationArea = All;
                            Caption = 'Posting Date';
                        }
                        field(PostDescripCtrl; PostDescript)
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
            if KVSKBACommissionJournalBatch.Name = '' then
                Error(Text000);
        end;
    }

    labels { }

    trigger OnPreReport()
    var
        comJnlLineLoc: Record KVSKBACommissionJournalLine;
    begin
        if KVSKBACommissionJournalBatch.Name = '' then
            Error(Text000);

        if PostDate = 0D then
            Error(Text003);

        comJnlLineLoc.LockTable();
        comJnlLineLoc.Reset();
        comJnlLineLoc.SetRange("Journal Template Name", KVSKBACommissionJournalBatch."Journal Template Name");
        comJnlLineLoc.SetRange("Journal Batch Name", KVSKBACommissionJournalBatch.Name);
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
        KVSKBACommissionJournalBatch: Record KVSKBACommissionJournalBatch;
        ComLib: Codeunit HISComLib;
        PostDate: Date;
        Window: Dialog;
        NextLineNo: Integer;
        Text000: Label 'Calling the report is not valid on this place.';
        Text003: Label 'You must put in a Posting Date.';
        Text010: Label 'Posted Sales Documents will be handeld ...';
        Text011: Label 'Invoices #1########';
        Text012: Label 'Cr. Memos #2########';
        CreditMemoStatusOnly: Option All,Open,Closed;
        InvoiceStatusOnly: Option All,Open,Closed;
        CalculationForSP: Option Both,SP,SP2;
        PostDescript: Text[30];
        DocDateFilter: Text[250];

    internal procedure SetCurrentJnlBatch(NewKVSKBACommissionJournalBatch: Record KVSKBACommissionJournalBatch)
    begin
        KVSKBACommissionJournalBatch := NewKVSKBACommissionJournalBatch;
    end;

    internal procedure SetDate(DateFilterText: Text[250])
    var
        GLAccount: Record "G/L Account";
        FilterTokens: Codeunit "Filter Tokens";
    begin
#pragma warning disable AA0139
        FilterTokens.MakeDateFilter(DateFilterText);
#pragma warning restore AA0139
        GLAccount.SetFilter("Date Filter", DateFilterText);
#pragma warning disable AA0139
        DocDateFilter := GLAccount.GetFilter("Date Filter");
#pragma warning restore AA0139
    end;
}
