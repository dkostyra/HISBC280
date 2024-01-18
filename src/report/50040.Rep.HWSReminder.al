report 50040 "HISHWS - Reminder"
{
    // -----------------------------------------------------
    // (c) gbedv, OPplus, All rights reserved
    // 
    // No.  Date       changed
    // -----------------------------------------------------
    // EXT  01.11.08   Extended Application (Extension)
    //                 - Allow Reminder for vendor entries
    // EDOC 01.06.14   OPplus EDOC
    // -----------------------------------------------------
    // 
    // 
    // ---------------------------------------------------------------
    // KUMAvision AG
    // Module : KUMAvision Framework (KFW)
    // ---------------------------------------------------------------
    // Dev  Name
    // ---------------------------------------------------------------
    // stw  STephan Weidmann
    // TMI  Thomas Milz
    // ---------------------------------------------------------------
    // No. Date        DEV  ToDo         Description
    // ---------------------------------------------------------------
    // 01  2015-01-13  TMI  KT554        Report optimization / Integrate CI Layout
    //                                   - Redesign MainTable and Dataitems used
    //                                   - Using unique naming of fields in Dataset
    //                                   - layout corrected/improved
    //                                   - unique field names in header part of the dataset
    //                                   - unique tablix naming in layout
    //                                   - use text blocks for address fields
    //                                   - restruct dateset to
    //                                     - pass header fields only once per doc. copy
    //                                     - separate different line blocks
    // 02  2015-01-26  TMI  674          Use document texts from new table "Document Text Translation"
    // 003 2015-08-19  stw  868          Delete Name4 Fields and Decrease Addr Array from 11 to 10
    // 004 2015-11-18  stw  934          ECM Bridge (Document ID + LAyout (GetData9,1)
    // 005 2015-12-09  TMI               Layout optimized to prevent empty page/Sync
    // 006 2016-03-10  TMI  1107         Remove no longer required auxiliary fields/code in layout
    // 007 2016-04-05  MFS  1157         Check SingleInstance for PrintOnNotePaper
    // 008 2016-04-05  mr   1170         DocId only if NAS is printing
    // 009 2016-05-03  tmi  1196         sync DataSet/Layout R117/R122
    // Note:
    // Layout of report 117 and 122 is syncronized. Keep so!
    // 
    // ---------------------------------------------------------------
    // KUMAVISION
    // ECMModule
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-12-20  stw     1594         Implemented ECM Back Again
    // 
    // ---------------------------------------------------------------
    // KUMAVISION AG
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2017-12-14  stw     47           Merge CU26 (Updated Version List only)
    // 002 2018-04-25  nu      84           Layoutadaption
    // 003 2018-05-11  nu      98           Print "Job. No." instead of "Document Type"
    // 004 2019-11-25  nu      934          Layoutadaption
    // 005 2019-12-09  nu      934          Layoutadaption
    // 006 2019-12-13  nu      934          Print Reminder Level instead of "Job. No."
    // 007 2020-06-09  stw     1222         HIS: All Fonts "Calibri", Footer left/right 5-7 added. In Layout, Center Foots deactivated, Layout Changed
    // 
    // 
    // ---------------------------------------------------------------
    // HÖRMANN INFORMATIONSSYSTEME GmbH
    // ---------------------------------------------------------------
    // No. Update  Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 HIS109  2020-08-12  DAKO    100057653    New Function "CheckCompanyLocationLanguage"
    DefaultLayout = RDLC;
    RDLCLayout = './src/layout/HWSReminder.rdlc';

    Caption = 'Reminder';
    PreviewMode = PrintLayout;

    dataset
    {
        dataitem("Issued Reminder Header"; "Issued Reminder Header")
        {
            DataItemTableView = SORTING("No.");
            RequestFilterFields = "No.";
            RequestFilterHeading = 'Reminder';
            column(DocType; 1)
            {
            }
            column(DocHeader_No; "No.")
            {
            }
            column(OutputNo; 1)
            {
            }
            column(DocumentID; DocumentID)
            {
            }
            dataitem(StaticDocData; "Integer")
            {
                DataItemTableView = SORTING(Number) WHERE(Number = CONST(1));
                column(NoOfCopies; 1)
                {
                }
                column(PrintOnNote; Format(PrintOnNotePaper, 0, 2))
                {
                }
                column(CopyText; '')
                {
                }
                column(ContinuedCaption; ContinuedCaptionLbl)
                {
                }
                column(CompanyAddrBlockLeft; ReportUtils.GetAddrBlockFromArray(CompanyAddrLeft))
                {
                }
                column(CompanyAddrBlockRight; ReportUtils.GetAddrBlockFromArray(CompanyAddrRight))
                {
                }
                column(DestAddrBlock; ReportUtils.GetAddrBlockFromArray(CustAddr))
                {
                }
                column(FooterLogo; CompanyLocation."Footer Logo")
                {
                }
                column(FooterText_Left1; CompanyLocation."Footer Text Left 1")
                {
                }
                column(FooterText_Left2; CompanyLocation."Footer Text Left 2")
                {
                }
                column(FooterText_Left3; CompanyLocation."Footer Text Left 3")
                {
                }
                column(FooterText_Left4; CompanyLocation."Footer Text Left 4")
                {
                }
                column(FooterText_Left5; CompanyLocation."Footer Text Left 5")
                {
                }
                column(FooterText_Left6; CompanyLocation."Footer Text Left 6")
                {
                }
                column(FooterText_Left7; CompanyLocation."Footer Text Left 7")
                {
                }
                column(FooterText_Left8; CompanyLocation."Footer Text Left 8")
                {
                }
                column(FooterText_Left9; CompanyLocation."Footer Text Left 9")
                {
                }
                column(FooterText_CenterLeft1; CompanyLocation."Footer Text Center-Left 1")
                {
                }
                column(FooterText_CenterLeft2; CompanyLocation."Footer Text Center-Left 2")
                {
                }
                column(FooterText_CenterLeft3; CompanyLocation."Footer Text Center-Left 3")
                {
                }
                column(FooterText_CenterLeft4; CompanyLocation."Footer Text Center-Left 4")
                {
                }
                column(FooterText_CenterLeft5; CompanyLocation."Footer Text Center-Left 5")
                {
                }
                column(FooterText_CenterLeft6; CompanyLocation."Footer Text Center-Left 6")
                {
                }
                column(FooterText_CenterLeft7; CompanyLocation."Footer Text Center-Left 7")
                {
                }
                column(FooterText_CenterRight1; CompanyLocation."Footer Text Center-Right 1")
                {
                }
                column(FooterText_CenterRight2; CompanyLocation."Footer Text Center-Right 2")
                {
                }
                column(FooterText_CenterRight3; CompanyLocation."Footer Text Center-Right 3")
                {
                }
                column(FooterText_CenterRight4; CompanyLocation."Footer Text Center-Right 4")
                {
                }
                column(FooterText_CenterRight5; CompanyLocation."Footer Text Center-Right 5")
                {
                }
                column(FooterText_CenterRight6; CompanyLocation."Footer Text Center-Right 6")
                {
                }
                column(FooterText_CenterRight7; CompanyLocation."Footer Text Center-Right 7")
                {
                }
                column(FooterText_Right1; CompanyLocation."Footer Text Right 1")
                {
                }
                column(FooterText_Right2; CompanyLocation."Footer Text Right 2")
                {
                }
                column(FooterText_Right3; CompanyLocation."Footer Text Right 3")
                {
                }
                column(FooterText_Right4; CompanyLocation."Footer Text Right 4")
                {
                }
                column(FooterText_Right5; CompanyLocation."Footer Text Right 5")
                {
                }
                column(FooterText_Right6; CompanyLocation."Footer Text Right 6")
                {
                }
                column(FooterText_Right7; CompanyLocation."Footer Text Right 7")
                {
                }
                column(FooterText_Right8; CompanyLocation."Footer Text Right 8")
                {
                }
                column(FooterText_Right9; CompanyLocation."Footer Text Right 9")
                {
                }
                column(PageCaption; PageCaptionLbl)
                {
                }
                column(DocDateCaption; DocDateCaptionLbl)
                {
                }
                column(DocCaption; DocCaption)
                {
                }
                column(DocNoCaption; DocNoCaptionLbl)
                {
                }
                column(CustVendNoCaption; "Issued Reminder Header".FieldCaption("Customer No."))
                {
                }
                column(ExtDocNoCaption; '')
                {
                }
                column(YourReferenceCaption; YourReferenceCaption)
                {
                }
                column(YourVATNoCaption; YourVATNoCaption)
                {
                }
                column(SalesPurchPersonNameCaption; '')
                {
                }
                column(ClerkNameCaption; ClerkCaptionLbl)
                {
                }
                column(PhoneNoCaption; PhoneNoCaptionLbl)
                {
                }
                column(FaxNoCaption; FaxNoCaptionLbl)
                {
                }
                column(EmailCaption; EmailCaptionLbl)
                {
                }
                column(ShowReminderInfo; 0)
                {
                }
                column(DocHeader_ReminderLevelCaption; "Issued Reminder Header".FieldCaption("Reminder Level"))
                {
                }
                column(DocHeader_ReminderLevel; "Issued Reminder Header"."Reminder Level")
                {
                }
                column(DocHeader_ReminderTermsCodeCaption; "Issued Reminder Header".FieldCaption("Reminder Terms Code"))
                {
                }
                column(DocHeader_ReminderTermsCode; "Issued Reminder Header"."Reminder Terms Code")
                {
                }
                column(DocHeader_PostInterestCaption; '')
                {
                }
                column(DocHeader_PostInterest; '')
                {
                }
                column(DocHeader_PostAdditionalFeeCaption; '')
                {
                }
                column(DocHeader_PostAddFee; '')
                {
                }
                column(DocHeader_PostAdditionalFeePerLineCaption; '')
                {
                }
                column(DocHeader_Post_AddFeePerLine; '')
                {
                }
                column(DocHeader_FinChargeTermsCodeCaption; "Issued Reminder Header".FieldCaption("Fin. Charge Terms Code"))
                {
                }
                column(DocHeader_FinChargeTermsCode; "Issued Reminder Header"."Fin. Charge Terms Code")
                {
                }
                column(HomePageCaption; HomePageCaptionLbl)
                {
                }
                column(SenderWindow; SenderWindow)
                {
                }
                column(DocDate; Format("Issued Reminder Header"."Document Date", 0, 4))
                {
                }
                column(DocHeader_CustVendNo; "Issued Reminder Header"."Customer No.")
                {
                }
                column(DocHeader_ExtDocNo; '')
                {
                }
                column(DocHeader_YourReference; "Issued Reminder Header"."Your Reference")
                {
                }
                column(DocHeader_VATRegistrationNo; "Issued Reminder Header"."VAT Registration No.")
                {
                }
                column(SalesPurchPerson_Name; '')
                {
                }
                column(ClerkName; ClerkName)
                {
                }
                column(ClerkPhone; ClerkPhone)
                {
                }
                column(ClerkFax; ClerkFax)
                {
                }
                column(ClerkMail; ClerkMail)
                {
                }
                column(CompanyInfo_HomePage; CompanyInfo."Home Page")
                {
                }
                column(VATRegNoCaption; VATRegNoCaptionLbl)
                {
                }
                column(CompanyInfoVATRegNo; CompanyInfo."VAT Registration No.")
                {
                }
                column(DueDateCaption; DueDateCaptionLbl)
                {
                }
                column(DueDate_ReminderHdr; Format("Issued Reminder Header"."Due Date"))
                {
                }
                column(PostingDateCaption; PostingDateCaptionLbl)
                {
                }
                column(PostingDate_ReminderHdr; Format("Issued Reminder Header"."Posting Date"))
                {
                }
                column(CompanyInfoBankAccountNo; CompanyInfo."Bank Account No.")
                {
                }
                column(CompanyInfoBankName; CompanyInfo."Bank Name")
                {
                }
                column(CompanyInfoGiroNo; CompanyInfo."Giro No.")
                {
                }
                column(VATAmountCaption; VATAmountCaptionLbl)
                {
                }
                column(VATBaseCaption; VATBaseCaptionLbl)
                {
                }
                column(VATCaption; VATPercentCaptionLbl)
                {
                }
                column(TotalCaption; TotalCaptionLbl)
                {
                }
                column(BankAccountNoCaption; BankAccountNoCaptionLbl)
                {
                }
                column(BankNameCaption; BankNameCaptionLbl)
                {
                }
                column(GiroNoCaption; GiroNoCaptionLbl)
                {
                }
                dataitem(HeaderDimension; "Integer")
                {
                    DataItemLinkReference = "Issued Reminder Header";
                    DataItemTableView = SORTING(Number) WHERE(Number = CONST(1));
                    column(HeaderDim_Text; DimText)
                    {
                    }
                    column(HeaderDim_Caption; HeaderDim_CaptionLbl)
                    {
                    }

                    trigger OnPreDataItem()
                    begin
                        if not ShowInternalInfo then
                            CurrReport.Break;

                        // start kfw001.tmi
                        if not DimSetEntry.FindSet then
                            CurrReport.Break;
                        DimText := '';
                        repeat
                            if DimText = '' then
                                DimText := StrSubstNo('%1 - %2', DimSetEntry."Dimension Code", DimSetEntry."Dimension Value Code")
                            else
                                DimText := StrSubstNo('%1; %2 - %3', DimText, DimSetEntry."Dimension Code", DimSetEntry."Dimension Value Code");
                        until DimSetEntry.Next = 0;
                        // stop kfw01.tmi
                    end;
                }
                dataitem(HeaderErrorCounter; "Integer")
                {
                    DataItemTableView = SORTING(Number);
                    column(HeaderError_Number; Number)
                    {
                    }
                    column(HeaderError_Text; '')
                    {
                    }
                    column(HeaderError_Caption; WarningCaptionLbl)
                    {
                    }

                    trigger OnPreDataItem()
                    begin
                        // Dummy DataItem to Sync Layout
                        SetRange(Number, 1, 0);
                    end;
                }
                dataitem("Issued Reminder Line"; "Issued Reminder Line")
                {
                    DataItemLink = "Reminder No." = FIELD("No.");
                    DataItemLinkReference = "Issued Reminder Header";
                    DataItemTableView = SORTING("Reminder No.", "Line No.");
                    column(DocLine_No; "Line No.")
                    {
                    }
                    column(DocLine_LineType; LineType)
                    {
                    }
                    column(RemainingAmt_ReminderLine; "Remaining Amount")
                    {
                        AutoFormatExpression = GetCurrencyCodeFromHeader;
                        AutoFormatType = 1;
                    }
                    column(DocLine_Description; Description)
                    {
                    }
                    column(DocLine_Type; Format("Issued Reminder Line".Type, 0, 2))
                    {
                    }
                    column(DocDate_ReminderLine; Format("Document Date"))
                    {
                    }
                    column(DocNo_ReminderLine; "Document No.")
                    {
                    }
                    column(DueDate_ReminderLine; Format("Due Date"))
                    {
                    }
                    column(OriginalAmt_ReminderLine; "Original Amount")
                    {
                        AutoFormatExpression = GetCurrencyCodeFromHeader;
                        AutoFormatType = 1;
                    }
                    column(DocType_ReminderLine; "Document Type")
                    {
                    }
                    column(No_ReminderLine; "No.")
                    {
                    }
                    column(NNCInterestAmount; NNC_InterestAmount)
                    {
                    }
                    column(TotalText; TotalText)
                    {
                    }
                    column(NNCTotal; NNC_Total)
                    {
                    }
                    column(TotalInclVATText; TotalInclVATText)
                    {
                    }
                    column(NNCVATAmount; NNC_VATAmount)
                    {
                    }
                    column(NNCTotalInclVAT; NNC_TotalInclVAT)
                    {
                    }
                    column(InterestAmountCaption; InterestAmountCaptionLbl)
                    {
                    }
                    column(RemainingAmt_ReminderLineCaption; FieldCaption("Remaining Amount"))
                    {
                    }
                    column(DocNo_ReminderLineCaption; InvoiceNoCaptionLbl)
                    {
                    }
                    column(InvoiceDate_ReminderLineCaption; InvoiceDateCaptionLbl)
                    {
                    }
                    column(OriginalAmt_ReminderLineCaption; FieldCaption("Original Amount"))
                    {
                    }
                    column(DocType_ReminderLineCaption; FieldCaption("Document Type"))
                    {
                    }
                    column(Interest; Interest)
                    {
                    }
                    column(ReminderLevel_ReminderLine; "No. of Reminders")
                    {
                    }
                    column(ReminderLevel_ReminderLineCaption; ReminderLevelCaptionLbl)
                    {
                    }
                    dataitem(LineErrorCounter; "Integer")
                    {
                        DataItemTableView = SORTING(Number);
                        column(LineError_Number; Number)
                        {
                        }
                        column(LineError_Text; '')
                        {
                        }
                        column(LineError_TextCaption; WarningCaptionLbl)
                        {
                        }

                        trigger OnPreDataItem()
                        begin
                            // Dummy DataItem to Sync Layout
                            SetRange(Number, 1, 0);
                        end;
                    }

                    trigger OnAfterGetRecord()
                    var
                        CustLedgerEntryLoc: Record "Cust. Ledger Entry";
                    begin
                        // start kfw001.tmi
                        if (LineType = 1) and (Type <> Type::" ") then
                            LineType := 2;
                        if (LineType = 2) and ("Line No." >= EndLineNo) then
                            LineType := 3;
                        if (LineType = 3) and (Type <> Type::" ") then
                            LineType := 4;
                        if (LineType = 4) and (Type = Type::" ") then
                            LineType := 5;
                        if not ShowInternalInfo then
                            "No." := '';
                        if ("Line Type" = "Line Type"::"Not Due") and not ShowNotDueAmounts then
                            CurrReport.Skip;

                        if LineType = 2 then begin
                            // stop kfw001.tmi

                            VATAmountLine.Init;
                            VATAmountLine."VAT Identifier" := "VAT Identifier";
                            VATAmountLine."VAT Calculation Type" := "VAT Calculation Type";
                            VATAmountLine."Tax Group Code" := "Tax Group Code";
                            VATAmountLine."VAT %" := "VAT %";
                            VATAmountLine."VAT Base" := Amount;
                            VATAmountLine."VAT Amount" := "VAT Amount";
                            VATAmountLine."Amount Including VAT" := Amount + "VAT Amount";
                            VATAmountLine."VAT Clause Code" := "VAT Clause Code";
                            VATAmountLine.InsertLine;

                            case Type of
                                Type::"G/L Account":
                                    "Remaining Amount" := Amount;
                                Type::"Line Fee":
                                    "Remaining Amount" := Amount;
                                Type::"Customer Ledger Entry":
                                    ReminderInterestAmount := Amount;
                                // gbedv EXT -------------------------------------------------- BEGIN
                                Type::"6":
                                    ReminderInterestAmount := Amount;
                            // gbedv EXT -------------------------------------------------- END
                            end;

                            NNC_InterestAmountTotal += ReminderInterestAmount;
                            NNC_RemainingAmountTotal += "Remaining Amount";
                            NNC_VATAmountTotal += "VAT Amount";

                            NNC_InterestAmount :=
                              (NNC_InterestAmountTotal + NNC_VATAmountTotal + "Issued Reminder Header"."Additional Fee" -
                                AddFeeInclVAT + "Issued Reminder Header"."Add. Fee per Line" - AddFeePerLineInclVAT) /
                              (VATInterest / 100 + 1);
                            NNC_Total := NNC_RemainingAmountTotal + NNC_InterestAmountTotal;
                            NNC_VATAmount := NNC_VATAmountTotal;
                            NNC_TotalInclVAT := NNC_RemainingAmountTotal + NNC_InterestAmountTotal + NNC_VATAmountTotal;
                            // start kfw001.tmi
                        end;
                        // stop kfw001.tmi
                        // start kvs003.nu
                        JobNo := '';
                        if "Job No." <> '' then begin
                            JobNo := "Job No.";
                        end else begin
                            if "OPP Entry Type" = "OPP Entry Type"::"Customer Ledger Entry" then begin
                                CustLedgerEntryLoc.Get("Entry No.");
                                JobNo := CustLedgerEntryLoc."Job No.";
                            end;
                        end;
                        // stop kvs003.nu
                    end;

                    trigger OnPreDataItem()
                    begin
                        if Find('-') then begin
                            StartLineNo := 0;
                            repeat
                                Continue := Type = Type::" ";
                                StartLineNo := "Line No.";
                            until (Next = 0) or not Continue;
                        end;

                        if FindLast then begin
                            EndLineNo := "Line No." + 1;
                            repeat
                                // gbedv EXT -------------------------------------------------- BEGIN
                                //    Continue := NOT ShowNotDueAmounts AND ("No. of Reminders" = 0) AND (Type = Type::"Customer Ledger Entry") OR (Type = Type::" ");
                                Continue := ("No. of Reminders" = 0) and ((Type = Type::"Customer Ledger Entry") or (Type = Type::" ") or (Type = Type::"6"));
                                // gbedv EXT -------------------------------------------------- END
                                if Continue then
                                    EndLineNo := "Line No.";
                            until (Next(-1) = 0) or not Continue;
                        end;

                        VATAmountLine.DeleteAll;
                        // start kfw001.tmi
                        //SETFILTER("Line No.",'<%1',EndLineNo);
                        LineType := 1;
                        // stop kfw001.tmi
                        CurrReport.CreateTotals("Remaining Amount", "VAT Amount", ReminderInterestAmount);
                    end;
                }
                dataitem(VATCounter; "Integer")
                {
                    DataItemTableView = SORTING(Number);
                    column(VATAmtLineAmtInclVAT; VATAmountLine."Amount Including VAT")
                    {
                        AutoFormatExpression = "Issued Reminder Line".GetCurrencyCodeFromHeader;
                        AutoFormatType = 1;
                    }
                    column(VALVATAmount; VALVATAmount)
                    {
                        AutoFormatExpression = "Issued Reminder Line".GetCurrencyCodeFromHeader;
                        AutoFormatType = 1;
                    }
                    column(VALVATBase; VALVATBase)
                    {
                        AutoFormatExpression = "Issued Reminder Line".GetCurrencyCodeFromHeader;
                        AutoFormatType = 1;
                    }
                    column(VATAmountLineVAT; VATAmountLine."VAT %")
                    {
                    }
                    column(AmountIncludingVATCaption; AmountIncludingVATCaptionLbl)
                    {
                    }
                    column(VATAmtSpecificationCaption; VATAmtSpecificationCaptionLbl)
                    {
                    }
                    column(VALVATBaseCaption; VATBaseCaptionLbl)
                    {
                    }

                    trigger OnAfterGetRecord()
                    begin
                        VATAmountLine.GetLine(Number);
                        VALVATBase := VATAmountLine."Amount Including VAT" / (1 + VATAmountLine."VAT %" / 100);
                        VALVATAmount := VATAmountLine."Amount Including VAT" - VALVATBase;
                    end;

                    trigger OnPreDataItem()
                    begin
                        if VATAmountLine.GetTotalVATAmount = 0 then
                            CurrReport.Break;

                        SetRange(Number, 1, VATAmountLine.Count);

                        VALVATBase := 0;
                        VALVATAmount := 0;
                    end;
                }
                dataitem(VATClauseEntryCounter; "Integer")
                {
                    DataItemTableView = SORTING(Number);
                    column(VATClause_VATIdentifier; VATAmountLine."VAT Identifier")
                    {
                    }
                    column(VATClause_Code; VATAmountLine."VAT Clause Code")
                    {
                    }
                    column(VATClause_Description; VATClause.Description)
                    {
                    }
                    column(VATClause_Description2; VATClause."Description 2")
                    {
                    }
                    column(VATClause_VATAmount; VATAmountLine."VAT Amount")
                    {
                        AutoFormatExpression = "Issued Reminder Header"."Currency Code";
                        AutoFormatType = 1;
                    }
                    column(VATClause_Caption; VATClauseCaptionLbl)
                    {
                    }
                    column(VATClause_VATIdentifierCaption; VATIdentifierCaptionLbl)
                    {
                    }
                    column(VATClause_VATAmtCaption; VATAmountCaptionLbl)
                    {
                    }

                    trigger OnAfterGetRecord()
                    begin
                        VATAmountLine.GetLine(Number);
                        if not VATClause.Get(VATAmountLine."VAT Clause Code") then
                            CurrReport.Skip;
                        VATClause.TranslateDescription("Issued Reminder Header"."Language Code");
                    end;

                    trigger OnPreDataItem()
                    begin
                        Clear(VATClause);
                        SetRange(Number, 1, VATAmountLine.Count);
                        CurrReport.CreateTotals(VATAmountLine."VAT Amount");
                    end;
                }
                dataitem(VATCounterLCY; "Integer")
                {
                    DataItemTableView = SORTING(Number);
                    column(VALExchRate; VALExchRate)
                    {
                    }
                    column(VALSpecLCYHeader; VALSpecLCYHeader)
                    {
                    }
                    column(VALVATAmountLCY; VALVATAmountLCY)
                    {
                        AutoFormatType = 1;
                    }
                    column(VALVATBaseLCY; VALVATBaseLCY)
                    {
                        AutoFormatType = 1;
                    }
                    column(VALVATBaseLCYCaption; VATBaseCaptionLbl)
                    {
                    }

                    trigger OnAfterGetRecord()
                    begin
                        VATAmountLine.GetLine(Number);

                        VALVATBaseLCY := Round(VATAmountLine."Amount Including VAT" / (1 + VATAmountLine."VAT %" / 100) / CurrFactor);
                        VALVATAmountLCY := Round(VATAmountLine."Amount Including VAT" / CurrFactor - VALVATBaseLCY);
                    end;

                    trigger OnPreDataItem()
                    begin
                        if (not GLSetup."Print VAT specification in LCY") or
                           ("Issued Reminder Header"."Currency Code" = '') or
                           (VATAmountLine.GetTotalVATAmount = 0)
                        then
                            CurrReport.Break;

                        SetRange(Number, 1, VATAmountLine.Count);

                        VALVATBaseLCY := 0;
                        VALVATAmountLCY := 0;

                        if GLSetup."LCY Code" = '' then
                            VALSpecLCYHeader := Text011 + Text012
                        else
                            VALSpecLCYHeader := Text011 + Format(GLSetup."LCY Code");

                        CurrExchRate.FindCurrency("Issued Reminder Header"."Posting Date", "Issued Reminder Header"."Currency Code", 1);
                        CustEntry.SetRange("Customer No.", "Issued Reminder Header"."Customer No.");
                        CustEntry.SetRange("Document Type", CustEntry."Document Type"::Reminder);
                        CustEntry.SetRange("Document No.", "Issued Reminder Header"."No.");
                        if CustEntry.FindFirst then begin
                            CustEntry.CalcFields("Amount (LCY)", Amount);
                            CurrFactor := 1 / (CustEntry."Amount (LCY)" / CustEntry.Amount);
                            VALExchRate := StrSubstNo(Text013, Round(1 / CurrFactor * 100, 0.000001), CurrExchRate."Exchange Rate Amount");
                        end else begin
                            CurrFactor := CurrExchRate.ExchangeRate("Issued Reminder Header"."Posting Date", "Issued Reminder Header"."Currency Code");
                            VALExchRate := StrSubstNo(Text013, CurrExchRate."Relational Exch. Rate Amount", CurrExchRate."Exchange Rate Amount");
                        end;
                    end;
                }
            }

            trigger OnAfterGetRecord()
            var
                GLAcc: Record "G/L Account";
                CustPostingGroup: Record "Customer Posting Group";
                VATPostingSetup: Record "VAT Posting Setup";
                _KFWLoc_: Boolean;
                DocumentDispSingleInstanceLoc: Codeunit "Document Disp. SingleInstance";
            begin
                CurrReport.Language := Language.GetLanguageID("Language Code");
                // HIS109.Dako++
                CheckCompanyLocationLanguage("Language Code");
                // HIS109.Dako--
                //
                // start KFW002.tmi
                // start kvs004.nu
                //DocTextTranslation.GetLanguage("Language Code");
                // stop kvs004.nu
                // stop KFW002.tmi

                // Start TKFW007.MFS
                if DocumentDispSingleInstanceLoc.GetPrintWithLogo then begin
                    PrintOnNotePaper := false;
                end;
                // Stop TKFW007.MFS

                /*  // HIS092.dako
                // start kfw001.tmi
                IF NOT PrintOnNotePaper THEN BEGIN
                  CASE SalesSetup."Logo Position on Documents" OF
                    SalesSetup."Logo Position on Documents"::Left,
                    SalesSetup."Logo Position on Documents"::Center:
                      BEGIN
                        FormatAddrCodeunit.Company(CompanyAddrRight,CompanyInfo);
                      END;
                    SalesSetup."Logo Position on Documents"::Right,
                    SalesSetup."Logo Position on Documents"::"No Logo":
                      BEGIN
                        FormatAddrCodeunit.Company(CompanyAddrLeft,CompanyInfo);
                      END;
                  END;
                END;
                */  // HIS092.dako
                    // start kvs005.nu
                if SenderWindow = '' then begin
                    SenderWindow := CompanyInfo."Letter Short Address";
                end;
                // stop kvs005.nu

                if PrintOnNotePaper then
                    Clear(CompanyInfo.Picture);
                // stop kfw001.tmi

                DimSetEntry.SetRange("Dimension Set ID", "Dimension Set ID");

                FormatAddrCodeunit.IssuedReminder(CustAddr, "Issued Reminder Header");
                if "Your Reference" = '' then
                    YourReferenceCaption := ''
                else
                    YourReferenceCaption := FieldCaption("Your Reference");

                if "VAT Registration No." = '' then
                    YourVATNoCaption := ''
                else
                    YourVATNoCaption := FieldCaption("VAT Registration No.");

                if "Currency Code" = '' then begin
                    GLSetup.TestField("LCY Code");
                    TotalText := StrSubstNo(Text000, GLSetup."LCY Code");
                    TotalInclVATText := StrSubstNo(Text001, GLSetup."LCY Code");
                end else begin
                    TotalText := StrSubstNo(Text000, "Currency Code");
                    TotalInclVATText := StrSubstNo(Text001, "Currency Code");
                end;

                // start kfw001.tmi
                //CurrReport.PAGENO := 1;
                // stop kfw001.tmi
                if not CurrReport.Preview then begin
                    if LogInteraction then
                        SegManagement.LogDocument(
                          8, "No.", 0, 0, DATABASE::Customer, "Customer No.", '', '', "Posting Description", '');
                    IncrNoPrinted;
                end;
                CalcFields("Additional Fee");
                CustPostingGroup.Get("Customer Posting Group");
                if GLAcc.Get(CustPostingGroup."Additional Fee Account") then begin
                    VATPostingSetup.Get("VAT Bus. Posting Group", GLAcc."VAT Prod. Posting Group");
                    AddFeeInclVAT := "Additional Fee" * (1 + VATPostingSetup."VAT %" / 100);
                end else
                    AddFeeInclVAT := "Additional Fee";

                CalcFields("Add. Fee per Line");
                AddFeePerLineInclVAT := "Add. Fee per Line" + CalculateLineFeeVATAmount;

                CalcFields("Interest Amount", "VAT Amount");
                if ("Interest Amount" <> 0) and ("VAT Amount" <> 0) then begin
                    GLAcc.Get(CustPostingGroup."Interest Account");
                    VATPostingSetup.Get("VAT Bus. Posting Group", GLAcc."VAT Prod. Posting Group");
                    VATInterest := VATPostingSetup."VAT %";
                    Interest :=
                      ("Interest Amount" +
                       "VAT Amount" + "Additional Fee" - AddFeeInclVAT + "Add. Fee per Line" - AddFeePerLineInclVAT) / (VATInterest / 100 + 1);
                end else begin
                    Interest := "Interest Amount";
                    VATInterest := 0;
                end;

                TotalVATAmount := "VAT Amount";
                NNC_InterestAmountTotal := 0;
                NNC_RemainingAmountTotal := 0;
                NNC_VATAmountTotal := 0;
                NNC_InterestAmount := 0;
                NNC_Total := 0;
                NNC_VATAmount := 0;
                NNC_TotalInclVAT := 0;

                // START ECM001.stw
                StartArchiveDocumentToECM("Issued Reminder Header");
                // STOP ECM001.stw

                // start kvs004.nu
                case "Reminder Level" of
                    1:
                        begin
                            DocCaption := FirstReminderCaptionLbl;
                        end;
                    2:
                        begin
                            DocCaption := SecondReminderCaptionLbl;
                        end;
                    else begin
                        DocCaption := LastReminderCaptionLbl;
                    end;
                end;

                ClerkName := '';
                if UserSetup.Get(UserId) then begin
                    if Salesperson.Get(UserSetup."Salespers./Purch. Code") then begin
                        ClerkName := Salesperson.Name;
                        ClerkPhone := Salesperson."Phone No.";
                        ClerkFax := Salesperson."Fax No.";
                        ClerkMail := Salesperson."E-Mail";
                    end;
                end;
                if ClerkPhone = '' then begin
                    ClerkPhone := CompanyInfo."Phone No.";
                end;
                if ClerkFax = '' then begin
                    ClerkFax := CompanyInfo."Fax No.";
                end;
                if ClerkMail = '' then begin
                    ClerkMail := CompanyInfo."E-Mail";
                end;
                // stop kvs004.nu

            end;

            trigger OnPreDataItem()
            begin
                // start kfw001.tmi
                //CompanyInfo.GET;
                //FormatAddrCodeunit.Company(CompanyAddr,CompanyInfo);
                // stop kfw001.tmi
            end;
        }
        dataitem(StaticData; "Integer")
        {
            DataItemTableView = SORTING(Number) WHERE(Number = CONST(1));
            column(LogoPicture; CompanyInfo.Picture)
            {
            }
            column(LogoPos; LogoPos)
            {
            }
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
                    field(ShowInternalInfo; ShowInternalInfo)
                    {
                        Caption = 'Show Internal Information';
                    }
                    field(LogInteraction; LogInteraction)
                    {
                        Caption = 'Log Interaction';
                        Enabled = LogInteractionEnable;
                    }
                    field(PrintOnNotePaper; PrintOnNotePaper)
                    {
                        Caption = 'Print with Notepaper';
                    }
                    field(ShowNotDueAmounts; ShowNotDueAmounts)
                    {
                        Caption = 'Show Not Due Amounts';
                    }
                }
            }
        }

        actions
        {
        }

        trigger OnInit()
        begin
            LogInteractionEnable := true;
        end;

        trigger OnOpenPage()
        begin
            LogInteraction := SegManagement.FindInteractTmplCode(8) <> '';
            LogInteractionEnable := LogInteraction;
        end;
    }

    labels
    {
    }

    trigger OnInitReport()
    begin
        GLSetup.Get;
        CompanyInfo.Get;
        SalesSetup.Get;

        // start kfw001.tmi
        LogoPos := 0;
        // stop kfw001.tmi

        case SalesSetup."Logo Position on Documents" of
            SalesSetup."Logo Position on Documents"::"No Logo":
                ;
            SalesSetup."Logo Position on Documents"::Left:
                begin
                    // start kfw001.tmi
                    //CompanyInfo3.GET;
                    //CompanyInfo3.CALCFIELDS(Picture);
                    LogoPos := 1;
                    // stop kfw001.tmi
                end;
            SalesSetup."Logo Position on Documents"::Center:
                begin
                    // start kfw001.tmi
                    //CompanyInfo1.GET;
                    //CompanyInfo1.CALCFIELDS(Picture);
                    LogoPos := 2;
                    // stop kfw001.tmi
                end;
            SalesSetup."Logo Position on Documents"::Right:
                begin
                    // start kfw001.tmi
                    //CompanyInfo2.GET;
                    //CompanyInfo2.CALCFIELDS(Picture);
                    LogoPos := 3;
                    // stop kfw001.tmi
                end;
        end;

        // start kfw001.tmi
        if LogoPos > 0 then
            CompanyInfo.CalcFields(Picture);
        // stop kfw001.tmi

        // Start kvs007.nu
        CheckCompanyLocationAddr;
        // Stop kvs007.nu
    end;

    var
        Text000: Label 'Total %1';
        Text001: Label 'Total %1 Incl. VAT';
        Text002: Label 'Page %1';
        GLSetup: Record "General Ledger Setup";
        CompanyInfo: Record "Company Information";
        SalesSetup: Record "Sales & Receivables Setup";
        VATAmountLine: Record "VAT Amount Line" temporary;
        VATClause: Record "VAT Clause";
        DimSetEntry: Record "Dimension Set Entry";
        Language: Record Language;
        CurrExchRate: Record "Currency Exchange Rate";
        FormatAddrCodeunit: Codeunit "Format Address";
        SegManagement: Codeunit SegManagement;
        CustAddr: array[10] of Text[50];
        CompanyAddrLeft: array[10] of Text[50];
        YourVATNoCaption: Text[30];
        YourReferenceCaption: Text[35];
        TotalText: Text[50];
        TotalInclVATText: Text[50];
        ReminderInterestAmount: Decimal;
        EndLineNo: Integer;
        Continue: Boolean;
        DimText: Text;
        OldDimText: Text[75];
        ShowInternalInfo: Boolean;
        LogInteraction: Boolean;
        VALVATBaseLCY: Decimal;
        VALVATAmountLCY: Decimal;
        VALSpecLCYHeader: Text[80];
        VALExchRate: Text[50];
        CurrFactor: Decimal;
        Text011: Label 'VAT Amount Specification in ';
        Text012: Label 'Local Currency';
        Text013: Label 'Exchange rate: %1/%2';
        CustEntry: Record "Cust. Ledger Entry";
        AddFeeInclVAT: Decimal;
        AddFeePerLineInclVAT: Decimal;
        TotalVATAmount: Decimal;
        VATInterest: Decimal;
        VALVATBase: Decimal;
        VALVATAmount: Decimal;
        Interest: Decimal;
        NNC_InterestAmount: Decimal;
        NNC_Total: Decimal;
        NNC_VATAmount: Decimal;
        NNC_TotalInclVAT: Decimal;
        NNC_InterestAmountTotal: Decimal;
        NNC_RemainingAmountTotal: Decimal;
        NNC_VATAmountTotal: Decimal;
        StartLineNo: Integer;
        [InDataSet]
        LogInteractionEnable: Boolean;
        ShowNotDueAmounts: Boolean;
        PageCaptionLbl: Label 'Page';
        PostingDateCaptionLbl: Label 'Posting Date';
        DocNoCaptionLbl: Label 'Reminder No.';
        BankAccountNoCaptionLbl: Label 'Account No.';
        BankNameCaptionLbl: Label 'Bank';
        GiroNoCaptionLbl: Label 'Giro No.';
        VATRegNoCaptionLbl: Label 'VAT Registration No.';
        PhoneNoCaptionLbl: Label 'Phone No.';
        DocCaptionLbl: Label 'Reminder';
        HeaderDim_CaptionLbl: Label 'Header Dimensions';
        InterestAmountCaptionLbl: Label 'Interest Amount';
        AmountIncludingVATCaptionLbl: Label 'Amount Including VAT';
        VATAmtSpecificationCaptionLbl: Label 'VAT Amount Specification';
        VATClauseCaptionLbl: Label 'VAT Clause';
        VATIdentifierCaptionLbl: Label 'VAT Identifier';
        ContinuedCaptionLbl: Label 'Continued';
        DueDateCaptionLbl: Label 'Due Date';
        DocDateCaptionLbl: Label 'Date';
        VATAmountCaptionLbl: Label 'VAT Amount';
        VATBaseCaptionLbl: Label 'VAT Base';
        VATPercentCaptionLbl: Label 'VAT %';
        TotalCaptionLbl: Label 'Total';
        HomePageCaptionLbl: Label 'Home Page';
        EmailCaptionLbl: Label 'E-Mail';
        "+++OPplus+++": Integer;
        OnlyOneCopy: Boolean;
        PrintCopyText: Boolean;
        _KFW_: Integer;
        CompanyAddrRight: array[10] of Text[50];
        SenderWindow: Text[90];
        PrintOnNotePaper: Boolean;
        LogoPos: Integer;
        NewPageTrigger: Integer;
        ReportUtils: Codeunit "Report Utilities";
        FaxNoCaptionLbl: Label 'Fax No.';
        LineType: Integer;
        DocTextTranslation: Record "Document Text Translation";
        _ECMV_: Integer;
        WarningCaptionLbl: Label 'Warning!';
        DocumentID: Text;
        _KVSV_: Boolean;
        UserSetup: Record "User Setup";
        Salesperson: Record "Salesperson/Purchaser";
        CompanyLocation: Record "Company Location";
        JobNo: Code[20];
        DocCaption: Text;
        FirstReminderCaptionLbl: Label 'Payment Reminder';
        SecondReminderCaptionLbl: Label '2. Reminder';
        LastReminderCaptionLbl: Label 'Last out-of-court reminder';
        ClerkCaptionLbl: Label 'Clerk';
        ClerkName: Text;
        ClerkPhone: Text;
        ClerkFax: Text;
        ClerkMail: Text;
        ReminderLevelCaptionLbl: Label 'Reminder Level';
        InvoiceNoCaptionLbl: Label 'Invoice No.';
        InvoiceDateCaptionLbl: Label 'Invoice Date';

    [Scope('Internal')]
    procedure "++++OPplus++++"()
    begin
    end;

    [Scope('Internal')]
    procedure SetOnlyOneCopy()
    begin
        // gbedv EDOC ------------------------------------------------- BEGIN
        OnlyOneCopy := true;
        // gbedv EDOC ------------------------------------------------- END
    end;

    [Scope('Internal')]
    procedure SetPrintCopyText()
    begin
        // gbedv EDOC ------------------------------------------------- BEGIN
        PrintCopyText := true;
        // gbedv EDOC ------------------------------------------------- END
    end;

    [Scope('Internal')]
    procedure ForceNewPage()
    begin
        NewPageTrigger := NewPageTrigger + 1;
    end;

    local procedure _ECMF_()
    begin
    end;

    local procedure StartArchiveDocumentToECM(var IssuedReminderHeaderVar: Record "Issued Reminder Header")
    var
        Bridge: Codeunit ECMBridge;
        ECMManagement: Codeunit "ECM Management";
    begin
        // START ECM001.stw
        if not CurrReport.Preview and
           ECMManagement.ECMIsLicensed and
           not GuiAllowed
        then begin
            DocumentID := Bridge.SetIndexFields(IssuedReminderHeaderVar.TableName, IssuedReminderHeaderVar.GetPosition(false), false, false, 0, '');
        end;
        // STOP ECM001.stw
    end;

    local procedure _KVSF_()
    begin
    end;

    local procedure CheckCompanyLocationAddr()
    var
        UserSetupLoc: Record "User Setup";
    begin
        // start kvs005.nu
        UserSetupLoc.Get(UserId);
        if CompanyLocation.Get(UserSetupLoc."Company Location Code") then begin
            CompanyInfo.Name := CompanyLocation.Name;
            CompanyInfo."Name 2" := CompanyLocation."Name 2";
            CompanyInfo.Address := CompanyLocation.Address;
            CompanyInfo."Address 2" := CompanyLocation."Address 2";
            CompanyInfo.City := CompanyLocation.City;
            CompanyInfo."Post Code" := CompanyLocation."Post Code";
            CompanyInfo."Phone No." := CompanyLocation."Phone No.";
            CompanyInfo."Fax No." := CompanyLocation."Fax No.";
            CompanyInfo."Country/Region Code" := CompanyLocation."Country/Region Code";
            CompanyInfo."E-Mail" := CompanyLocation."E-Mail";
            CompanyInfo."Home Page" := CopyStr(CompanyLocation."Home Page", 1, 80);
            SenderWindow := CompanyLocation."Letter Short Address";
            CompanyLocation.CalcFields("Footer Logo");
        end;
        // stop kvs005.nu
    end;

    local procedure _HIS_()
    begin
    end;

    local procedure CheckCompanyLocationLanguage(pLanguageCode: Code[10])
    var
        rLocDocText: Record "Location Document Text";
        UserSetupLoc: Record "User Setup";
    begin
        // HIS109.Dako++
        if pLanguageCode = '' then
            exit;
        UserSetupLoc.Get(UserId);
        if CompanyLocation.Get(UserSetupLoc."Company Location Code") then begin
            CompanyLocation.CalcFields("Footer Logo");
            rLocDocText.SetRange("Company Location Code", CompanyLocation.Code);
            rLocDocText.SetRange("Language Code", pLanguageCode);
            if rLocDocText.FindFirst then begin
                CompanyLocation."Footer Text Left 1" := rLocDocText."Footer Text Left 1";
                CompanyLocation."Footer Text Left 2" := rLocDocText."Footer Text Left 2";
                CompanyLocation."Footer Text Left 3" := rLocDocText."Footer Text Left 3";
                CompanyLocation."Footer Text Left 4" := rLocDocText."Footer Text Left 4";
                CompanyLocation."Footer Text Left 5" := rLocDocText."Footer Text Left 5";
                CompanyLocation."Footer Text Left 6" := rLocDocText."Footer Text Left 6";
                CompanyLocation."Footer Text Left 7" := rLocDocText."Footer Text Left 7";
                CompanyLocation."Footer Text Left 8" := rLocDocText."Footer Text Left 8";
                CompanyLocation."Footer Text Left 9" := rLocDocText."Footer Text Left 9";
                CompanyLocation."Footer Text Right 1" := rLocDocText."Footer Text Right 1";
                CompanyLocation."Footer Text Right 2" := rLocDocText."Footer Text Right 2";
                CompanyLocation."Footer Text Right 3" := rLocDocText."Footer Text Right 3";
                CompanyLocation."Footer Text Right 4" := rLocDocText."Footer Text Right 4";
                CompanyLocation."Footer Text Right 5" := rLocDocText."Footer Text Right 5";
                CompanyLocation."Footer Text Right 6" := rLocDocText."Footer Text Right 6";
                CompanyLocation."Footer Text Right 7" := rLocDocText."Footer Text Right 7";
                CompanyLocation."Footer Text Right 8" := rLocDocText."Footer Text Right 8";
                CompanyLocation."Footer Text Right 9" := rLocDocText."Footer Text Right 9";
            end;
        end;
        // HIS109.Dako++
    end;
}

