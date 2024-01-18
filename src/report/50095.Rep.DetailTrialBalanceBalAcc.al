report 50095 "Detail Trial Balance Bal.Acc."
{
    // ---------------------------------------------
    // KUMAvision AG: G/L PRO-Module (GL)
    // ---------------------------------------------
    // Nr. Update Date     SS     Description
    // ---------------------------------------------
    // 00         26.01.05 sk     created
    // 01         16.09.09 sst    captions reworked
    // 02         06.10.10 sst    Dataitems G/L Entry renamed -> Datasetnames
    //                            Layout + RequestPage for RTC Created
    // 003        19.02.15 sk     Print of Bal. Accs limited
    DefaultLayout = RDLC;
    RDLCLayout = './src/layout/DetailTrialBalanceBalAcc.rdlc';

    Caption = 'Detail Trial Balance Bal.Acc.';

    dataset
    {
        dataitem("G/L Account"; "G/L Account")
        {
            DataItemTableView = WHERE("Account Type" = CONST(Posting));
            PrintOnlyIfDetail = true;
            RequestFilterFields = "No.", "Search Name", "Income/Balance", "Debit/Credit", "Date Filter";
            column(FORMAT_TODAY_0_4_; Format(Today, 0, 4))
            {
            }
            column(GLAccDateFilter; GLAccDateFilter)
            {
            }
            column(CurrReport_PAGENO; CurrReport.PageNo)
            {
            }
            column(COMPANYNAME; CompanyName)
            {
            }
            column("USERID"; UserId)
            {
            }
            column(G_L_Account__TABLENAME__________GLAccFilter; "G/L Account".TableName + ': ' + GLAccFilter)
            {
            }
            column(EmptyString; '')
            {
            }
            column(Sachkonto___Kontoblatt_mit_GegenkontoCaption; Sachkonto___Kontoblatt_mit_GegenkontoCaptionLbl)
            {
            }
            column(CurrReport_PAGENOCaption; CurrReport_PAGENOCaptionLbl)
            {
            }
            column(Periode_Caption; Periode_CaptionLbl)
            {
            }
            column("Es_sind_auch_Konten_aufgeführt__welche_nur_einen_Saldo_haben_Caption"; Es_sind_auch_Konten_aufgeführt__welche_nur_einen_Saldo_haben_CaptionLbl)
            {
            }
            column("Dieser_Bericht_enthält_auch_Ultimoposten_innerhalb_der_Periode_Caption"; Dieser_Bericht_enthält_auch_Ultimoposten_innerhalb_der_Periode_CaptionLbl)
            {
            }
            column(BewegungCaption; BewegungCaptionLbl)
            {
            }
            column(GLEntry1__Posting_Date_Caption; GLEntry1.FieldCaption("Posting Date"))
            {
            }
            column(GLEntry1__Document_No__Caption; GLEntry1.FieldCaption("Document No."))
            {
            }
            column(GLEntry1_DescriptionCaption; GLEntry1.FieldCaption(Description))
            {
            }
            column(GLEntry1__VAT_Amount__Control32Caption; GLEntry1.FieldCaption("VAT Amount"))
            {
            }
            column(GLEntry1__Debit_Amount__Control33Caption; GLEntry1__Debit_Amount__Control33CaptionLbl)
            {
            }
            column(GLEntry1__Credit_Amount__Control34Caption; GLEntry1__Credit_Amount__Control34CaptionLbl)
            {
            }
            column(GLAccBalanceCaption; GLAccBalanceCaptionLbl)
            {
            }
            column(GLEntry1__Entry_No__Caption; GLEntry1.FieldCaption("Entry No."))
            {
            }
            column(G_L_Account_No_; "No.")
            {
            }
            column(G_L_Account_Date_Filter; "Date Filter")
            {
            }
            column(G_L_Account_Global_Dimension_1_Filter; "Global Dimension 1 Filter")
            {
            }
            column(G_L_Account_Global_Dimension_2_Filter; "Global Dimension 2 Filter")
            {
            }
            column(G_L_Account_Business_Unit_Filter; "Business Unit Filter")
            {
            }
            dataitem(PageCounter; "Integer")
            {
                DataItemTableView = SORTING(Number) WHERE(Number = CONST(1));
                column(G_L_Account___No__; "G/L Account"."No.")
                {
                }
                column(G_L_Account__Name; "G/L Account".Name)
                {
                }
                column(StartBalance; StartBalance)
                {
                }
                column(PrintOnlyOnePerPage; PrintOnlyOnePerPage)
                {
                }
                column(PrintAllWithBalance; PrintAllWithBalance)
                {
                }
                column(PrintUltimoLedger; PrintUltimoLedger)
                {
                }
                column(WithBalAcc; WithBalAcc)
                {
                }
                column(PageCounter_Number; Number)
                {
                }
                dataitem(GLEntry1; "G/L Entry")
                {
                    DataItemLink = "G/L Account No." = FIELD("No."), "Posting Date" = FIELD("Date Filter"), "Global Dimension 1 Code" = FIELD("Global Dimension 1 Filter"), "Global Dimension 2 Code" = FIELD("Global Dimension 2 Filter"), "Business Unit Code" = FIELD("Business Unit Filter");
                    DataItemLinkReference = "G/L Account";
                    DataItemTableView = SORTING("G/L Account No.", "Posting Date");
                    column(GLEntry1__VAT_Amount_; "VAT Amount")
                    {
                    }
                    column(GLEntry1__Debit_Amount_; "Debit Amount")
                    {
                    }
                    column(GLEntry1__Credit_Amount_; "Credit Amount")
                    {
                    }
                    column(StartBalance___Amount; StartBalance + Amount)
                    {
                    }
                    column(GLEntry1__Posting_Date_; "Posting Date")
                    {
                    }
                    column(GLEntry1__Document_No__; "Document No.")
                    {
                    }
                    column(GLEntry1_Description; Description)
                    {
                    }
                    column(GLEntry1__VAT_Amount__Control32; "VAT Amount")
                    {
                    }
                    column(GLEntry1__Debit_Amount__Control33; "Debit Amount")
                    {
                    }
                    column(GLEntry1__Credit_Amount__Control34; "Credit Amount")
                    {
                    }
                    column(GLAccBalance; GLAccBalance)
                    {
                    }
                    column(GLEntry1__Entry_No__; "Entry No.")
                    {
                    }
                    column(isClosingDate; isClosingDate)
                    {
                    }
                    column(GLEntry1__VAT_Amount__Control38; "VAT Amount")
                    {
                    }
                    column(GLEntry1__Debit_Amount__Control39; "Debit Amount")
                    {
                    }
                    column(GLEntry1__Credit_Amount__Control40; "Credit Amount")
                    {
                    }
                    column(StartBalance___Amount_Control41; StartBalance + Amount)
                    {
                    }
                    column(GLEntry1__VAT_Amount_Caption; GLEntry1__VAT_Amount_CaptionLbl)
                    {
                    }
                    column(GLEntry1__VAT_Amount__Control38Caption; GLEntry1__VAT_Amount__Control38CaptionLbl)
                    {
                    }
                    column(GLEntry1_G_L_Account_No_; "G/L Account No.")
                    {
                    }
                    column(GLEntry1_Global_Dimension_1_Code; "Global Dimension 1 Code")
                    {
                    }
                    column(GLEntry1_Global_Dimension_2_Code; "Global Dimension 2 Code")
                    {
                    }
                    column(GLEntry1_Business_Unit_Code; "Business Unit Code")
                    {
                    }
                    column(GLEntry1_Transaction_No_; "Transaction No.")
                    {
                    }
                    dataitem(VendLedgEntry; "Vendor Ledger Entry")
                    {
                        DataItemLink = "Transaction No." = FIELD("Transaction No.");
                        DataItemTableView = SORTING("Transaction No.") ORDER(Ascending);
                        column(Text71151_________VendLedgEntry__Vendor_No___________Vend_Name; Text71151 + ' ' + VendLedgEntry."Vendor No." + ' ' + Vend.Name)
                        {
                        }
                        column(VendLedgEntry_Entry_No_; "Entry No.")
                        {
                        }
                        column(VendLedgEntry_Transaction_No_; "Transaction No.")
                        {
                        }

                        trigger OnAfterGetRecord()
                        begin
                            Clear(Vend);
                            if Vend.Get(VendLedgEntry."Vendor No.") then;
                        end;
                    }
                    dataitem(CustLedgEntry; "Cust. Ledger Entry")
                    {
                        DataItemLink = "Transaction No." = FIELD("Transaction No.");
                        DataItemTableView = SORTING("Transaction No.") ORDER(Ascending);
                        column(Text71152_________CustLedgEntry__Customer_No___________Cust_Name; Text71152 + ' ' + CustLedgEntry."Customer No." + ' ' + Cust.Name)
                        {
                        }
                        column(CustLedgEntry_Entry_No_; "Entry No.")
                        {
                        }
                        column(CustLedgEntry_Transaction_No_; "Transaction No.")
                        {
                        }

                        trigger OnAfterGetRecord()
                        begin
                            Clear(Cust);
                            if Cust.Get(CustLedgEntry."Customer No.") then;
                        end;
                    }
                    dataitem(GLEntry2; "G/L Entry")
                    {
                        DataItemLink = "Transaction No." = FIELD("Transaction No.");
                        DataItemTableView = SORTING("Transaction No.") ORDER(Ascending);
                        column(GLEntry2__G_L_Account_No___________GLAcc_Name; PrintBalAcc)
                        {
                        }
                        column(PrintLine; PrintLine)
                        {
                        }
                        column(GLEntry2_Entry_No_; "Entry No.")
                        {
                        }
                        column(GLEntry2_Transaction_No_; "Transaction No.")
                        {
                        }

                        trigger OnAfterGetRecord()
                        begin
                            if not GLAcc.Get(GLEntry2."G/L Account No.") then
                                Clear(GLAcc);

                            // Start kvs003.sk
                            if CountBalAcc > NoOfBalAccPrinted then begin
                                if not PrintNavigate then begin
                                    PrintLine := true;
                                    PrintBalAcc := '>>> Navigate';
                                    PrintNavigate := true;
                                end else
                                    PrintLine := false;
                            end else begin
                                PrintBalAcc := '>>> ' + GLEntry2."G/L Account No." + ' ' + GLAcc.Name;
                                // Stop kvs003.sk

                                i := 0;
                                PrintLine := true;
                                if ShwoBalAcc > 0 then
                                    repeat
                                        i := i + 1;
                                        if BalanceAcc[i] = GLEntry2."G/L Account No." then
                                            PrintLine := false;
                                    until (i = ShwoBalAcc) or not PrintLine;

                                if PrintLine then begin
                                    if ShwoBalAcc = ArrayLen(BalanceAcc) then
                                        Error(Text71150, Format(ArrayLen(BalanceAcc)));
                                    ShwoBalAcc := ShwoBalAcc + 1;
                                    BalanceAcc[ShwoBalAcc] := GLEntry2."G/L Account No.";
                                end;
                                // Start kvs003.sk
                            end;
                            // Stop kvs003.sk
                        end;

                        trigger OnPreDataItem()
                        begin
                            GLEntry2.SetFilter(GLEntry2."Entry No.", '<>%1', GLEntry1."Entry No.");
                            GLEntry2.SetFilter("G/L Account No.", '<>%1', GLEntry1."G/L Account No.");

                            ShwoBalAcc := 0;
                            Clear(BalanceAcc);

                            // Start kvs003.sk
                            CountBalAcc := GLEntry2.Count;
                            PrintNavigate := false;
                            // Stop kvs003.sk
                        end;
                    }

                    trigger OnAfterGetRecord()
                    begin
                        //start gl02.sst for RTC-Layout
                        if IsServiceTier then begin
                            GLAccBalance := GLAccBalance + Amount;
                            isClosingDate := false;
                            if ("Posting Date" = ClosingDate("Posting Date")) then
                                isClosingDate := true;
                        end;
                        //stop gl02.sst
                    end;

                    trigger OnPreDataItem()
                    begin
                        GLAccBalance := StartBalance;
                        CurrReport.CreateTotals(Amount, "Debit Amount", "Credit Amount", "VAT Amount");
                    end;
                }
                dataitem("Integer"; "Integer")
                {
                    DataItemTableView = SORTING(Number) WHERE(Number = CONST(1));
                    column(Text71153__________G_L_Account__Name; Text71153 + ' ' + "G/L Account".Name)
                    {
                    }
                    column(GLEntry1__VAT_Amount__Control46; GLEntry1."VAT Amount")
                    {
                    }
                    column(GLEntry1__Debit_Amount__Control43; GLEntry1."Debit Amount")
                    {
                    }
                    column(GLEntry1__Credit_Amount__Control44; GLEntry1."Credit Amount")
                    {
                    }
                    column(StartBalance___GLEntry1_Amount; StartBalance + GLEntry1.Amount)
                    {
                    }
                    column(GLAccBalanceTotal; GLAccBalance)
                    {
                    }
                    column(Integer_Number; Number)
                    {
                    }

                    trigger OnAfterGetRecord()
                    begin
                        if (GLEntry1."Debit Amount" = 0) and
                           (GLEntry1."Credit Amount" = 0) and
                           ((StartBalance = 0) or
                           not PrintAllWithBalance)
                        then
                            CurrReport.Skip;
                    end;
                }

                trigger OnAfterGetRecord()
                begin
                    CurrReport.PrintOnlyIfDetail := not (PrintAllWithBalance and (StartBalance <> 0));

                    //start gl002.sst
                    PrintDetails := false;
                    if IsServiceTier then begin
                        if PrintAllWithBalance and (StartBalance <> 0) then
                            PrintDetails := true;
                    end;
                    //stop gl002.sst
                end;
            }

            trigger OnAfterGetRecord()
            begin
                StartBalance := 0;
                if GLAccDateFilter <> '' then
                    if GetRangeMin("Date Filter") <> 0D then begin
                        SetRange("Date Filter", 0D, ClosingDate(GetRangeMin("Date Filter") - 1));
                        CalcFields("Net Change");
                        StartBalance := "Net Change";
                        SetFilter("Date Filter", GLAccDateFilter);
                    end;
            end;

            trigger OnPreDataItem()
            begin
                CurrReport.NewPagePerRecord := PrintOnlyOnePerPage;
            end;
        }
    }

    requestpage
    {
        SaveValues = true;

        layout
        {
            area(content)
            {
                group(Optionen)
                {
                    Caption = 'Options';
                    field(PrintOnlyOnePerPage; PrintOnlyOnePerPage)
                    {
                        Caption = 'New Page per Account';
                    }
                    field(PrintAllWithBalance; PrintAllWithBalance)
                    {
                        Caption = 'Include G/L Accs. That Have a Balance Only';
                        MultiLine = true;
                    }
                    field(PrintUltimoLedger; PrintUltimoLedger)
                    {
                        Caption = 'Include Closing Entries Within the Period';
                        MultiLine = true;
                    }
                    field(WithBalAcc; WithBalAcc)
                    {
                        Caption = 'With Bal. Accounts';
                        MultiLine = true;
                    }
                    field(NoOfBalAccPrinted; NoOfBalAccPrinted)
                    {
                        Caption = 'No. of Balance Accounts';
                    }
                }
            }
        }

        actions
        {
        }

        trigger OnOpenPage()
        begin
            // Start kvs003.sk
            NoOfBalAccPrinted := 20;
            // Stop kvs003.sk
        end;
    }

    labels
    {
    }

    trigger OnPreReport()
    begin
        GLAccFilter := "G/L Account".GetFilters;
        GLAccDateFilter := "G/L Account".GetFilter("Date Filter");
    end;

    var
        GLAccDateFilter: Text[30];
        GLAccFilter: Text[250];
        GLAccBalance: Decimal;
        StartBalance: Decimal;
        PrintOnlyOnePerPage: Boolean;
        PrintAllWithBalance: Boolean;
        PrintUltimoLedger: Boolean;
        Cust: Record Customer;
        Vend: Record Vendor;
        GLAcc: Record "G/L Account";
        WithBalAcc: Boolean;
        BalanceAcc: array[400] of Code[20];
        ShwoBalAcc: Integer;
        i: Integer;
        PrintLine: Boolean;
        Text71150: Label 'The maximum of balance accounts is limited to %1!';
        Text71151: Label '>>> Vendor:';
        Text71152: Label '>>> Customer:';
        Text71153: Label 'TOTAL';
        isClosingDate: Boolean;
        PrintDetails: Boolean;
        Sachkonto___Kontoblatt_mit_GegenkontoCaptionLbl: Label 'Detail Trial Balance with Bal. Account';
        CurrReport_PAGENOCaptionLbl: Label 'Seite';
        Periode_CaptionLbl: Label 'Period:';
        "Es_sind_auch_Konten_aufgeführt__welche_nur_einen_Saldo_haben_CaptionLbl": Label 'This also includes G/L accounts that only have a balance.';
        "Dieser_Bericht_enthält_auch_Ultimoposten_innerhalb_der_Periode_CaptionLbl": Label 'This report also includes closing entries within the period.';
        BewegungCaptionLbl: Label 'Net Change';
        GLEntry1__Debit_Amount__Control33CaptionLbl: Label 'Debit';
        GLEntry1__Credit_Amount__Control34CaptionLbl: Label 'Credit';
        GLAccBalanceCaptionLbl: Label 'Balance';
        GLEntry1__VAT_Amount_CaptionLbl: Label 'Continued';
        GLEntry1__VAT_Amount__Control38CaptionLbl: Label 'Continued';
        CountBalAcc: Integer;
        PrintBalAcc: Text[250];
        PrintNavigate: Boolean;
        NoOfBalAccPrinted: Integer;
}

