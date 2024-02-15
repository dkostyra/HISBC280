report 50105 "Build up Individual Commission"
{
    /*
    // ToDo : Check if Object still needed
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
        dataitem(Job; Job)
        {
            DataItemTableView = SORTING("No.") WHERE("HISFinal Invoice Created" = CONST(true));
            RequestFilterFields = "No.", "Person Responsible", Status, "KVSPSAClosing Date";

            trigger OnAfterGetRecord()
            var
                comJnlLineLoc: Record "KVSKBACommissionJournalLine";
                comRateTempLoc: Record "KVSKBACommissionRate" temporary;
            begin
                Window.Update(1, "No.");
                if ComLib.CreateNewJnlLineToJob(comJnlLineLoc, ComJnlBatch."Journal Template Name", ComJnlBatch.Name, NextLineNo, Job) then begin
                    comJnlLineLoc."Salesperson Code" := inpSalesPerson;
                    comJnlLineLoc."Posting Date" := PostDate;
                    comJnlLineLoc."Posting Description" := Job.Description;
                    comJnlLineLoc."HISJob Postings Allowed Until" := Job."HISPostings Allowed Until";

                    comJnlLineLoc."Product Commission Group" := Job."HISProduct Comm. Grp. Code";
                    comJnlLineLoc.Validate("Commission Base", inpComRate);
                    comJnlLineLoc.Validate("Commission %", inpComPercent);
                    comJnlLineLoc."Count of valid Comm.-Rates" := 1;
                    comJnlLineLoc.Insert(true);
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
                        field(inpSalesPerson; inpSalesPerson)
                        {
                            Caption = 'Salesperson';
                            TableRelation = "Salesperson/Purchaser";
                        }
                        field(inpComRate; inpComRate)
                        {
                            Caption = 'Commission Rate';
                        }
                        field(inpComPercent; inpComPercent)
                        {
                            Caption = 'Commission %';
                        }
                        field(inpProdComGrp; inpProdComGrp)
                        {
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
        inpSalesPerson: Code[20];
        inpComRate: Option " ","Amount excl. VAT",Profit;
        inpComPercent: Decimal;
        inpProdComGrp: Code[20];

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

