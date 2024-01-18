report 50068 "HLG Issued P.Ord. Conf. Rem."
{
    // ---------------------------------------------------------------
    // KUMAVISION AG
    // Modul : KUMAVISION Framework (KFW)
    // ---------------------------------------------------------------
    // The report has been created by copy Report 5005273 (Issued Purchase Delivery Reminder) (see Point 07)
    // Before this copy any changes of the old report 5005273 existed (see Point 01-06).
    // ---------------------------------------------------------------
    // Dev  Name
    // ---------------------------------------------------------------
    // MKL  Michael Kahlert
    // IKR  Ilona Kruck
    // STH  Sebastian Thies
    // MS   Matthias Schubert
    // CMU  Christoph Maute
    // stw  Stephan Weidmann
    // ---------------------------------------------------------------
    // No. Date        DEV  ToDo         Description
    // ---------------------------------------------------------------
    // 01  2007-05-17  MKL  01-02        Extended "VendAddr" dimensions from 8 to 11
    //                                   Added three new address fields in adress section
    // 02  2008-07-31  IKR/STH  01-12    Redesign Report, Extended "PrintOnNotePaper" in Option Requestfilter, Modified Header
    // 03  2008-12-10  MS   01-12.KuQS06 Bugfixings in design
    // 04  2009-01-05  MS   01-12.KuQS04 Bugfixing in design:
    //                                   - correction of printing first header or following headers
    // 05  2009-07-28  MS   01-12.KuQS09 Global EMail Property Length enlarged Text30 -> Text80
    // 06  2009-10-13  MS   01-12.KuQS12 unify printing NoCrossRefSlash (now it is Text60) by using a function of CU "General Lib"
    //                                   (see Roundloop - OnAfterGetrecord)
    // 
    // 07  2010-08-20  MS   42-08        new report created (by copy the equivalent report 5005273 of Purchase Delivery Reminding)
    // 08  2011-11-15  CMU  01-12.05     Transformate CC layout to RDLC
    // 09  2015-01-26  TMI  674          Use document texts from new table "Document Text Translation"
    // 010 2015-08-14  stw  867          Delete Name-4 Fields (ADdr Arrays from 11 to 10)
    DefaultLayout = RDLC;
    RDLCLayout = './src/layout/HLGIssuedPOrdConfRem.rdlc';

    Caption = 'Issued Purch. Order Conf. Rem.';

    dataset
    {
        dataitem("Issued P.Ord. Conf. Rem. Hdr."; "Issued P.Ord. Conf. Rem. Hdr.")
        {
            DataItemTableView = SORTING("No.");
            RequestFilterFields = "No.";
            RequestFilterHeading = 'Purch. Order Conf. Rem.';
            column(Issued_P_Ord__Conf__Rem__Hdr__No_; "No.")
            {
            }
            dataitem("Integer"; "Integer")
            {
                DataItemTableView = SORTING(Number) WHERE(Number = CONST(1));
                column(FORMAT__Issued_P_Ord__Conf__Rem__Hdr____Document_Date__0_4_; Format("Issued P.Ord. Conf. Rem. Hdr."."Document Date", 0, 4))
                {
                }
                column(Issued_P_Ord__Conf__Rem__Hdr____Your_Reference_; "Issued P.Ord. Conf. Rem. Hdr."."Your Reference")
                {
                }
                column(Issued_P_Ord__Conf__Rem__Hdr____Due_Date_; "Issued P.Ord. Conf. Rem. Hdr."."Due Date")
                {
                }
                column(Issued_P_Ord__Conf__Rem__Hdr____Vendor_No__; "Issued P.Ord. Conf. Rem. Hdr."."Vendor No.")
                {
                }
                column(CompanyInfo__Home_Page_; CompanyInfo."Home Page")
                {
                }
                column(CompanyInfo__Fax_No__; CompanyInfo."Fax No.")
                {
                }
                column(EMail; EMail)
                {
                }
                column(PhoneNo; PhoneNo)
                {
                }
                column(Clerk; Clerk)
                {
                }
                column(STRSUBSTNO_Text1140000_FORMAT_CurrReport_PAGENO__; StrSubstNo(Text1140000, Format(CurrReport.PageNo)))
                {
                }
                column(PageCaption; Text1140000)
                {
                }
                column(CompanyAddr2_6_; CompanyAddr2[6])
                {
                }
                column(CompanyInfo2_Picture; CompanyInfo2.Picture)
                {
                }
                column(CompanyAddr2_5_; CompanyAddr2[5])
                {
                }
                column(ClerkText; ClerkText)
                {
                }
                column(CompanyAddr2_4_; CompanyAddr2[4])
                {
                }
                column(ReferenceText; ReferenceText)
                {
                }
                column(CompanyInfo1_Picture; CompanyInfo1.Picture)
                {
                }
                column(SenderWindow; SenderWindow)
                {
                }
                column(Issued_P_Ord__Conf__Rem__Hdr____No__; "Issued P.Ord. Conf. Rem. Hdr."."No.")
                {
                }
                column(CompanyAddr_4_; CompanyAddr[4])
                {
                }
                column(CompanyInfo_Picture; CompanyInfo.Picture)
                {
                }
                column(CompanyAddr_5_; CompanyAddr[5])
                {
                }
                column(CompanyAddr_6_; CompanyAddr[6])
                {
                }
                column(CompanyAddr_3_; CompanyAddr[3])
                {
                }
                column(VendAddr_1_; VendAddr[1])
                {
                }
                column(VendAddr_2_; VendAddr[2])
                {
                }
                column(VendAddr_3_; VendAddr[3])
                {
                }
                column(VendAddr_4_; VendAddr[4])
                {
                }
                column(VendAddr_5_; VendAddr[5])
                {
                }
                column(VendAddr_6_; VendAddr[6])
                {
                }
                column(VendAddr_7_; VendAddr[7])
                {
                }
                column(VendAddr_8_; VendAddr[8])
                {
                }
                column(VendAddr_9_; VendAddr[9])
                {
                }
                column(VendAddr_10_; VendAddr[10])
                {
                }
                column(CompanyAddr2_3_; CompanyAddr2[3])
                {
                }
                column(CompanyAddr_2_; CompanyAddr[2])
                {
                }
                column(CompanyAddr2_2_; CompanyAddr2[2])
                {
                }
                column(CompanyAddr_1_; CompanyAddr[1])
                {
                }
                column(CompanyAddr2_1_; CompanyAddr2[1])
                {
                }
                column(CompanyInfo_Picture_Control5048812; CompanyInfo.Picture)
                {
                }
                column(CompanyInfo1_Picture_Control5048813; CompanyInfo1.Picture)
                {
                }
                column(CompanyInfo2_Picture_Control5048814; CompanyInfo2.Picture)
                {
                }
                column(Issued_P_Ord__Conf__Rem__Hdr____No___Control5048816; "Issued P.Ord. Conf. Rem. Hdr."."No.")
                {
                }
                column(STRSUBSTNO_Text1140000_FORMAT_CurrReport_PAGENO___Control5048818; StrSubstNo(Text1140000, Format(CurrReport.PageNo)))
                {
                }
                column(FORMAT__Issued_P_Ord__Conf__Rem__Hdr____Document_Date__0_4__Control5048819; Format("Issued P.Ord. Conf. Rem. Hdr."."Document Date", 0, 4))
                {
                }
                column(FooterText_Left_2_; DocTextTranslation."Footer Text Left 2")
                {
                }
                column(FooterText_Left_1_; DocTextTranslation."Footer Text Left 1")
                {
                }
                column(FooterText_Left_3_; DocTextTranslation."Footer Text Left 3")
                {
                }
                column(FooterText_Left_4_; DocTextTranslation."Footer Text Left 4")
                {
                }
                column(FooterText_Center_Left_4_; DocTextTranslation."Footer Text Center-Left 4")
                {
                }
                column(FooterText_Center_Left_3_; DocTextTranslation."Footer Text Center-Left 3")
                {
                }
                column(FooterText_Center_Left_2_; DocTextTranslation."Footer Text Center-Left 2")
                {
                }
                column(FooterText_Center_Left_1_; DocTextTranslation."Footer Text Center-Left 1")
                {
                }
                column(FooterText_Center_Right_4_; DocTextTranslation."Footer Text Center-Right 4")
                {
                }
                column(FooterText_Center_Right_3_; DocTextTranslation."Footer Text Center-Right 3")
                {
                }
                column(FooterText_Center_Right_2_; DocTextTranslation."Footer Text Center-Right 2")
                {
                }
                column(FooterText_Center_Right_1_; DocTextTranslation."Footer Text Center-Right 1")
                {
                }
                column(FooterText_Right_1_; DocTextTranslation."Footer Text Right 1")
                {
                }
                column(FooterText_Right_2_; DocTextTranslation."Footer Text Right 2")
                {
                }
                column(FooterText_Right_3_; DocTextTranslation."Footer Text Right 3")
                {
                }
                column(FooterText_Right_4_; DocTextTranslation."Footer Text Right 4")
                {
                }
                column(FORMAT__Issued_P_Ord__Conf__Rem__Hdr____Document_Date__0_4_Caption; FORMAT__Issued_P_Ord__Conf__Rem__Hdr____Document_Date__0_4_CaptionLbl)
                {
                }
                column(Telefonnr_Caption; Telefonnr_CaptionLbl)
                {
                }
                column(CompanyInfo__Fax_No__Caption; CompanyInfo__Fax_No__CaptionLbl)
                {
                }
                column(Issued_P_Ord__Conf__Rem__Hdr____Vendor_No__Caption; Issued_P_Ord__Conf__Rem__Hdr____Vendor_No__CaptionLbl)
                {
                }
                column(E_MailCaption; E_MailCaptionLbl)
                {
                }
                column(CompanyInfo__Home_Page_Caption; CompanyInfo__Home_Page_CaptionLbl)
                {
                }
                column(Issued_P_Ord__Conf__Rem__Hdr____Due_Date_Caption; "Issued P.Ord. Conf. Rem. Hdr.".FieldCaption("Due Date"))
                {
                }
                column("BestellbestätigungsanmahnungCaption"; BestellbestätigungsanmahnungCaptionLbl)
                {
                }
                column("BestellbestätigungsanmahnungCaption_Control5048815"; BestellbestätigungsanmahnungCaption_Control5048815Lbl)
                {
                }
                column(FORMAT__Issued_P_Ord__Conf__Rem__Hdr____Document_Date__0_4__Control5048819Caption; FORMAT__Issued_P_Ord__Conf__Rem__Hdr____Document_Date__0_4__Control5048819CaptionLbl)
                {
                }
                column(Integer_Number; Number)
                {
                }
                column(CustVendNoCaption; CustVendNoCaptionLbl)
                {
                }
                column(YourVATNoCaption; txtYourVATNoCaption)
                {
                }
                column(OurAccountNo; tOurAccountNo)
                {
                }
                column(DocNoCaption; DocNoCaptionLbl)
                {
                }
                column(PageCaptionLbl; PageCaptionLbl)
                {
                }
                dataitem("P.Ord. Conf. Rem. Comment Line"; "P.Ord. Conf. Rem. Comment Line")
                {
                    DataItemLink = "No." = FIELD("No.");
                    DataItemLinkReference = "Issued P.Ord. Conf. Rem. Hdr.";
                    DataItemTableView = SORTING("Document Type", "No.", "Line No.");
                    column(FORMAT__P_Ord__Conf__Rem__Comment_Line__Date_0_1_; Format("P.Ord. Conf. Rem. Comment Line".Date, 0, 1))
                    {
                    }
                    column(P_Ord__Conf__Rem__Comment_Line__P_Ord__Conf__Rem__Comment_Line__Comment; "P.Ord. Conf. Rem. Comment Line".Comment)
                    {
                    }
                    column(P_Ord__Conf__Rem__Comment_Line_Document_Type; "Document Type")
                    {
                    }
                    column(P_Ord__Conf__Rem__Comment_Line_No_; "No.")
                    {
                    }
                    column(P_Ord__Conf__Rem__Comment_Line_Line_No_; "Line No.")
                    {
                    }

                    trigger OnPreDataItem()
                    begin
                        // start kfw04.MS
                        FirstPage := false;
                        // stop kfw04.MS

                        // start kfw02.ikr
                        if not ShowComments then
                            CurrReport.Break;
                        // stop kfw02.ikr

                        // start KFW07.MS
                        RemindDateText := '';
                        // stop kfw07.MS
                    end;
                }
                dataitem("Issued P.Ord. Conf. Rem. Line"; "Issued P.Ord. Conf. Rem. Line")
                {
                    DataItemLink = "Document No." = FIELD("No.");
                    DataItemLinkReference = "Issued P.Ord. Conf. Rem. Hdr.";
                    DataItemTableView = SORTING("Document No.", "Line No.");
                    column(Issued_P_Ord__Conf__Rem__Line_Description; Description)
                    {
                    }
                    column(Issued_P_Ord__Conf__Rem__Line_Description2; "Description 2")
                    {
                    }
                    column(Issued_P_Ord__Conf__Rem__Line__Order_No__; "Order No.")
                    {
                    }
                    column(Issued_P_Ord__Conf__Rem__Line__Requested_Receipt_Date_; "Requested Receipt Date")
                    {
                    }
                    column(Outstanding_P_Ord__Quantity; RemindDateText)
                    {
                    }
                    column(Issued_P_Ord__Conf__Rem__Line_Quantity; Quantity)
                    {
                    }
                    column(Issued_P_Ord__Conf__Rem__Line_Description_Control34; Description)
                    {
                    }
                    column(NoCrossRefSlash; NoCrossRefSlash)
                    {
                    }
                    column(Issued_P_Ord__Conf__Rem__Line__Issued_P_Ord__Conf__Rem__Line___Unit_of_Measure_; "Issued P.Ord. Conf. Rem. Line"."Unit of Measure")
                    {
                    }
                    column(Issued_P_Ord__Conf__Rem__Line_Description_Control31; Description)
                    {
                    }
                    column(Issued_P_Ord__Conf__Rem__Line__Order_No__Caption; Issued_P_Ord__Conf__Rem__Line__Order_No__CaptionLbl)
                    {
                    }
                    column(Issued_P_Ord__Conf__Rem__Line__Requested_Receipt_Date_Caption; Issued_P_Ord__Conf__Rem__Line__Requested_Receipt_Date_CaptionLbl)
                    {
                    }
                    column(Issued_P_Ord__Conf__Rem__Line_QuantityCaption; FieldCaption(Quantity))
                    {
                    }
                    column(BeschreibungCaption; BeschreibungCaptionLbl)
                    {
                    }
                    column(EinheitCaption; EinheitCaptionLbl)
                    {
                    }
                    column(Nr__Externe_Nr_Caption; Nr__Externe_Nr_CaptionLbl)
                    {
                    }
                    column(Outstanding_P_Ord__QuantityCaption; Outstanding_P_Ord__QuantityCaptionLbl)
                    {
                    }
                    column(Issued_P_Ord__Conf__Rem__Line_Document_No_; "Document No.")
                    {
                    }
                    column(Issued_P_Ord__Conf__Rem__Line_Line_No_; "Line No.")
                    {
                    }

                    trigger OnAfterGetRecord()
                    begin
                        // start kfw06.MS
                        //NoCrossRefSlash :=
                        //  GenLib.CalcNoCrossRefSlash(
                        //    '', "No.", "Vendor Item No.", MAXSTRLEN(NoCrossRefSlash));
                        // stop kfw06.MS
                        // HIS.DAKO++
                        NoCrossRefSlash := "Vendor Item No.";
                        // HIS.DAKO--

                        if (Type = Type::"Account (G/L)") then begin
                            "No." := ''
                        end;

                        // start KFW07.MS
                        RemindDateText := '';
                        if (Type <> Type::" ") and ("No." <> '') then begin
                            case PurchSetup."Def. P.Ord.Conf. Rem. Date F." of
                                PurchSetup."Def. P.Ord.Conf. Rem. Date F."::"Document Date":
                                    begin
                                        if "Document Date (Order)" <> 0D then
                                            RemindDateText := Format("Document Date (Order)");
                                    end;
                                PurchSetup."Def. P.Ord.Conf. Rem. Date F."::"Order Date":
                                    begin
                                        if "Order Date (Order)" <> 0D then
                                            RemindDateText := Format("Order Date (Order)");
                                    end;
                            end;
                        end;
                        // stop KFW07.MS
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
                        if Find('+') then begin
                            EndLineNo := "Line No." + 1;
                            repeat
                                Continue := Type = Type::" ";
                                if Continue and (Description = '') then
                                    EndLineNo := "Line No.";
                            until (Next(-1) = 0) or not Continue;
                        end;

                        SetFilter("Line No.", '<%1', EndLineNo);
                    end;
                }
                dataitem(IssuedDelivRemindLine2; "Issued P.Ord. Conf. Rem. Line")
                {
                    DataItemLink = "Document No." = FIELD("No.");
                    DataItemLinkReference = "Issued P.Ord. Conf. Rem. Hdr.";
                    DataItemTableView = SORTING("Document No.", "Line No.");
                    column(IssuedDelivRemindLine2_Description; Description)
                    {
                    }
                    column(IssuedDelivRemindLine2_Document_No_; "Document No.")
                    {
                    }
                    column(IssuedDelivRemindLine2_Line_No_; "Line No.")
                    {
                    }

                    trigger OnPreDataItem()
                    begin
                        // start KFW07.MS
                        RemindDateText := '';
                        // stop kfw07.MS

                        SetFilter("Line No.", '>=%1', EndLineNo);
                    end;
                }

                trigger OnAfterGetRecord()
                begin
                    // start kfw02.sth
                    FirstPage := true;
                    // stop kfw02.sth
                end;
            }

            trigger OnAfterGetRecord()
            begin
                FormatAdrProfessional.IssPurchOrdConfRemindVend(VendAddr, "Issued P.Ord. Conf. Rem. Hdr.");

                // start KFW009.tmi
                DocTextTranslation.GetLanguage("Language Code");
                // stop KFW009.tmi

                // start kfw02.sth
                SenderWindow := CompanyInfo."Letter Short Address";

                if not PrintOnNotePaper then begin
                    case SalesSetup."Logo Position on Documents" of
                        SalesSetup."Logo Position on Documents"::Left,
                        SalesSetup."Logo Position on Documents"::Center:
                            begin
                                FormatAddr.Company(CompanyAddr2, CompanyInfo);
                            end;
                        SalesSetup."Logo Position on Documents"::Right,
                        SalesSetup."Logo Position on Documents"::"No Logo":
                            begin
                                FormatAddr.Company(CompanyAddr, CompanyInfo);
                            end;
                    end;
                end
                else begin
                    Clear(CompanyInfo.Picture);
                    Clear(CompanyInfo1.Picture);
                    Clear(CompanyInfo2.Picture);
                end;

                // stop kfw02.ikr

                if "Your Reference" = '' then
                    ReferenceText := ''
                else
                    ReferenceText := FieldCaption("Your Reference");

                // start kfw02.ikr
                if "Issued P.Ord. Conf. Rem. Hdr."."Assigned User ID" = '' then begin
                    Clear(AssignedUser);
                    ClerkText := '';
                    Clerk := '';
                    // HIS479.DAKO++
                    PurchSetup.Get;
                    if PurchSetup."Mail Address Order Conf." <> '' then
                        EMail := PurchSetup."Mail Address Order Conf.";
                    // HIS479.DAKO--
                end else begin
                    if AssignedUser.Get("Issued P.Ord. Conf. Rem. Hdr."."Assigned User ID") then begin
                        if AssignedUser."Salespers./Purch. Code" <> '' then begin
                            if SalesPurchPerson2.Get(AssignedUser."Salespers./Purch. Code") then begin
                                ClerkText := C_KFW000;
                                Clerk := SalesPurchPerson2.Name;
                                PhoneNo := SalesPurchPerson2."Phone No.";
                                EMail := SalesPurchPerson2."E-Mail";
                            end
                            else begin
                                Clear(AssignedUser);
                                ClerkText := '';
                                Clerk := '';
                            end;
                        end
                        else begin
                            Clear(AssignedUser);
                            ClerkText := '';
                            Clerk := '';
                        end;
                    end
                    else begin
                        Clear(AssignedUser);
                        ClerkText := '';
                        Clerk := '';
                    end;
                end;
                if PhoneNo = '' then begin
                    PhoneNo := CompanyInfo."Phone No.";
                end;

                if EMail = '' then begin
                    EMail := CompanyInfo."E-Mail";
                end;

                // stop kfw02.ikr

                CurrReport.PageNo := 1;
                // DAKO++
                rVendor.Get("Issued P.Ord. Conf. Rem. Hdr."."Vendor No.");
                if rVendor."Our Account No." <> '' then
                    tOurAccountNo := rVendor."Our Account No."
                else
                    tOurAccountNo := rVendor."No.";
                // DAKO--
                if not CurrReport.Preview then
                    IssuedDelivRemindPrintCounter.Run("Issued P.Ord. Conf. Rem. Hdr.");
            end;
        }
    }

    requestpage
    {

        layout
        {
            area(content)
            {
                group(Optionen)
                {
                    Caption = 'Options';
                    field(ShowComments; ShowComments)
                    {
                        Caption = 'Show Comments';
                    }
                    field(PrintOnNotePaper; PrintOnNotePaper)
                    {
                        Caption = 'Print with Notepaper';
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

    trigger OnInitReport()
    begin
        GLSetup.Get;
    end;

    trigger OnPreReport()
    begin
        // start kfw02.sth, KFW07.MS
        CompanyInfo.Get;
        PurchSetup.Get;
        SalesSetup.Get;

        case SalesSetup."Logo Position on Documents" of
            SalesSetup."Logo Position on Documents"::"No Logo":
                ;
            SalesSetup."Logo Position on Documents"::Left:
                begin
                    CompanyInfo.CalcFields(Picture);
                end;
            SalesSetup."Logo Position on Documents"::Center:
                begin
                    CompanyInfo1.Get;
                    CompanyInfo1.CalcFields(Picture);
                end;
            SalesSetup."Logo Position on Documents"::Right:
                begin
                    CompanyInfo2.Get;
                    CompanyInfo2.CalcFields(Picture);
                end;
        end;
        // stop kfw02.sth, stop KFW07.MS
    end;

    var
        Text1140000: Label 'Page %1';
        CompanyInfo: Record "Company Information";
        IssuedDelivRemindPrintCounter: Codeunit "Iss. P.Ord. Conf. Rem. printed";
        FormatAddr: Codeunit "Format Address";
        FormatAdrProfessional: Codeunit "Format Adress Comfort";
        VendAddr: array[10] of Text[50];
        CompanyAddr: array[10] of Text[50];
        ReferenceText: Text[30];
        TotalText: Text[50];
        TotalInclVATText: Text[50];
        StartLineNo: Integer;
        EndLineNo: Integer;
        Continue: Boolean;
        TypeInt: Integer;
        _kfw_: Integer;
        GLSetup: Record "General Ledger Setup";
        SalesSetup: Record "Sales & Receivables Setup";
        PurchSetup: Record "Purchases & Payables Setup";
        CompanyInfo1: Record "Company Information";
        CompanyInfo2: Record "Company Information";
        AssignedUser: Record "User Setup";
        SalesPurchPerson2: Record "Salesperson/Purchaser";
        ResponsibilityCenter: Record "Responsibility Center";
        ClerkText: Text[50];
        Clerk: Text[50];
        PhoneNo: Text[30];
        EMail: Text[80];
        CompanyAddr2: array[10] of Text[50];
        YourOrder: Text[30];
        NoCrossRefSlash: Text[60];
        SenderWindow: Text[80];
        [InDataSet]
        PrintOnNotePaper: Boolean;
        FirstPage: Boolean;
        [InDataSet]
        ShowComments: Boolean;
        i: Integer;
        PageCaptionLbl: Label 'Page';
        C_KFW000: Label 'Clerk';
        C_KFW001: Label '/';
        GenLib: Codeunit "General Lib";
        RemindDateText: Text[30];
        FORMAT__Issued_P_Ord__Conf__Rem__Hdr____Document_Date__0_4_CaptionLbl: Label 'Date';
        Telefonnr_CaptionLbl: Label 'Phone No.';
        CompanyInfo__Fax_No__CaptionLbl: Label 'Fax No.';
        Issued_P_Ord__Conf__Rem__Hdr____Vendor_No__CaptionLbl: Label 'Vendor';
        E_MailCaptionLbl: Label 'E-Mail';
        CompanyInfo__Home_Page_CaptionLbl: Label 'Home Page';
        "BestellbestätigungsanmahnungCaptionLbl": Label 'Purch. Order Conf. Rem.';
        "BestellbestätigungsanmahnungCaption_Control5048815Lbl": Label 'Purch. Order Conf. Rem.';
        FORMAT__Issued_P_Ord__Conf__Rem__Hdr____Document_Date__0_4__Control5048819CaptionLbl: Label 'Date';
        Issued_P_Ord__Conf__Rem__Line__Order_No__CaptionLbl: Label 'Order No.';
        Issued_P_Ord__Conf__Rem__Line__Requested_Receipt_Date_CaptionLbl: Label 'Purch. Order Expected Receipt Date';
        BeschreibungCaptionLbl: Label 'Description';
        EinheitCaptionLbl: Label 'Unit of Measure';
        Nr__Externe_Nr_CaptionLbl: Label 'No./Description';
        Outstanding_P_Ord__QuantityCaptionLbl: Label 'Date';
        DocTextTranslation: Record "Document Text Translation";
        CustVendNoCaptionLbl: Label 'Vendor';
        txtYourVATNoCaption: Label 'Your VAT Reg. No.';
        DocDateCaptionLbl: Label 'Date';
        tOurAccountNo: Text[30];
        rVendor: Record Vendor;
        DocNoCaptionLbl: Label 'Document No.';
}

