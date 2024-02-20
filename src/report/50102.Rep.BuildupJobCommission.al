report 50102 "HISBuild up Job Commission"
{
    ApplicationArea = All;
    Caption = 'HISBuild up Job Commission';
    // Check if Object still necessary
    /*
    // ---------------------------------------------------------------
    // KUMAVISION AG
    // Modul : KUMAVISION Framework (KFW)
    // ---------------------------------------------------------------
    // Dev  Name
    // ---------------------------------------------------------------
    // MS  Matthias Schubert
    // DM   David Maravic (Ever Near)
    // ---------------------------------------------------------------
    // No. Date        DEV  ToDo         Description
    // ---------------------------------------------------------------
    // 00  2007-08-24  MS   43-04        Created
    // 01  2009-10-13  MS   43-04.KuQS02 Bugfixing in "Sales Cr.Memo Header - OnAfterGetRecord:
    //                                   - Dont use variable InvoiceStatusOnly, but use the own variable CreditMemoStatusOnly
    // 02  2010-04-30  MS   00-02.02     Changes on RequestForm for RTC-Transformation
    // 003 2017-09-21  DM   1707         OMA Tool suggestions applied
    //
    // ---------------------------------------------------------------
    // KUMAVISION ZPE
    // ---------------------------------------------------------------
    // No. Date        Dev ToDo  Description
    // ---------------------------------------------------------------
    // 001 2018-10-30  DM        Transfer ZPE to BC

    Caption = 'Build up Commission';
    ProcessingOnly = true;

    dataset
    {
        dataitem("Salesperson/Purchaser"; "Salesperson/Purchaser")
        {
            RequestFilterFields = "Code";
            dataitem("User Setup"; "User Setup")
            {
                DataItemLink = "Salespers./Purch. Code" = FIELD(Code);
                DataItemTableView = SORTING("Salespers./Purch. Code") WHERE("KVSPSAResource No." = FILTER(<> ''));
                dataitem(Resource; Resource)
                {
                    DataItemLink = "No." = FIELD("KVSPSAResource No.");
                    DataItemTableView = SORTING("No.");
                    dataitem(CalculationForSPLoop; "Integer")
                    {
                        DataItemTableView = SORTING(Number);
                        dataitem(Job; Job)
                        {
                            DataItemTableView = SORTING("No.") WHERE("KVSPSAClosing Invoice created" = CONST(true));
                            RequestFilterFields = "No.", "Person Responsible", Status, "KVSPSAClosing Date";

                            trigger OnAfterGetRecord()
                            var
                                comJnlLineLoc: Record KVSKBACommissionJournalLine;
                                comRateTempLoc: Record "KVSKBACommissionRate" temporary;
                            begin
                                Window.Update(1, "No.");

                                case CalculationForSPLoop.Number of
                                    1:
                                        begin
                                            if "HISCommission Posted (SP)" then
                                                CurrReport.Skip;
                                            if not ComLib.CreateNewJnlLineToJob(
                                              comJnlLineLoc,
                                              ComJnlBatch."Journal Template Name", ComJnlBatch.Name, NextLineNo,
                                              Job) then
                                                CurrReport.Skip;
                                            comJnlLineLoc."Calculation For" := comJnlLineLoc."Calculation For"::Salesperson;
                                            comJnlLineLoc."Salesperson Code" := "Salesperson/Purchaser".Code;
                                            comJnlLineLoc."Posting Date" := PostDate;
                                            comJnlLineLoc."Posting Description" := Job.Description;
                                            comJnlLineLoc."HISJob Postings Allowed Until" := Job."HISPostings Allowed Until";
                                        end;
                                    2:
                                        begin
                                            if "HISCommission Posted (SP2)" then
                                                CurrReport.Skip;
                                            if not ComLib.CreateNewJnlLineToJob(
                                              comJnlLineLoc,
                                              ComJnlBatch."Journal Template Name", ComJnlBatch.Name, NextLineNo,
                                              Job) then
                                                CurrReport.Skip;
                                            comJnlLineLoc."Calculation For" := comJnlLineLoc."Calculation For"::"2. Salesperson";
                                            comJnlLineLoc."Salesperson Code" := "Salesperson/Purchaser".Code;
                                            comJnlLineLoc."Posting Date" := PostDate;
                                            comJnlLineLoc."Posting Description" := Job.Description;
                                            comJnlLineLoc."HISJob Postings Allowed Until" := Job."HISPostings Allowed Until";
                                        end;
                                end;

                                // IF ComLib.CreateNewJnlLineToJob(comJnlLineLoc, ComJnlBatch."Journal Template Name", ComJnlBatch.Name, NextLineNo,Job) THEN BEGIN
                                //   comJnlLineLoc."Salesperson Code" := "Salesperson/Purchaser".Code;
                                //   comJnlLineLoc."Posting Date" := PostDate;
                                //   comJnlLineLoc."Posting Description" := Job.Description;
                                //   comJnlLineLoc."Job Postings Allowed Until" := Job."Postings Allowed Until";

                                if ComLib.FindJobCommissionRate(
                                  comJnlLineLoc."Calculation For", comJnlLineLoc."Salesperson Code",
                                  comJnlLineLoc."Customer No.", comJnlLineLoc."Customer Commission Group",
                                  Job."HISProduct Comm. Grp. Code", comJnlLineLoc.Type, comJnlLineLoc."No.",
                                  comJnlLineLoc."Document Date",
                                  comRateTempLoc) > 0
                                then begin
                                    comRateTempLoc.Reset;
                                    comRateTempLoc.SetCurrentKey("Level of Detail", "Starting Date");
                                    comRateTempLoc.FindLast;
                                    comJnlLineLoc."Product Commission Group" := Job."HISProduct Comm. Grp. Code";
                                    comJnlLineLoc.Validate("Commission Base", comRateTempLoc."Commission Base");
                                    comJnlLineLoc.Validate("Commission %", comRateTempLoc."Commission %");
                                    comJnlLineLoc."Count of valid Comm.-Rates" := comRateTempLoc.Count;
                                end else begin
                                    comJnlLineLoc."Count of valid Comm.-Rates" := 0;
                                end;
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
                                    begin
                                        if not (CalculationForSP in [CalculationForSP::Both, CalculationForSP::SP]) then begin
                                            CurrReport.Skip;
                                        end;
                                    end;
                                2:
                                    begin
                                        if not (CalculationForSP in [CalculationForSP::Both, CalculationForSP::SP2]) then begin
                                            CurrReport.Skip;
                                        end;
                                    end;
                                else begin
                                    CurrReport.Skip;
                                end;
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
            area(content)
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

        actions
        {
        }

        trigger OnOpenPage()
        begin
            if ComJnlBatch.Name = '' then
                Error(Text000);
        end;
    }

    labels
    {
    }

    trigger OnPostReport()
    begin
        Window.Close;
    end;

    trigger OnPreReport()
    var
        comJnlLineLoc: Record KVSKBACommissionJournalLine;
    begin
        if ComJnlBatch.Name = '' then
            Error(Text000);

        if PostDate = 0D then
            Error(Text003);

        comJnlLineLoc.LockTable;
        comJnlLineLoc.Reset;
        comJnlLineLoc.SetRange("Journal Template Name", ComJnlBatch."Journal Template Name");
        comJnlLineLoc.SetRange("Journal Batch Name", ComJnlBatch.Name);
        if comJnlLineLoc.FindLast then
            NextLineNo := comJnlLineLoc."Line No." + 10000
        else
            NextLineNo := 10000;

        Window.Open(
          Text010 + '\' +
          Text011 + '\' +
          Text012);
    end;

    var
        ComJnlBatch: Record KVSKBACommissionJournalBatch;
        CustLedgEntry: Record "Cust. Ledger Entry";
        ComLib: Codeunit KVSKBAComLib;
        Window: Dialog;
        DocDateFilter: Text[250];
        PostDescript: Text[30];
        Text000: Label 'Calling the report is not valid on this place.';
        NextLineNo: Integer;
        PostDate: Date;
        Text001: Label 'You must choose a Salesperson.';
        Text002: Label 'You must put in a Document Date Filter.';
        Text003: Label 'You must put in a Posting Date.';
        CalculationForSP: Option Both,SP,SP2;
        Text010: Label 'Posted Sales Documents will be handeld ...';
        Text011: Label 'Invoices #1########';
        Text012: Label 'Cr. Memos #2########';
        InvoiceStatusOnly: Option All,Open,Closed;
        CreditMemoStatusOnly: Option All,Open,Closed;
        Text19014806: Label 'Other document filters:';
        Text19051443: Label 'Data for Journal:';
        Text19009275: Label 'Calculation for';
        UserSetup: Record "User Setup";
        Salesperson: Record "Salesperson/Purchaser";

    internal procedure SetCurrentJnlBatch(comJnlBatchPar: Record KVSKBACommissionJournalBatch)
    begin
        ComJnlBatch := comJnlBatchPar;
    end;

    internal procedure SetDate(dateFilterTextPar: Text[250])
    var
        TextManagementLoc: Codeunit TextManagement;
        glAccLoc: Record "G/L Account";
    begin
        // Start ZPEBC001.dm
        //IF applManagementLoc.MakeDateFilter(dateFilterTextPar) = 0 THEN;
        if TextManagementLoc.MakeDateFilter(dateFilterTextPar) = 0 then;
        // Stop ZPEBC001.dm
        glAccLoc.SetFilter("Date Filter", dateFilterTextPar);
        DocDateFilter := glAccLoc.GetFilter("Date Filter");
    end;
    */
}
