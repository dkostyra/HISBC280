report 50079 "HISHIN CRK Account"
{
    DefaultLayout = RDLC;
    RDLCLayout = './src/layout/HINCRKAccount.rdlc';
    Caption = 'TE-Account';

    dataset
    {
        dataitem("CRK Account"; "CRK Account")
        {
            CalcFields = "Total Amount (LCY)", "Total Payed (LCY)", "Total Charged Job (LCY)", "Total Taxfree (LCY)", "Total Tax Liable (LCY)";
            DataItemTableView = SORTING("Account State", "No.") WHERE("Account State" = FILTER(< Posted));
            PrintOnlyIfDetail = true;
            RequestFilterFields = "No.";
            column(STRSUBSTNO___1__2__TODAY_FORMAT_TIME_5__; StrSubstNo('%1,%2', Today, Format(Time, 5)))
            {
            }
            column(COMPANYNAME; CompanyName)
            {
            }
            column("USERID"; UserId)
            {
            }
            column(STRSUBSTNO_Text50000__No___; StrSubstNo(Text50000, "No."))
            {
            }
            column("GETFILTERS"; GetFilters)
            {
            }
            column(SortiertText; SortiertText)
            {
            }
            column(Teststring; Teststring)
            {
            }
            column(TE_Account_Description; Description)
            {
            }
            column(TE_Account__Description_2_; "Description 2")
            {
            }
            column(TE_Account__Period_Start_Date_; "Period Start Date")
            {
            }
            column(TE_Account__Period_Final_Date_; "Period Final Date")
            {
            }
            column(TE_Account__Account_Date_; "Account Date")
            {
            }
            column(TE_Account__External_Document_No__; "External Document-No.")
            {
            }
            column(TE_Account__Post_Date_; "Posting Date")
            {
            }
            column(STRSUBSTNO___1___2___Employee_No___Name_; StrSubstNo('%1, %2', "Employee-No.", Name))
            {
            }
            column(VendorAcc__Bank_Account_No__; VendorAcc."Bank Account No.")
            {
            }
            column(VendorAcc__Bank_Branch_No__; VendorAcc."Bank Branch No.")
            {
            }
            column(VendorAcc_Name; VendorAcc.Name)
            {
            }
            column(LastAccount; LastAccount)
            {
            }
            column(TE_Account__Total_Payed__LCY__; "Total Payed (LCY)")
            {
            }
            column(TE_Account__Total_Amount__LCY__; "Total Amount (LCY)")
            {
            }
            column(STRSUBSTNO___1___2___Company_Information__City_TODAY_; StrSubstNo('%1, %2', "Company Information".City, Today))
            {
            }
            column(TE_Account_Name; Name)
            {
            }
            column(TE_Account__Total_Tax_Liable__LCY__; "Total Tax Liable (LCY)")
            {
            }
            column(TE_Account__Total_Charged_Job__LCY__; "Total Charged Job (LCY)")
            {
            }
            column(CurrReport_PAGENOCaption; CurrReport_PAGENOCaptionLbl)
            {
            }
            column(TE_Account_DescriptionCaption; FieldCaption(Description))
            {
            }
            column(Periode_Caption; Periode_CaptionLbl)
            {
            }
            column(TE_Account__Account_Date_Caption; FieldCaption("Account Date"))
            {
            }
            column(TE_Account__External_Document_No__Caption; FieldCaption("External Document-No."))
            {
            }
            column(TE_Account__Post_Date_Caption; FieldCaption("Posting Date"))
            {
            }
            column(MitarbeiterCaption; MitarbeiterCaptionLbl)
            {
            }
            column(EmptyStringCaption; EmptyStringCaptionLbl)
            {
            }
            column(TotalCaption; TotalCaptionLbl)
            {
            }
            column(EmptyStringCaption_Control44; EmptyStringCaption_Control44Lbl)
            {
            }
            column("Für_die_Richtigkeit_Caption"; Für_die_Richtigkeit_CaptionLbl)
            {
            }
            column("Geprüft_durch_Caption"; Geprüft_durch_CaptionLbl)
            {
            }
            column(EmptyStringCaption_Control63; EmptyStringCaption_Control63Lbl)
            {
            }
            column(TE_Account_No_; "No.")
            {
            }
            column(IBAN; IBAN)
            {
            }
            column(SWIFT; SWIFT)
            {
            }
            column(Bankaccount; BankAccount)
            {
            }
            column(Print_Bankaccount; TESetup."Print Bankaccount")
            {
            }
            dataitem("CRK Part Account"; "CRK Part Account")
            {
                DataItemLink = "Account No." = FIELD("No.");
                DataItemTableView = SORTING("Account No.", "Part Account No.");
                PrintOnlyIfDetail = true;
                column(Partaccounttext; Partaccounttext)
                {
                }
                column(TE_Part_Account__Travel_No__; "Travel No.")
                {
                }
                column(TE_Part_Account_Account_No_; "Account No.")
                {
                }
                column(TE_Part_Account_Part_Account_No_; "Part Account No.")
                {
                }
                dataitem("CRK Splitting"; "CRK Splitting")
                {
                    DataItemLink = "Account No." = FIELD("Account No."), "Part Account No." = FIELD("Part Account No.");
                    DataItemTableView = SORTING("Table No.", "Account No.", "Part Account No.", "Line No.", "Date From", "Time From") WHERE("Table No." = FILTER(5050275));
                    column(PartTravelText; PartTravelText)
                    {
                    }
                    column(TE_Splitting_Table_No_; "Table No.")
                    {
                    }
                    column(TE_Splitting_Account_No_; "Account No.")
                    {
                    }
                    column(TE_Splitting_Part_Account_No_; "Part Account No.")
                    {
                    }
                    column(TE_Splitting_Line_No_; "Line No.")
                    {
                    }
                    column(TE_Splitting_Splitting_Line_No_; "Splitting Line No.")
                    {
                    }

                    trigger OnAfterGetRecord()
                    begin
                        PartTravelText :=
                            StrSubstNo(Text50002, Description, "Date From", "Time From", "Date Until", "Time Until", "Travel-Type");
                    end;
                }
                dataitem("CRK Part Account Line"; "CRK Part Account Line")
                {
                    DataItemLink = "Account No." = FIELD("Account No."), "Part Account No." = FIELD("Part Account No.");
                    DataItemLinkReference = "CRK Part Account";
                    DataItemTableView = SORTING("Account No.", "Part Account No.", "Line No.") WHERE("Voucher Type" = FILTER(<> ''));
                    column(TE_Part_Account_Line_Date; Date)
                    {
                    }
                    column(TE_Part_Account_Line__Voucher_Type_; "Voucher Type")
                    {
                    }
                    column(VouchNo; "CRK Part Account Line"."Voucher No.")
                    {
                    }
                    column(TE_Part_Account_Line_Description; Description)
                    {
                    }
                    column(TE_Part_Account_Line__Total_Amount__LCY__; "Total Amount (LCY)")
                    {
                    }
                    column(TE_Part_Account_Line__Total_Payed_Amount__LCY__; "Total Paid Amount (LCY)")
                    {
                    }
                    column(TE_Part_Account_Line__Job_No__Customer_; "Job No./Customer")
                    {
                    }
                    column(TE_Part_Account_Line__G_L_Account_; "G/L Account")
                    {
                    }
                    column(TE_Part_Account_Line_Quantity; Quantity)
                    {
                        DecimalPlaces = 0 : 5;
                    }
                    column(Currency; "Currency Code")
                    {
                    }
                    column(TE_Part_Account_Line__Amount__LCY__; Amount)
                    {
                    }
                    column(TE_Part_Account_Line__Shortcut_Dimension_1_Code_; "Shortcut Dimension 1 Code")
                    {
                    }
                    column(TE_Part_Account_Line__Shortcut_Dimension_2_Code_; "Shortcut Dimension 2 Code")
                    {
                    }
                    column(TE_Part_Account_Line__VAT___; "VAT %")
                    {
                    }
                    column(TE_Part_Account_Line__Total_Liable_Tax__LCY__; "Total Liable Tax (LCY)")
                    {
                    }
                    column(TE_Part_Account_Line__Total_Charged_Job_Amount__LCY__; "Total Charged Job Amount (LCY)")
                    {
                    }
                    column(TE_Part_Account___Travel_Purpose_; "CRK Part Account"."Travel-Purpose")
                    {
                    }
                    column(TE_Part_Account_Line__Total_Amount__LCY___Control41; "Total Amount (LCY)")
                    {
                    }
                    column(TE_Part_Account_Line__Total_Payed_Amount__LCY___Control42; "Total Paid Amount (LCY)")
                    {
                    }
                    column(TE_Part_Account_Line__Total_Liable_Tax__LCY___Control61; "Total Liable Tax (LCY)")
                    {
                    }
                    column(TE_Part_Account_Line__Total_Charged_Job_Amount__LCY___Control70; "Total Charged Job Amount (LCY)")
                    {
                    }
                    column(DatumCaption; DatumCaptionLbl)
                    {
                    }
                    column(Beleg__artCaption; Beleg__artCaptionLbl)
                    {
                    }
                    column(BezeichnungCaption; BezeichnungCaptionLbl)
                    {
                    }
                    column(Gesamt__betragCaption; Gesamt__betragCaptionLbl)
                    {
                    }
                    column("Vergütungs__betragCaption"; Vergütungs__betragCaptionLbl)
                    {
                    }
                    column(ProjektCaption; ProjektCaptionLbl)
                    {
                    }
                    column(Sach__kontoCaption; Sach__kontoCaptionLbl)
                    {
                    }
                    column(MengeCaption; MengeCaptionLbl)
                    {
                    }
                    column(BetragCaption; BetragCaptionLbl)
                    {
                    }
                    column(KTRCaption; KTRCaptionLbl)
                    {
                    }
                    column(KSTCaption; KSTCaptionLbl)
                    {
                    }
                    column(MWST____Caption; MWST____CaptionLbl)
                    {
                    }
                    column(Steuerpfl__BetragCaption; Steuerpfl__BetragCaptionLbl)
                    {
                    }
                    column(Weiterverr__BetragCaption; Weiterverr__BetragCaptionLbl)
                    {
                    }
                    column(SummeCaption; SummeCaptionLbl)
                    {
                    }
                    column(TE_Part_Account_Line_Account_No_; "Account No.")
                    {
                    }
                    column(CurrencyCaption; CurrencyCaption)
                    {
                    }
                    column(VouchCaption; VouchCaption)
                    {
                    }
                    column(TE_Part_Account_Line_Part_Account_No_; "Part Account No.")
                    {
                    }
                    column(TE_Part_Account_Line_Line_No_; "Line No.")
                    {
                    }
                    column(BewirtungsKopf; Bewirtungskopf)
                    {
                    }
                    dataitem(splittingBody; "CRK Splitting")
                    {
                        DataItemLink = "Account No." = FIELD("Account No."), "Part Account No." = FIELD("Part Account No."), "Line No." = FIELD("Line No.");
                        DataItemTableView = SORTING("Table No.", "Account No.", "Part Account No.", "Line No.", "Date From", "Time From") WHERE("Table No." = FILTER(5050256));
                        column(splittingBody__Total_Amount_; "Total Amount")
                        {
                        }
                        column(splittingBody__Total_Amount_Job_; "Total Amount Job")
                        {
                        }
                        column(splittingBody_Dimension1; Dimension1)
                        {
                        }
                        column(splittingBody_Dimension2; Dimension2)
                        {
                        }
                        column(splittingBody__Job_No__Customer_; "Job No./Customer")
                        {
                        }
                        column(SDescription; SDescription)
                        {
                        }
                        column(splittingBody_Table_No_; "Table No.")
                        {
                        }
                        column(splittingBody_Account_No_; "Account No.")
                        {
                        }
                        column(splittingBody_Part_Account_No_; "Part Account No.")
                        {
                        }
                        column(splittingBody_Line_No_; "Line No.")
                        {
                        }
                        column(splittingBody_Splitting_Line_No_; "Splitting Line No.")
                        {
                        }

                        trigger OnAfterGetRecord()
                        begin
                            SDescription := Text50004 + ' ' + Format(splittingBody.Splitting) + ' %';
                            Counter := Counter + 1;
                            if Counter > 1 then begin
                                "CRK Part Account Line"."Amount (LCY)" := 0;
                                "CRK Part Account Line"."Total Charged Job Amount (LCY)" := 0;
                                "CRK Part Account Line"."Total Liable Tax (LCY)" := 0;
                                "CRK Part Account Line"."Total Paid Amount (LCY)" := 0;
                                "CRK Part Account Line"."Total Amount (LCY)" := 0;
                            end;
                        end;

                        trigger OnPreDataItem()
                        begin
                            Counter := 0;
                        end;
                    }

                    trigger OnAfterGetRecord()
                    begin
                        if "CRK Part Account Line"."Paid By" = "CRK Part Account Line"."Paid By"::Employer then
                            if "CRK Account"."Employer To G/L Account" = false then
                                "CRK Part Account Line"."G/L Account" := '';
                        if TEVouchtype.Get("CRK Part Account Line"."Voucher Type") then
                            if TEVouchtype.Category = TEVouchtype.Category::"Payment in Advance" then
                                "CRK Part Account Line"."Total Amount (LCY)" := 0;
                        if ("CRK Part Account Line"."Part Account No." = LastLine."Part Account No.") and
                            (LastLine."Line No." = "CRK Part Account Line"."Line No.") then
                            LastAccount := true;
                        Bewirtungskopf := '';
                        EntertainmentHeader.SetRange(EntertainmentHeader."Table ID", 5050256);
                        EntertainmentHeader.SetRange(EntertainmentHeader."Account No.", "Account No.");
                        EntertainmentHeader.SetRange(EntertainmentHeader."Part Account No.", "Part Account No.");
                        EntertainmentHeader.SetRange(EntertainmentHeader."Part Account Line No.", "Line No.");
                        if EntertainmentHeader.FindFirst then begin
                            Bewirtungskopf := StrSubstNo(Text50009, Format(EntertainmentHeader."Date of Entertainment"), EntertainmentHeader."Place Of Entertainment", EntertainmentHeader."Reason of Entertainment");
                            EntertainmentLine.SetRange(EntertainmentLine."Table ID", 5050256);
                            EntertainmentLine.SetRange(EntertainmentLine."Account No.", "Account No.");
                            EntertainmentLine.SetRange(EntertainmentLine."Part Account No.", "Part Account No.");
                            EntertainmentLine.SetRange(EntertainmentLine."Part Account Line No.", "Line No.");
                            Bewirtungskopf := Bewirtungskopf + Text50010;
                            if EntertainmentLine.FindSet then
                                repeat
                                    Bewirtungskopf := Bewirtungskopf + EntertainmentLine.Person + ', ' + EntertainmentLine.Company + ', ';
                                until EntertainmentLine.Next = 0;


                        end;
                    end;

                    trigger OnPreDataItem()
                    begin
                        TESetup.Get;
                        case Sortierung of
                            0:
                                ;
                            1:
                                SetCurrentKey("Account No.", "Part Account No.", Date);
                            2:
                                SetCurrentKey("Account No.", "Part Account No.", "Voucher Type", Date);
                            3:
                                SetCurrentKey("Account No.", "Part Account No.", "Voucher No.");
                        end;
                    end;
                }

                trigger OnAfterGetRecord()
                begin
                    if "CRK Part Account".Type = Type::Journey then
                        Partaccounttext :=
                          StrSubstNo(Text50001, "Travel-Purpose", "Departure-Place", Destination,
                                      "Departure Date", "Departure Time", "Arrival Date", "Arrival Time")
                    else
                        Partaccounttext :=
                          StrSubstNo('%1 %2 %3', "Travel-Purpose", "Departure-Place", Destination);
                end;
            }

            trigger OnAfterGetRecord()
            begin
                //Returncode Warranty
                //1 no filter
                //2 Employee
                // 3 Calculate warranty employee
                // 4 calculate warranty group

                CalcFields("Account Group Authorization");
                CalcFields("Employee Authorization");
                Teststring := '';
                if "CRK Account"."Account State" = "CRK Account"."Account State"::Entry then
                    Teststring := TestPrintTxt;

                "Company Information".Get;
                LastLine.SetFilter(LastLine."Account No.", "CRK Account"."No.");
                if LastLine.FindLast then;

                IBAN := '';
                SWIFT := '';
                TESetup.Get;
                if TESetup."Print Bankaccount" then
                    if ("CRK Account"."Counter Balance Type" = "Counter Balance Type"::Vendor) or ("CRK Account"."Counter Balance Type" = "Counter Balance Type"::"Incoming Invoice") then begin
                        VendorAcc.SetRange("Vendor No.", "CRK Account"."Counter Balance No.");
                        //war vorher oben: IF VendorAcc.GET("CRK Account"."Counter Balance No.",'RK') THEN begin
                        if VendorAcc.FindFirst then begin
                            IBAN := VendorAcc.IBAN;
                            SWIFT := VendorAcc."SWIFT Code";
                        end;
                    end;
            end;

            trigger OnPreDataItem()
            begin
                if not ValidationHooks.CurrentUserIsExaminantForAccount("CRK Account".GetFilter("No.")) then begin
                    //Returncode Warranty
                    //1 no filter
                    //2 Employee
                    // 3 Calculate warranty employee
                    // 4 calculate warranty group

                    FilterGroup(2);
                    case TEEmployee.AuthorizationAccAndEntry(Employee2, "Account Group Filter") of
                        2:
                            SetRange("Employee-No.", Employee2);
                        3:
                            SetRange("Employee Authorization", true);
                        4:
                            SetRange("Account Group Authorization", true);
                    end;
                    SetFilter("Account Group Filter", "Account Group Filter");
                    FilterGroup(0);
                end;
                CalcFields("Account Group Authorization");
                CalcFields("Employee Authorization");

                SortiertText := Text50007 + ' ';
                if Sortierung = Sortierung::" " then
                    SortiertText += Text50008
                else
                    SortiertText += Format(Sortierung);
                LastAccount := false;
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
                    field(Sortierung; Sortierung)
                    {
                        ApplicationArea = ALL;
                        Caption = 'Document Type';
                        OptionCaption = ' ,Datum,Belegart,Belegnr';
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

    var
        Text50000: Label 'TE-Account %1';
        "Company Information": Record "Company Information";
        TEEmployee: Record "CRK Employee";
        TESetup: Record "CRK Setup";
        TEVouchtype: Record "CRK Voucher Type";
        Partaccounttext: Text[180];
        PartTravelText: Text[180];
        SortiertText: Text[50];
        Text50001: Label '%1 %3 to %4, %5 until %6, %7';
        Text50002: Label 'Part Travel %1 from %2 %3  until %4, %5, Traveltype: %6';
        Sortierung: Option " ",Datum,Belegart,Belegnr;
        Teststring: Text[250];
        Employee2: Code[20];
        TestPrintTxt: Label 'P R I N T T E S T';
        SDescription: Text[100];
        ShowSplitting: Boolean;
        VendorAcc: Record "Vendor Bank Account";
        LastAccount: Boolean;
        LastLine: Record "CRK Part Account Line";
        Counter: Integer;
        Text50004: Label 'Splitting';
        Text50005: Label 'TE';
        Text50007: Label 'Sorted by';
        Text50008: Label 'standard';
        Text50009: Label 'Date %1, Place %2, Reason %3';
        Text50010: Label ', Persons:';
        CurrReport_PAGENOCaptionLbl: Label 'Page';
        Periode_CaptionLbl: Label 'Period:';
        MitarbeiterCaptionLbl: Label 'Employees';
        EmptyStringCaptionLbl: Label '..';
        TotalCaptionLbl: Label 'Total';
        EmptyStringCaption_Control44Lbl: Label '_______________________________';
        "Für_die_Richtigkeit_CaptionLbl": Label 'For accuracy of statement';
        "Geprüft_durch_CaptionLbl": Label 'certificated by:';
        EmptyStringCaption_Control63Lbl: Label '_______________________________';
        DatumCaptionLbl: Label 'Date';
        Beleg__artCaptionLbl: Label 'Vouch- type';
        BezeichnungCaptionLbl: Label 'Description';
        Gesamt__betragCaptionLbl: Label 'Total- amount';
        "Vergütungs__betragCaptionLbl": Label 'Payment- amount';
        ProjektCaptionLbl: Label 'Job';
        Sach__kontoCaptionLbl: Label 'GL- account';
        MengeCaptionLbl: Label 'Quantity';
        BetragCaptionLbl: Label 'Amount';
        KTRCaptionLbl: Label 'PROJECT';
        KSTCaptionLbl: Label 'DEP';
        MWST____CaptionLbl: Label 'VAT (%)';
        Steuerpfl__BetragCaptionLbl: Label 'dutiable amount';
        Weiterverr__BetragCaptionLbl: Label 'Selling amount';
        SummeCaptionLbl: Label 'Sum';
        IBAN: Text[30];
        SWIFT: Text[30];
        BankAccount: Label 'Bank Account';
        Bewirtungskopf: Text[1024];
        EntertainmentHeader: Record "CRK Entertainment";
        EntertainmentLine: Record "CRK Entertainment Line";
        CurrencyCaption: Label 'Currency';
        VouchCaption: Label 'Beleg-Nr.';
        ValidationHooks: Codeunit "CRK Validation Hooks";
}

