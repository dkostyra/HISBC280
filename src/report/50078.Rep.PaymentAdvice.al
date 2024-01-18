report 50078 "HIS Payment Advice"
{
    // -----------------------------------------------------
    // (c) gbedv, OPplus, All rights reserved
    // 
    // No.  Date       changed
    // -----------------------------------------------------
    // PMT  01.11.08   OPplus Payment
    //                 - Object created
    // -----------------------------------------------------
    // 
    // ---------------------------------------------------------------
    // KUMAVISION AG
    // Modul : KUMAVISION framework (KFW)
    // ---------------------------------------------------------------
    // Dev  Name
    // ---------------------------------------------------------------
    // SJ   Sebastian Jenkner
    // stw  Stephan WEidmann
    // ---------------------------------------------------------------
    // No. Date        DEV  ToDo         Description
    // ---------------------------------------------------------------
    // 001 2012-11-27  SJ   10-06        modifications, because Function "FormatAddr" has 4 new parameters
    //                                   AddrArray enlarged to 11
    // 002 2015-04-24  mr   757          EDOC deleted
    // 003 2015-08-19  stw  868          Delete Name4 Fields and Decrease Addr Array from 11 to 10
    // 004 2016-04-28  mba  1156         add mailing, new checkmark on requestpage
    // 
    // ---------------------------------------------------------------
    // KUMAVISION AG
    // ---------------------------------------------------------------
    // Dev Name
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2018-04-25  nu      84           Layoutadaption
    // 002 2019-06-04  stw     599          Rechtschreibfehler korrigiert
    // 003 2019-11-12  LUDU    906          get company address from company location
    //                                      changed source exrpession for letter-window address
    //                                      old: CompanyInfo.Name + ' ' + CompanyInfo.Address + ' ' + CompanyInfo."Post Code" + ' ' + CompanyInfo.City
    DefaultLayout = RDLC;
    RDLCLayout = './src/layout/HISPaymentAdvice.rdlc';

    Caption = 'Payment Advice';

    dataset
    {
        dataitem("OPP Payment Proposal"; "OPP Payment Proposal")
        {
            DataItemTableView = SORTING("Journal Template Name", "Journal Batch Name");
            PrintOnlyIfDetail = true;
            RequestFilterFields = "Journal Template Name", "Journal Batch Name";
            column(Payment_Proposal_Journal_Template_Name; "Journal Template Name")
            {
            }
            column(Payment_Proposal_Journal_Batch_Name; "Journal Batch Name")
            {
            }
            column(LogoPicture; CompanyInfo.Picture)
            {
            }
            dataitem("OPP Payment Proposal Head"; "OPP Payment Proposal Head")
            {
                DataItemLink = "Gen. Journal Template" = FIELD("Journal Template Name"), "Gen. Journal Batch" = FIELD("Journal Batch Name");
                DataItemTableView = SORTING("Gen. Journal Template", "Gen. Journal Batch", "Gen. Journal Line");
                RequestFilterFields = "Gen. Journal Line", "Account No.", "Print Payment Advice";
                column(Payment_Proposal_Head_Gen__Journal_Template; "Gen. Journal Template")
                {
                }
                column(Payment_Proposal_Head_Gen__Journal_Batch; "Gen. Journal Batch")
                {
                }
                column(Payment_Proposal_Head_Gen__Journal_Line; "Gen. Journal Line")
                {
                }
                dataitem(PageLoop; "Integer")
                {
                    DataItemTableView = SORTING(Number) WHERE(Number = CONST(1));
                    column(Text1010; Text1010)
                    {
                    }
                    column(Payment_Proposal___Posting_Date_; Format("OPP Payment Proposal"."Posting Date", 0, '<Closing><Day,2>.<Month,2>.<Year4>'))
                    {
                    }
                    column(AccountName; AccountName)
                    {
                    }
                    column(CompanyInfo__Phone_No__; CompanyInfo."Phone No.")
                    {
                    }
                    column(CompanyInfo__Fax_No__; CompanyInfo."Fax No.")
                    {
                    }
                    column(CompanyInfo__VAT_Registration_No__; CompanyInfo."VAT Registration No.")
                    {
                    }
                    column(PmtAddr_2_; PmtAddr[2])
                    {
                    }
                    column(PmtAddr_3_; PmtAddr[3])
                    {
                    }
                    column(PmtAddr_4_; PmtAddr[4])
                    {
                    }
                    column(PmtAddr_5_; PmtAddr[5])
                    {
                    }
                    column(PmtAddr_6_; PmtAddr[6])
                    {
                    }
                    column(PmtAddr_7_; PmtAddr[7])
                    {
                    }
                    column(PmtAddr_8_; PmtAddr[8])
                    {
                    }
                    column(PmtAddr_1_; PmtAddr[1])
                    {
                    }
                    column(Payment_Proposal_Head___Fax_No__; "OPP Payment Proposal Head"."Fax No.")
                    {
                    }
                    column(PageGroupNo; PageGroupNo)
                    {
                    }
                    column(NextPageGroupNo; NextPageGroupNo)
                    {
                    }
                    column(Text006; Text006)
                    {
                    }
                    column(CompanyInfo_Name_________CompanyInfo_Address_________CompanyInfo__Post_Code__________CompanyInfo_City; CompanyInfo."Letter Short Address")
                    {
                    }
                    column(CompanyAddr_1_; CompanyAddr[1])
                    {
                    }
                    column(CompanyAddr_2_; CompanyAddr[2])
                    {
                    }
                    column(CompanyAddr_3_; CompanyAddr[3])
                    {
                    }
                    column(CompanyAddr_4_; CompanyAddr[4])
                    {
                    }
                    column(CompanyAddr_5_; CompanyAddr[5])
                    {
                    }
                    column(CompanyAddr_6_; CompanyAddr[6])
                    {
                    }
                    column(Payment_Proposal_Head___Our_Account_No__; "OPP Payment Proposal Head"."Our Account No.")
                    {
                    }
                    column(Payment_Proposal_Head___Orderer_Bank_Name_; "OPP Payment Proposal Head"."Orderer Bank Name")
                    {
                    }
                    column(Text1011; Text1011)
                    {
                    }
                    column(Payment_Type_Code; "OPP Payment Proposal Head"."Payment Type Code")
                    {
                    }
                    column(MandateID; TextMandateID)
                    {
                    }
                    column(CredID; TextCredID)
                    {
                    }
                    column(BankName; BankName)
                    {
                    }
                    column(CompanyInfo__Phone_No__Caption; CompanyInfo__Phone_No__CaptionLbl)
                    {
                    }
                    column(CompanyInfo__Fax_No__Caption; CompanyInfo__Fax_No__CaptionLbl)
                    {
                    }
                    column(CompanyInfo__VAT_Registration_No__Caption; CompanyInfo__VAT_Registration_No__CaptionLbl)
                    {
                    }
                    column(Payment_Proposal_Head___Our_Account_No__Caption; Payment_Proposal_Head___Our_Account_No__CaptionLbl)
                    {
                    }
                    column(Payment_Proposal_Head___Orderer_Bank_Name_Caption; Payment_Proposal_Head___Orderer_Bank_Name_CaptionLbl)
                    {
                    }
                    column(PageLoop_Number; Number)
                    {
                    }
                    column(CompanyInfo_IBAN; CompanyInfo.IBAN)
                    {
                    }
                    column(CompanyInfo_SWIFTCode; CompanyInfo."SWIFT Code")
                    {
                    }
                    column(PaymentProposalHead_IBAN; "OPP Payment Proposal Head"."Orderer Bank IBAN Code")
                    {
                    }
                    column(PaymentProposalHead_BIC; "OPP Payment Proposal Head"."Orderer Bank BIC Code")
                    {
                    }
                    column(IBANCaption; IBANCaptionLbl)
                    {
                    }
                    column(SwiftCaption; SwiftCaptionLbl)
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
                    column(SEPAHeaderText1; SEPAHeaderText1)
                    {
                    }
                    column(SEPAHeaderText2; SEPAHeaderText2)
                    {
                    }
                    column(SEPAHeaderText3; SEPAHeaderText3)
                    {
                    }
                    column(SEPAHeaderText4; SEPAHeaderText4)
                    {
                    }
                    column(SEPAFooterText; SEPAFooterText)
                    {
                    }
                    dataitem("OPP Payment Proposal Line"; "OPP Payment Proposal Line")
                    {
                        DataItemLink = "Journal Template Name" = FIELD("Gen. Journal Template"), "Journal Batch Name" = FIELD("Gen. Journal Batch"), "Journal Line No." = FIELD("Gen. Journal Line");
                        DataItemLinkReference = "OPP Payment Proposal Head";
                        DataItemTableView = SORTING("Journal Template Name", "Journal Batch Name", "Journal Line No.", "Line No.");
                        column(Payment_Proposal_Line__Original_Remaining_Amount_; "Original Remaining Amount")
                        {
                        }
                        column(Payment_Proposal_Line__Posting_Payment_Discount_; "Posting Payment Discount")
                        {
                        }
                        column(Payment_Proposal_Line__Posting_Applied_Amount_; "Posting Applied Amount")
                        {
                        }
                        column(Payment_Proposal_Line__Applies_to_Doc__Type_; CopyStr(Format("Applies-to Doc. Type"), 1, 2))
                        {
                        }
                        column(Payment_Proposal_Line__Applies_to_Doc__No__; "Applies-to Doc. No.")
                        {
                        }
                        column(Payment_Proposal_Line__Payment_Text_; "Payment Text")
                        {
                        }
                        column(Payment_Proposal_Line__External_Document_No__; "External Document No.")
                        {
                        }
                        column(GesamtCaption; StrSubstNo(Text011, CurrCode))
                        {
                        }
                        column(BelegartCaption; BelegartCaptionLbl)
                        {
                        }
                        column(BelegCaption; BelegCaptionLbl)
                        {
                        }
                        column(BetragCaption; BetragCaptionLbl)
                        {
                        }
                        column(SkontoCaption; SkontoCaptionLbl)
                        {
                        }
                        column(ZahlbetragCaption; ZahlbetragCaptionLbl)
                        {
                        }
                        column(ZahlungstextCaption; ZahlungstextCaptionLbl)
                        {
                        }
                        column(Ext__BelegCaption; Ext__BelegCaptionLbl)
                        {
                        }
                        column(DocumentDate_PaymentProposalLine; "Document Date")
                        {
                        }
                        column(DocumentDateCaption; DocumentDateCaptionLbl)
                        {
                        }

                        trigger OnAfterGetRecord()
                        begin
                            if ("Posting Payment Discount" = 0) and ("Posting Applied Amount" = 0) then
                                CurrReport.Skip;

                            if PaymentType."Payment Direction" = PaymentType."Payment Direction"::Outgoing then begin
                                "Original Remaining Amount" := -"Original Remaining Amount";
                                "Posting Payment Discount" := -"Posting Payment Discount";
                                "Posting Applied Amount" := -"Posting Applied Amount";
                            end;

                            if ExcelOutput then begin
                                Line :=
                                  Format("Pmt. Account Type") + ';' +
                                  Format("Pmt. Account No.") + ';' +
                                  Format("OPP Payment Proposal Head".Name) + ';' +
                                  Format("OPP Payment Proposal"."Document No.") + ';' +
                                  Format("OPP Payment Proposal"."Posting Date") + ';' +
                                  Format("OPP Payment Proposal"."Bank Branch Code") + ';' +
                                  Format("OPP Payment Proposal"."Bank Account No.") + ';' +
                                  Format("OPP Payment Proposal"."Bank BIC Code") + ';' +
                                  Format("OPP Payment Proposal"."Bank IBAN") + ';' +
                                  Format("OPP Payment Proposal"."Document No.") + ';' +
                                  Format("Account Type") + ';' +
                                  Format("Account No.") + ';' +
                                  Format("Association Sort Code") + ';' +
                                  Format("Orig. Posting Date") + ';' +
                                  Format("Document Date") + ';' +
                                  Format("Due Date") + ';' +
                                  Format("Discount Date") + ';' +
                                  Format("Applies-to Doc. Type") + ';' +
                                  Format("Applies-to Doc. No.") + ';' +
                                  Format("External Document No.") + ';' +
                                  Format("Original Amount") + ';' +
                                  Format("Orig. Currency Code") + ';' +
                                  Format("Original Amt. (LCY)") + ';' +
                                  Format("Original Remaining Amount") + ';' +
                                  Format("Appln. Remaining Amount") + ';' +
                                  Format("Payment Description") + ';' +
                                  Format("Pmt. Currency Code") + ';' +
                                  Format("Posting Applied Amount") + ';' +
                                  Format("Posting Payment Discount");
                                Line := PmtTools.Ascii2Ansi(Line);
                                ExcelFile.Write(Line);
                            end;
                            if HTMLOutput then begin
                                hLineCounter += 1;
                                if hLineCounter > hMaxLine then begin
                                    hPageCounter += 1;
                                    hLineCounter := 0;
                                    hPageFooter;
                                    hPageHeader;
                                end;

                                hSum[1] += "Original Remaining Amount";
                                hSum[2] += "Posting Payment Discount";
                                hSum[3] += "Posting Applied Amount";

                                Line :=
                                  '<tr>' +
                                  hFormat(HTML(Format("Applies-to Doc. Type")), false) +
                                  hFormat(HTML("Applies-to Doc. No."), false) +
                                  hFormat(HTML("External Document No."), false) +
                                  hFormat(HTML("Payment Text"), false) +
                                  hDecimal("Original Remaining Amount") +
                                  hDecimal("Posting Payment Discount") +
                                  hDecimal("Posting Applied Amount") +
                                  '</tr>';
                                HTMLFile.Write(Line);
                            end;
                        end;

                        trigger OnPostDataItem()
                        begin
                            hDone := true;
                        end;

                        trigger OnPreDataItem()
                        begin
                            if ExcelOutput then begin
                                Line :=
                                  FieldCaption("Pmt. Account Type") + ';' +
                                  FieldCaption("Pmt. Account No.") + ';' +
                                  "OPP Payment Proposal Head".FieldCaption(Name) + ';' +
                                  "OPP Payment Proposal".FieldCaption("Document No.") + ';' +
                                  "OPP Payment Proposal".FieldCaption("Posting Date") + ';' +
                                  "OPP Payment Proposal".FieldCaption("Bank Branch Code") + ';' +
                                  "OPP Payment Proposal".FieldCaption("Bank Account No.") + ';' +
                                  "OPP Payment Proposal".FieldCaption("Bank BIC Code") + ';' +
                                  "OPP Payment Proposal".FieldCaption("Bank IBAN") + ';' +
                                  "OPP Payment Proposal".FieldCaption("Document No.") + ';' +
                                  FieldCaption("Account Type") + ';' +
                                  FieldCaption("Account No.") + ';' +
                                  FieldCaption("Association Sort Code") + ';' +
                                  FieldCaption("Orig. Posting Date") + ';' +
                                  FieldCaption("Document Date") + ';' +
                                  FieldCaption("Due Date") + ';' +
                                  FieldCaption("Discount Date") + ';' +
                                  FieldCaption("Applies-to Doc. Type") + ';' +
                                  FieldCaption("Applies-to Doc. No.") + ';' +
                                  FieldCaption("External Document No.") + ';' +
                                  FieldCaption("Original Amount") + ';' +
                                  FieldCaption("Orig. Currency Code") + ';' +
                                  FieldCaption("Original Amt. (LCY)") + ';' +
                                  FieldCaption("Original Remaining Amount") + ';' +
                                  FieldCaption("Appln. Remaining Amount") + ';' +
                                  FieldCaption("Payment Description") + ';' +
                                  FieldCaption("Pmt. Currency Code") + ';' +
                                  FieldCaption("Posting Applied Amount") + ';' +
                                  FieldCaption("Posting Payment Discount");
                                Line := PmtTools.Ascii2Ansi(Line);
                                ExcelFile.Write(Line);
                            end;
                        end;
                    }

                    trigger OnPostDataItem()
                    begin
                        if ExcelOutput then begin
                            ExcelFile.Close;
                            TierMgt.DownloadToFile(SilentExcelFileName, ExcelFileName);
                        end;
                        if HTMLOutput then begin
                            hPageFooter;
                            hFooter;
                            HTMLFile.Close;
                            TierMgt.DownloadToFile(SilentHTMLFileName, HTMLFileName);
                        end;
                    end;

                    trigger OnPreDataItem()
                    var
                        PaymentProposalHead2: Record "OPP Payment Proposal Head";
                    begin
                        if ExcelOutput or HTMLOutput then begin
                            PaymentProposalHead2.SetRange("Gen. Journal Template", "OPP Payment Proposal Head"."Gen. Journal Template");
                            PaymentProposalHead2.SetRange("Gen. Journal Batch", "OPP Payment Proposal"."Journal Batch Name");
                            PaymentProposalHead2.SetRange("Account Type", "OPP Payment Proposal Head"."Account Type");
                            PaymentProposalHead2.SetRange("Account No.", "OPP Payment Proposal Head"."Account No.");
                            WriteLineNo := PaymentProposalHead2.Count > 1;
                        end;
                        if ExcelOutput then begin
                            if WriteLineNo then
                                ExcelFileName := PmtSetup."Pmt. Advice File Path" + CopyStr(Format("OPP Payment Proposal Head"."Account Type"), 1, 1) +
                                  "OPP Payment Proposal Head"."Account No." + '_' + Format("OPP Payment Proposal Head"."Gen. Journal Line") + '.CSV'
                            else
                                ExcelFileName := PmtSetup."Pmt. Advice File Path" + CopyStr(Format("OPP Payment Proposal Head"."Account Type"), 1, 1) +
                                  "OPP Payment Proposal Head"."Account No." + '.CSV';
                            SilentExcelFileName := TierMgt.ServerTempFileName('CSV');
                            ExcelFile.TextMode(true);
                            ExcelFile.WriteMode(true);
                            ExcelFile.Create(SilentExcelFileName);
                        end;
                        if HTMLOutput then begin
                            if WriteLineNo then
                                HTMLFileName := PmtSetup."Pmt. Advice File Path" + CopyStr(Format("OPP Payment Proposal Head"."Account Type"), 1, 1) +
                                    "OPP Payment Proposal Head"."Account No." + '_' + Format("OPP Payment Proposal Head"."Gen. Journal Line") + '.HTML'
                            else
                                HTMLFileName := PmtSetup."Pmt. Advice File Path" + CopyStr(Format("OPP Payment Proposal Head"."Account Type"), 1, 1) +
                                "OPP Payment Proposal Head"."Account No." + '.HTML';
                            SilentHTMLFileName := TierMgt.ServerTempFileName('HTML');
                            HTMLFile.TextMode(true);
                            HTMLFile.WriteMode(true);
                            HTMLFile.Create(SilentHTMLFileName);
                            Clear(hSum);
                            Clear(hDone);
                            hMaxLine := 20;
                            hPageCounter := 1;
                            hLineCounter := 0;
                            hHeader;
                            hPageHeader;
                        end;
                    end;
                }

                trigger OnAfterGetRecord()
                var
                    CountryRegionCode: Code[10];
                    ExecutionDate: Date;
                    TargetDueDays: Integer;
                    _TKFWLoc: Boolean;
                    DocDispMgtLoc: Codeunit "Document Dispatching Mgt.";
                begin
                    // stark TKFW004.mba
                    if SendMail and (ParameterString <> '') and (not CurrReport.Preview) then begin
                        if DocDispMgtLoc.CreateNewDocDispatchEntry(6, REPORT::"OPP Payment Advice", "OPP Payment Proposal Head"."Gen. Journal Line", "OPP Payment Proposal Head"."Gen. Journal Batch", "OPP Payment Proposal Head"."Account No.", false,
                          ParameterString) <> 0 then begin
                            CurrReport.Skip;
                        end;
                    end;
                    // stop TKFW004.mba
                    PageGroupNo += 1;
                    // DAKO++
                    CheckCompanyLocationLanguage("Language Code");
                    // DAKO--
                    CurrReport.Language := Language.GetLanguageID("Language Code");
                    if not PaymentType.Get("Payment Type Code") then
                        PaymentType.Init;

                    CountryRegionCode := PmtSetup.GetPmtCountryReverse("Country/Region Code", false);
                    // start kfw001.sj + KFW002.stw
                    // FormatAddr.FormatAddr(PmtAddr,Name,"Name 2",'',Address,"Address 2",City,"Post Code",'',CountryRegionCode);
                    FormatAddr.FormatAddr(PmtAddr, Name, "Name 2",
                                          '', '', "Language Code",
                                          '', Address, "Address 2", City, "Post Code", '', CountryRegionCode);
                    // Stop kfw001.sj + KFW002.stw

                    if PaymentType."Bank Branch Code required" then
                        BankName := CopyStr("Bank Name" + ' ' + Text012 + ': ' + "Bank Branch No." + ' ' + Text013 + ': ' + "Bank Account No.",
                            1, MaxStrLen(BankName))
                    else
                        if "Bank BIC Code" <> '' then
                            BankName := "Bank Name" + ' BIC: ' + "Bank BIC Code" + ' IBAN: ' + PmtTools.PrintIBANInBlocks("Bank IBAN Code")
                        else
                            BankName := "Bank Name" + ' IBAN: ' + PmtTools.PrintIBANInBlocks("Bank IBAN Code");

                    if "Payment Type Code" = PmtTools.GetISOPMT then begin
                        BankName := "Bank Name";
                        if "Routing No." <> '' then
                            BankName := CopyStr(BankName + ' ' + FieldCaption("Routing No.") + ': ' + "Routing No.", 1, MaxStrLen(BankName));
                        if "Bank Branch No." <> '' then
                            BankName := CopyStr(BankName + ' ' + Text012 + ': ' + "Bank Branch No.", 1, MaxStrLen(BankName));
                        if "Bank Account No." <> '' then
                            BankName := CopyStr(BankName + ' ' + Text013 + ': ' + "Bank Account No.", 1, MaxStrLen(BankName));
                        if "Bank BIC Code" <> '' then
                            BankName := CopyStr(BankName + ' BIC: ' + "Bank BIC Code", 1, MaxStrLen(BankName));
                        if "Bank IBAN Code" <> '' then
                            BankName := CopyStr(BankName + ' IBAN: ' + PmtTools.PrintIBANInBlocks("Bank IBAN Code"), 1, MaxStrLen(BankName));
                    end;
                    AccountName := Format("Account Type") + ' ' + "Account No.";
                    if not PrintFaxNo then
                        "Fax No." := '';

                    CredID := PmtSetup."Creditor Identifier";
                    MandateID := "Mandate ID";
                    if "Account Type" = "Account Type"::Customer then begin
                        if CustBankAccount.Get("Account No.", "Bank Code") then
                            if CustBankAccount."OPP Alt. Creditor Identifier" <> '' then
                                CredID := CustBankAccount."OPP Alt. Creditor Identifier";
                    end else
                        if "Account Type" = "Account Type"::Vendor then begin
                            if VendBankAccount.Get("Account No.", "Bank Code") then
                                if VendBankAccount."OPP Alt. Creditor Identifier" <> '' then
                                    CredID := VendBankAccount."OPP Alt. Creditor Identifier";
                        end;

                    if "Payment Type Code" in [PmtTools.GetSepaDD, PmtTools.GetSepaB2B, PmtTools.GetSepaCor1] then begin
                        TextCredID := CopyStr(PmtSetup.FieldCaption("Creditor Identifier") + ': ' + CredID, 1, MaxStrLen(TextCredID));
                        TextMandateID := CopyStr(FieldCaption("Mandate ID") + ': ' + "OPP Payment Proposal Head"."Mandate ID", 1, MaxStrLen(TextMandateID));
                    end else begin
                        TextCredID := '';
                        TextMandateID := '';
                    end;

                    ExecutionDate := "OPP Payment Proposal"."Execution Date";
                    if ExecutionDate = 0D then
                        ExecutionDate := "OPP Payment Proposal"."Posting Date";
                    if PmtSetup."SEPA Due in Pmt. File" then begin
                        if "SEPA Due Days" > 0 then
                            PmtTools.CalcSEPATargetDueDate(ExecutionDate, "SEPA Due Days", TargetDueDays, ExecutionDate);
                    end;
                    if PaymentType."Payment Direction" = PaymentType."Payment Direction"::Incoming then begin
                        Text1010 := Text002;
                        Text1011 := StrSubstNo(Text004, Format(ExecutionDate, 0, '<Closing><Day,2>.<Month,2>.<Year4>'));
                    end else begin
                        Text1010 := Text001;
                        Text1011 := StrSubstNo(Text003, Format(ExecutionDate, 0, '<Closing><Day,2>.<Month,2>.<Year4>'));
                    end;
                    CurrReport.PageNo := 1;

                    if "Pmt. Currency Code" <> '' then
                        CurrCode := "Pmt. Currency Code"
                    else
                        CurrCode := GeneralLedgerSetup."LCY Code";
                end;

                trigger OnPreDataItem()
                begin
                    if (GetFilter("Gen. Journal Template") = '') and ("OPP Payment Proposal".GetFilter("Journal Template Name") <> '') then
                        SetRange("Gen. Journal Template", "OPP Payment Proposal".GetFilter("Journal Template Name"));

                    if (GetFilter("Gen. Journal Batch") = '') and ("OPP Payment Proposal".GetFilter("Journal Batch Name") <> '') then
                        SetRange("Gen. Journal Batch", "OPP Payment Proposal".GetFilter("Journal Batch Name"));
                end;
            }

            trigger OnAfterGetRecord()
            begin
                CompanyInfo.Get;
                PmtSetup.Get;
                GeneralLedgerSetup.Get;
                // DAKO++
                CompanyInfo.CalcFields(Picture);
                // DAKO--
                if ExcelOutput or HTMLOutput then
                    PmtSetup.TestField("Pmt. Advice File Path");
                // Start KVS003.LUDU
                CheckCompanyLocationAddr;
                // Stop KVS003.LUDU

                FormatAddr.Company(CompanyAddr, CompanyInfo);
            end;

            trigger OnPostDataItem()
            begin
                if ExcelOutput or HTMLOutput then
                    Message(Text005, PmtSetup."Pmt. Advice File Path");
            end;

            trigger OnPreDataItem()
            begin
                PageGroupNo := 1;
                NextPageGroupNo := 1;

                if (GetFilter("Journal Template Name") = '') and ("OPP Payment Proposal Head".GetFilter("Gen. Journal Template") <> '') then
                    SetRange("Journal Template Name", "OPP Payment Proposal Head".GetFilter("Gen. Journal Template"));

                if (GetFilter("Journal Batch Name") = '') and ("OPP Payment Proposal Head".GetFilter("Gen. Journal Batch") <> '') then
                    SetRange("Journal Batch Name", "OPP Payment Proposal Head".GetFilter("Gen. Journal Batch"));
            end;
        }
    }

    requestpage
    {
        Caption = 'Payment Advice';

        layout
        {
            area(content)
            {
                group(Control1000000001)
                {
                    ShowCaption = false;
                    field(PrintFaxNo; PrintFaxNo)
                    {
                        Caption = 'Print Fax No.';
                    }
                    field(ExcelOutput; ExcelOutput)
                    {
                        Caption = 'Output in Excel';
                    }
                    field(HTMLOutput; HTMLOutput)
                    {
                        Caption = 'HTML Output';
                    }
                    field(SendMail; SendMail)
                    {
                        Caption = 'Send Email';

                        trigger OnValidate()
                        begin
                            // start TKFW004.mba
                            Clear(ParameterString);
                            if SendMail then begin
                                Message(C_MsgMailSetup);
                                ParameterString := REPORT.RunRequestPage(REPORT::"OPP Payment Advice");
                            end;
                            // stop TKFW004.mba
                        end;
                    }
                }
            }
        }

        actions
        {
        }
    }

    labels
    {
    }

    trigger OnPreReport()
    begin
        if HTMLOutput then begin
            hCharacters := Text010; // wichtig, dass "&" an erster Stelle steht!
            hCharLen := StrLen(hCharacters);
        end;
    end;

    var
        Text001: Label 'Payment Advice';
        Text002: Label 'Direct Debit Advice';
        PmtSetup: Record "OPP Payment Export Setup";
        CompanyInfo: Record "Company Information";
        PaymentType: Record "OPP Payment Type Code";
        Language: Record Language;
        GeneralLedgerSetup: Record "General Ledger Setup";
        CustBankAccount: Record "Customer Bank Account";
        VendBankAccount: Record "Vendor Bank Account";
        TierMgt: Codeunit "File Management";
        FormatAddr: Codeunit "Format Address";
        PmtTools: Codeunit "OPP Pmt. Export Tools";
        CompanyAddr: array[10] of Text[50];
        PmtAddr: array[10] of Text[50];
        BankName: Text[250];
        AccountName: Text[250];
        Line: Text[1024];
        Text1010: Text[100];
        Text1011: Text[100];
        TextCredID: Text[80];
        TextMandateID: Text[80];
        [InDataSet]
        ExcelOutput: Boolean;
        [InDataSet]
        PrintFaxNo: Boolean;
        ExcelFile: File;
        Text003: Label 'We will pay the following amounts per %1 to your bank account shown below:';
        Text004: Label 'We will charge the following amounts per %1 to your account shown below:';
        Text005: Label 'The payment advices are stored in the %1 directory.';
        SilentExcelFileName: Text[1024];
        SilentHTMLFileName: Text[1024];
        ExcelFileName: Text[1024];
        HTMLFileName: Text[1024];
        [InDataSet]
        HTMLOutput: Boolean;
        HTMLFile: File;
        Text006: Label 'Page:';
        Text007: Label 'Subtotal:';
        Text008: Label 'continued page:';
        Text010: Label '&<>ÄäÖöÜüßÀÁÂÈÉÊàáâèéê';
        META_CHARSET: Label '<meta http-equiv="content-type" content="text/html; charset=iso-8859-1"> ';
        META_LANG: Label '<meta name="language" content="de">';
        DOCTYPE: Label '<!doctype html public "-//W3C//DTD HTML 4.0 //EN">';
        hPageCounter: Integer;
        hLineCounter: Integer;
        hMaxLine: Integer;
        hSum: array[3] of Decimal;
        hCharacters: Text[30];
        hCharLen: Integer;
        hDone: Boolean;
        PageGroupNo: Integer;
        NextPageGroupNo: Integer;
        CurrCode: Code[10];
        Text011: Label 'Total in %1';
        [InDataSet]
        CredID: Text[250];
        CompanyInfo__Phone_No__CaptionLbl: Label 'Phone No.';
        CompanyInfo__Fax_No__CaptionLbl: Label 'Fax No.';
        CompanyInfo__VAT_Registration_No__CaptionLbl: Label 'VAT Reg. No.';
        Payment_Proposal_Head___Our_Account_No__CaptionLbl: Label 'Our Account No.';
        Payment_Proposal_Head___Orderer_Bank_Name_CaptionLbl: Label 'Our Bank';
        BelegartCaptionLbl: Label 'Doc. Type';
        BelegCaptionLbl: Label 'Doc. No.';
        BetragCaptionLbl: Label 'Amount';
        SkontoCaptionLbl: Label 'Pmt. Discount';
        ZahlbetragCaptionLbl: Label 'Pmt. Amount';
        ZahlungstextCaptionLbl: Label 'Payment Information';
        Ext__BelegCaptionLbl: Label 'Ext. Doc. No.';
        [InDataSet]
        MandateID: Text[250];
        WriteLineNo: Boolean;
        Text012: Label 'Branch No.';
        Text013: Label 'Bank Account No.';
        _KFW_: Boolean;
        SendMail: Boolean;
        ParameterString: Text;
        C_MsgMailSetup: Label 'Please maintain the parameters for sending Emails. "Send Mail" must not set again to "True" on the following page!';
        IBANCaptionLbl: Label 'IBAN';
        SwiftCaptionLbl: Label 'SWIFT';
        DocumentDateCaptionLbl: Label 'Document Date';
        CompanyLocation: Record "Company Location";
        SEPAHeaderText1: Label 'Dear Ladies and Gentlemen,';
        SEPAHeaderText2: Label 'with SEPA transfer we have following items subject to the correctness of your delivery or service and the invoice paid.';
        SEPAHeaderText3: Label 'Best Regards,';
        SEPAHeaderText4: Label 'HÖRMANN Kommunikation und Netze';
        SEPAFooterText: Label 'This letter was generated automatically and is valid without a signature.';
        SEPAHeaderText: ;

    [Scope('Internal')]
    procedure hFormat(InVar: Variant; ClassRight: Boolean): Text[200]
    begin
        if ClassRight then
            exit('<td class="dec">' + Format(InVar) + '</td>')
        else
            exit('<td>' + Format(InVar) + '</td>');
    end;

    [Scope('Internal')]
    procedure hDecimal(InVar: Decimal): Text[80]
    begin
        exit('<td class="dec">' + Format(InVar, 0, '<Precision,2><Sign><Integer Thousand><Decimals>') + '</td>');
    end;

    [Scope('Internal')]
    procedure hHeader()
    begin
        HTMLFile.Write(DOCTYPE);
        HTMLFile.Write('<html>');
        HTMLFile.Write('<head>');
        HTMLFile.Write('<title>' + HTMLFile.Name + '</title>');
        HTMLFile.Write(META_CHARSET);
        HTMLFile.Write(META_LANG);

        HTMLFile.Write('<style type="text/css">');
        HTMLFile.Write('<!--');
        HTMLFile.Write('body {font-size:12px;font-family:helvetica,arial,sans-serif;}');
        HTMLFile.Write('table {empty-cells:show;}'); // IE6 macht´s nicht
        HTMLFile.Write('td {vertical-align:top;}');
        HTMLFile.Write('.dec {text-align:right;}');
        HTMLFile.Write('.adr {width:17.5cm;table-layout:fixed;}');
        HTMLFile.Write('.adr1 {width:12cm;border-bottom:solid black 1px;white-space:nowrap;overflow:hidden;}');
        HTMLFile.Write('.adr2 {border-bottom:solid black 1px;}');
        HTMLFile.Write('.mytext {margin-top:1cm;margin-bottom:0.3cm;}');
        HTMLFile.Write('.headline {color:gray;font-size:240%;letter-spacing:0.2em;margin-bottom:0.5cm;}');
        HTMLFile.Write('.pagebreak {text-align:right;page-break-after:always;}');
        HTMLFile.Write('-->');
        HTMLFile.Write('</style>');

        HTMLFile.Write('</head>');
        HTMLFile.Write('<body>');
    end;

    [Scope('Internal')]
    procedure hFooter()
    begin
        HTMLFile.Write('</body>');
        HTMLFile.Write('</html>');
    end;

    [Scope('Internal')]
    procedure hPageHeader()
    var
        i: Integer;
    begin
        HTMLFile.Write('<div class="page">');

        HTMLFile.Write('<table class="adr" border="0" cellpadding="0" cellspacing="0" summary="Anschriften">');
        HTMLFile.Write('<tr>');
        Line := '<td class="adr1">';
        Line += '<b>' + HTML(CompanyAddr[1]) + '</b> ';
        for i := 2 to ArrayLen(CompanyAddr) do
            if CompanyAddr[i] <> '' then begin
                if i < ArrayLen(CompanyAddr) then
                    Line += ' &middot; ';
                Line += HTML(CompanyAddr[i]) + ' ';
            end;
        Line += '</td>';
        HTMLFile.Write(Line);

        Line := '<td class="adr2">' +
          HTML(AccountName) + ' &ndash; ' +
          Format("OPP Payment Proposal"."Posting Date") + ' &ndash; ' +
          Text006 + Format(hPageCounter);
        HTMLFile.Write(Line);
        HTMLFile.Write('</tr>');

        HTMLFile.Write('<tr>');

        Line := '<td>&nbsp;<br>';
        for i := 1 to ArrayLen(PmtAddr) do
            if PmtAddr[i] <> '' then
                Line += HTML(PmtAddr[i]) + '<br>';
        Line += '</td>';
        HTMLFile.Write(Line);

        Line := '<td>' +
          CompanyInfo.FieldCaption("Phone No.") + ': ' + CompanyInfo."Phone No." + '<br>' +
          CompanyInfo.FieldCaption("Fax No.") + ': ' + CompanyInfo."Fax No." + '<br>' +
          CompanyInfo.FieldCaption("VAT Registration No.") + ': ' + CompanyInfo."VAT Registration No." +
          '</td>';
        HTMLFile.Write(Line);

        HTMLFile.Write('</tr>');
        HTMLFile.Write('</table>');

        Line := '<div class="mytext">' +
          '<div class="headline">' + HTML(Text1010) + '</div>' +
          HTML(Text1011) + '<br>' +
          '<b>' + HTML(BankName) + '</b></div>';
        HTMLFile.Write(Line);

        HTMLFile.Write('<table width="100%" summary="Zahlungen" border="1" cellspacing="0" cellpadding="2">');
        Line := '<tr>' +
          hFormat(HTML("OPP Payment Proposal Line".FieldCaption("Applies-to Doc. Type")), false) +
          hFormat(HTML("OPP Payment Proposal Line".FieldCaption("Applies-to Doc. No.")), false) +
          hFormat(HTML("OPP Payment Proposal Line".FieldCaption("External Document No.")), false) +
          hFormat(HTML("OPP Payment Proposal Line".FieldCaption("Payment Text")), false) +
          hFormat(HTML("OPP Payment Proposal Line".FieldCaption("Original Remaining Amount")), true) +
          hFormat(HTML("OPP Payment Proposal Line".FieldCaption("Posting Payment Discount")), true) +
          hFormat(HTML("OPP Payment Proposal Line".FieldCaption("Posting Applied Amount")), true) +
          '</tr>';
        HTMLFile.Write(Line);
    end;

    [Scope('Internal')]
    procedure hPageFooter()
    begin
        if not hDone then begin
            Line := '<tr>' +
              '<td colspan="4" class="dec">' + Text007 + '</td>' +
              hDecimal(hSum[1]) +
              hDecimal(hSum[2]) +
              hDecimal(hSum[3]) +
              hFormat('', false) +
              '</tr>' +
              '</table>';
            HTMLFile.Write(Line);
            HTMLFile.Write('</div>');
            HTMLFile.Write('<p class="pagebreak">' + Text008 + Format(hPageCounter) + '</p>');
        end else begin
            Line := '<tr>' +
              '<td colspan="4" class="dec">' + StrSubstNo(Text011, CurrCode) + '</td>' +
              hDecimal(hSum[1]) +
              hDecimal(hSum[2]) +
              hDecimal(hSum[3]) +
              hFormat('', false) +
              '</tr>' +
              '</table>';
            HTMLFile.Write(Line);
            HTMLFile.Write('</div>');
        end;
    end;

    [Scope('Internal')]
    procedure HTML(TextVar: Text[1000]) ExitStr: Text[1024]
    var
        i: Integer;
        Pos: Integer;
        Test: Text[3];
        AMP_MASK: Label '@@@';
    begin
        for i := 1 to hCharLen do begin
            Test := CopyStr(hCharacters, i, 1);
            Pos := StrPos(TextVar, Test);
            while Pos > 0 do begin
                case Test of
                    '&':
                        TextVar := CopyStr(TextVar, 1, Pos - 1) + AMP_MASK + CopyStr(TextVar, Pos + 1);
                    '<':
                        TextVar := CopyStr(TextVar, 1, Pos - 1) + '&lt;' + CopyStr(TextVar, Pos + 1);
                    '>':
                        TextVar := CopyStr(TextVar, 1, Pos - 1) + '&gt;' + CopyStr(TextVar, Pos + 1);
                    'Ä':
                        TextVar := CopyStr(TextVar, 1, Pos - 1) + '&Auml;' + CopyStr(TextVar, Pos + 1);
                    'ä':
                        TextVar := CopyStr(TextVar, 1, Pos - 1) + '&auml;' + CopyStr(TextVar, Pos + 1);
                    'Ö':
                        TextVar := CopyStr(TextVar, 1, Pos - 1) + '&Ouml;' + CopyStr(TextVar, Pos + 1);
                    'ö':
                        TextVar := CopyStr(TextVar, 1, Pos - 1) + '&ouml;' + CopyStr(TextVar, Pos + 1);
                    'Ü':
                        TextVar := CopyStr(TextVar, 1, Pos - 1) + '&Uuml;' + CopyStr(TextVar, Pos + 1);
                    'ü':
                        TextVar := CopyStr(TextVar, 1, Pos - 1) + '&uuml;' + CopyStr(TextVar, Pos + 1);
                    'ß':
                        TextVar := CopyStr(TextVar, 1, Pos - 1) + '&szlig;' + CopyStr(TextVar, Pos + 1);
                    'è':
                        TextVar := CopyStr(TextVar, 1, Pos - 1) + '&egrave;' + CopyStr(TextVar, Pos + 1);
                    'é':
                        TextVar := CopyStr(TextVar, 1, Pos - 1) + '&eacute;' + CopyStr(TextVar, Pos + 1);
                    'ê':
                        TextVar := CopyStr(TextVar, 1, Pos - 1) + '&ecirc;' + CopyStr(TextVar, Pos + 1);
                    'È':
                        TextVar := CopyStr(TextVar, 1, Pos - 1) + '&Egrave;' + CopyStr(TextVar, Pos + 1);
                    'É':
                        TextVar := CopyStr(TextVar, 1, Pos - 1) + '&Eacute;' + CopyStr(TextVar, Pos + 1);
                    'Ê':
                        TextVar := CopyStr(TextVar, 1, Pos - 1) + '&Ecirc;' + CopyStr(TextVar, Pos + 1);
                    'à':
                        TextVar := CopyStr(TextVar, 1, Pos - 1) + '&agrave;' + CopyStr(TextVar, Pos + 1);
                    'á':
                        TextVar := CopyStr(TextVar, 1, Pos - 1) + '&aacute;' + CopyStr(TextVar, Pos + 1);
                    'â':
                        TextVar := CopyStr(TextVar, 1, Pos - 1) + '&acirc;' + CopyStr(TextVar, Pos + 1);
                    'À':
                        TextVar := CopyStr(TextVar, 1, Pos - 1) + '&Agrave;' + CopyStr(TextVar, Pos + 1);
                    'Á':
                        TextVar := CopyStr(TextVar, 1, Pos - 1) + '&Aacute;' + CopyStr(TextVar, Pos + 1);
                    'Â':
                        TextVar := CopyStr(TextVar, 1, Pos - 1) + '&Acirc;' + CopyStr(TextVar, Pos + 1);
                end;
                Pos := StrPos(TextVar, Test);
            end;
        end;

        Test := AMP_MASK;
        Pos := StrPos(TextVar, Test);
        while Pos > 0 do begin
            TextVar := CopyStr(TextVar, 1, Pos - 1) + '&amp;' + CopyStr(TextVar, Pos + StrLen(AMP_MASK));
            Pos := StrPos(TextVar, Test);
        end;

        ExitStr := TextVar;
    end;

    [Scope('Internal')]
    procedure SetData(PDF_PaymentProposal: Record "OPP Payment Proposal"; PDF_PaymentProposalHead: Record "OPP Payment Proposal Head"; PDF_FaxNr: Boolean)
    begin
        "OPP Payment Proposal" := PDF_PaymentProposal;
        "OPP Payment Proposal Head" := PDF_PaymentProposalHead;
        PrintFaxNo := PDF_FaxNr;
    end;

    local procedure _KVSF_()
    begin
    end;

    local procedure CheckCompanyLocationAddr()
    var
        CompanyLocationLoc: Record "Company Location";
        UserSetupLoc: Record "User Setup";
    begin
        // Start KVS003.LUDU
        UserSetupLoc.Get(UserId);
        if CompanyLocationLoc.Get(UserSetupLoc."Company Location Code") then begin
            CompanyInfo.Name := CompanyLocationLoc.Name;
            CompanyInfo."Name 2" := CompanyLocationLoc."Name 2";
            CompanyInfo.Address := CompanyLocationLoc.Address;
            CompanyInfo."Address 2" := CompanyLocationLoc."Address 2";
            CompanyInfo.City := CompanyLocationLoc.City;
            CompanyInfo."Post Code" := CompanyLocationLoc."Post Code";
            CompanyInfo."Phone No." := CompanyLocationLoc."Phone No.";
            CompanyInfo."Fax No." := CompanyLocationLoc."Fax No.";
            CompanyInfo."Country/Region Code" := CompanyLocationLoc."Country/Region Code";
            CompanyInfo."E-Mail" := CompanyLocationLoc."E-Mail";
            CompanyInfo."Home Page" := CompanyLocationLoc."Home Page";
            CompanyInfo."Letter Short Address" := CompanyLocationLoc."Letter Short Address";
        end;
        // Stop KVS003.LUDU
    end;

    local procedure _HIS_()
    begin
    end;

    local procedure CheckCompanyLocationLanguage(pLanguageCode: Code[10])
    var
        rLocDocText: Record "Location Document Text";
        UserSetupLoc: Record "User Setup";
        rDocText: Record "Document Text Translation";
    begin
        // HIS109.Dako++
        //IF pLanguageCode = '' THEN
        //  EXIT;
        UserSetupLoc.Get(UserId);
        if CompanyLocation.Get(UserSetupLoc."Company Location Code") then begin
            //CompanyLocation.CALCFIELDS("Footer Logo");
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
        end else begin
            rDocText.SetRange("Language Code", pLanguageCode);
            if not rDocText.FindFirst then begin
                rDocText.Reset;
                rDocText.SetRange("Default Language", true);
            end;
            if rDocText.FindFirst then begin
                CompanyLocation.Init;
                CompanyLocation."Footer Text Left 1" := rDocText."Footer Text Left 1";
                CompanyLocation."Footer Text Left 2" := rDocText."Footer Text Left 2";
                CompanyLocation."Footer Text Left 3" := rDocText."Footer Text Left 3";
                CompanyLocation."Footer Text Left 4" := rDocText."Footer Text Left 4";
                CompanyLocation."Footer Text Left 5" := rDocText."Footer Text Left 5";
                CompanyLocation."Footer Text Left 6" := rDocText."Footer Text Left 6";
                CompanyLocation."Footer Text Left 7" := rDocText."Footer Text Left 7";
                //CompanyLocation."Footer Text Left 8" := rDocText."Footer Text Left 8";
                //CompanyLocation."Footer Text Left 9" := rDocText."Footer Text Left 9";
                CompanyLocation."Footer Text Right 1" := rDocText."Footer Text Right 1";
                CompanyLocation."Footer Text Right 2" := rDocText."Footer Text Right 2";
                CompanyLocation."Footer Text Right 3" := rDocText."Footer Text Right 3";
                CompanyLocation."Footer Text Right 4" := rDocText."Footer Text Right 4";
                CompanyLocation."Footer Text Right 5" := rDocText."Footer Text Right 5";
                CompanyLocation."Footer Text Right 6" := rDocText."Footer Text Right 6";
                CompanyLocation."Footer Text Right 7" := rDocText."Footer Text Right 7";
                //CompanyLocation."Footer Text Right 8" := rDocText."Footer Text Right 8";
                //CompanyLocation."Footer Text Right 9" := rDocText."Footer Text Right 9";
            end;
        end;
        // HIS109.Dako++
    end;
}

