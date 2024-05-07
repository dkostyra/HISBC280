report 50102 "HISBuild up Job Commission"
{
    ApplicationArea = All;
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

                            trigger OnAfterGetRecord()
                            var
                                comJnlLineLoc: Record KVSKBACommissionJournalLine;
                                comRateTempLoc: Record KVSKBAComRate temporary;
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
                                  comRateTempLoc) > 0
                                then begin
                                    comRateTempLoc.Reset();
                                    comRateTempLoc.SetCurrentKey("Level of Detail", "Starting Date");
                                    comRateTempLoc.FindLast();
                                    comJnlLineLoc."Product Commission Group" := Job."HISProduct Comm. Grp. Code";
                                    comJnlLineLoc.Validate("Commission Base", comRateTempLoc."Commission Base");
                                    comJnlLineLoc.Validate("Commission %", comRateTempLoc."Commission %");
                                    comJnlLineLoc."Count of valid Comm.-Rates" := comRateTempLoc.Count;
                                end else
                                    comJnlLineLoc."Count of valid Comm.-Rates" := 0;
                                if comJnlLineLoc."Commission %" <> 0 then begin
                                    comJnlLineLoc.Insert(true);
                                    NextLineNo := NextLineNo + 10000;
                                end;
                            end;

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
                        }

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

                        trigger OnPreDataItem()
                        begin
                            SetRange(Number, 1, 2);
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
                        field(DocDateFilter; DocDateFilter)
                        {
                            ApplicationArea = KVSComm;
                            Caption = 'Document Date Filter';

                            trigger OnValidate()
                            begin
                                SetDate(DocDateFilter);
                            end;
                        }
                        field(InvoiceStatusOnly; InvoiceStatusOnly)
                        {
                            ApplicationArea = KVSComm;
                            Caption = 'Consider Invoices only if  Cust.-Ledger Entry has Status';
                            OptionCaption = 'Open or Closed,Open Entries only,Closed Entries Only';
                            Visible = false;
                        }
                    }
                    field(CreditMemoStatusOnly; CreditMemoStatusOnly)
                    {
                        ApplicationArea = KVSComm;
                        Caption = 'ConsiderCredit Memos only if  Cust.-Ledger Entry has Status';
                        OptionCaption = 'Open or Closed,Open Entries only,Closed Entries Only';
                        Visible = false;
                    }
                    field(CalculationForSP; CalculationForSP)
                    {
                        ApplicationArea = KVSComm;
                        Caption = 'Calculation for';
                        OptionCaption = 'Both Salesperson Codes,Salesperson Code,Salesperson Code 2';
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
            if KVSKBACommissionJournalBatch.Name = '' then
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

    var
        CustLedgEntry: Record "Cust. Ledger Entry";
        KVSKBACommissionJournalBatch: Record KVSKBACommissionJournalBatch;
        Salesperson: Record "Salesperson/Purchaser";
        UserSetup: Record "User Setup";
        ComLib: Codeunit HISComLib;
        PostDate: Date;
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
        FilterTokens.MakeDateFilter(DateFilterText);
        GLAccount.SetFilter("Date Filter", DateFilterText);
        DocDateFilter := GLAccount.GetFilter("Date Filter");
    end;
}
