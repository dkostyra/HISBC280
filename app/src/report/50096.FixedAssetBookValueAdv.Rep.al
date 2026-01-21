// ---------------------------------------------------------------
// HÖRMANN INFORMATIONSSYSTEME GmbH
// ---------------------------------------------------------------
// Date        Dev     Ticket      Description
// ---------------------------------------------------------------
// 2026-01-15  AnMa    200177249   Correction calculation ReclassAmounts

report 50096 HISFixedAssetBookValueAdv
{
    ApplicationArea = All;
    Caption = 'Fixed Asset - Book Value Adv.';
    DefaultLayout = RDLC;
    Permissions = tabledata "Fixed Asset" = rimd;
    RDLCLayout = './src/layout/FixedAssetBookValueAdv.rdlc';
    UsageCategory = ReportsAndAnalysis;

    dataset
    {
        dataitem(FixedAssetDI; "Fixed Asset")
        {
            RequestFilterFields = "No.", "FA Class Code", "FA Subclass Code", "Budgeted Asset";
            column(BookValueAtEndingDate; BookValueAtEndingDate)
            {
                AutoFormatType = 1;
            }
            column(BookValueAtStartingDate; BookValueAtStartingDate)
            {
                AutoFormatType = 1;
            }
            column(BudgetReport; BudgetReport) { }
            column(COMPANYNAME; CompanyName) { }
            column(DeprBookText; DeprBookText) { }
            column(DisposalAmounts_1_; DisposalAmounts[1])
            {
                AutoFormatType = 1;
            }
            column(DisposalAmounts_2_; DisposalAmounts[2])
            {
                AutoFormatType = 1;
            }
            column(EmptyString; '') { }
            column(FADescription; FADescription) { }
            column(FANo; FANo) { }
            column(Fixed_Asset__No__; "No.") { }
            column(Fixed_Asset__TABLECAPTION__________FAFilter; FixedAssetDI.TableCaption + ': ' + FAFilter) { }
            column(Fixed_Asset_Component_of_Main_Asset; "Component of Main Asset") { }
            column(Fixed_Asset_Description; Description)
            {
                IncludeCaption = true;
            }
            column(Fixed_Asset_FA_Class_Code; "FA Class Code") { }
            column(Fixed_Asset_FA_Location_Code; "FA Location Code") { }
            column(Fixed_Asset_FA_Posting_Group; "FA Posting Group") { }
            column(Fixed_Asset_FA_Subclass_Code; "FA Subclass Code") { }
            column(Fixed_Asset_Global_Dimension_1_Code; "Global Dimension 1 Code") { }
            column(Fixed_Asset_Global_Dimension_2_Code; "Global Dimension 2 Code") { }
            column(FORMAT_Text002__________GroupHeadLine_; Format(TotalTxt + ': ' + GroupHeadLine)) { }
            column(GroupCodeName; GroupCodeName) { }
            column(GroupFieldIndex; GroupFieldIndex) { }
            column(GroupHeadLine; GroupHeadLine) { }
            column(GroupTotals; Format(GroupTotals)) { }
            column(HeadLineText_1_; HeadLineText[1]) { }
            column(HeadLineText_2_; HeadLineText[2]) { }
            column(HeadLineText_3_; HeadLineText[3]) { }
            column(MainGroupHeadLine; MainGroupHeadLine) { }
            column(MainHeadLineText; MainHeadLineText) { }
            column(NetChangeAmounts_1____ReclassAmount; NetChangeAmounts[1] - ReclassAmount)
            {
                AutoFormatType = 1;
            }
            column(NetChangeAmounts_2____ReclassAmount; NetChangeAmounts[2] - ReclassAmount2)
            {
                AutoFormatType = 1;
            }

            column(NetChangeAmounts_2_; NetChangeAmounts[2])
            {
                AutoFormatType = 1;
            }
            column(ReclassAmount_NetChangeAmounts_2_; ReclassAmount2)
            {
                AutoFormatType = 1;
            }
            column(PrintDetails; PrintDetails) { }
            column(ReclassAmount_NetChangeAmounts_4_; ReclassAmount)
            {
                AutoFormatType = 1;
            }
            column(StartAmounts_1_; StartAmounts[1])
            {
                AutoFormatType = 1;
            }
            column(StartAmounts_2_; StartAmounts[2])
            {
                AutoFormatType = 1;
            }
            column(StartGroup; "HISStart Group") { }
            column(Text002__________MainGroupHeadLine; TotalTxt + ': ' + MainGroupHeadLine) { }
            column(TotalEndingAmounts_1__NetChangeAmounts_4_; TotalEndingAmounts[1] + NetChangeAmounts[4])
            {
                AutoFormatType = 1;
            }
            column(TotalEndingAmounts_2_; TotalEndingAmounts[2])
            {
                AutoFormatType = 1;
            }

            trigger OnPreDataItem()
            begin
                case GroupTotals of
                    GroupTotals::"FA Class":
                        begin
                            SetCurrentKey("FA Class Code");
                            GroupFieldIndex := 1;
                        end;
                    GroupTotals::"FA Subclass":
                        begin
                            SetCurrentKey("FA Subclass Code");
                            GroupFieldIndex := 2;
                        end;
                    GroupTotals::"FA Location":
                        begin
                            SetCurrentKey("FA Location Code");
                            GroupFieldIndex := 3;
                        end;
                    GroupTotals::"Main Asset":
                        begin
                            SetCurrentKey("Component of Main Asset");
                            GroupFieldIndex := 4;
                        end;
                    GroupTotals::"Global Dimension 1":
                        begin
                            SetCurrentKey("Global Dimension 1 Code");
                            GroupFieldIndex := 5;
                        end;
                    GroupTotals::"Global Dimension 2":
                        begin
                            SetCurrentKey("Global Dimension 2 Code");
                            GroupFieldIndex := 6;
                        end;
                    GroupTotals::"FA Posting Group":
                        begin
                            SetCurrentKey("FA Posting Group");
                            GroupFieldIndex := 7;
                        end;
                    GroupTotals::"FA Class/Subclass":
                        begin
                            SetCurrentKey("FA Class Code", "FA Subclass Code");
                            GroupFieldIndex := 8;
                        end;
                end;

                if Find('-') then
                    repeat
                        "HISStart Group" := false;
                        "HISEnd Group" := false;
                        Modify();
                    until Next() = 0;

                FAClassFilter := CopyStr(GetFilter("FA Class Code"), 1, MaxStrLen(FAClassFilter));
                if GroupTotals = GroupTotals::"FA Class/Subclass" then
                    if FAClass.Find('-') then
                        repeat
                            SetRange("FA Class Code", FAClass.Code);
                            if Find('-') then begin
                                "HISStart Group" := true;
                                Modify();
                            end;
                            if Find('+') then begin
                                "HISEnd Group" := true;
                                Modify();
                            end;
                            SetFilter("FA Class Code", FAClassFilter);
                        until FAClass.Next() = 0;

                if "HISStart Group" then
                    MakeMainGroupHeadLine();
            end;

            trigger OnAfterGetRecord()
            var
                ModifiedinFAErr: Label '%1 has been modified in fixed asset %2';
            begin
                if not FADeprBook.Get("No.", DeprBookCode) then
                    CurrReport.Skip();
                if SkipRecord() then
                    CurrReport.Skip();

                if GroupTotals = GroupTotals::"FA Posting Group" then
                    if "FA Posting Group" <> FADeprBook."FA Posting Group" then
                        Error(ModifiedinFAErr, FieldCaption("FA Posting Group"), "No.");

                BeforeAmount := 0;
                EndingAmount := 0;
                if BudgetReport then
                    BudgetDepreciation.Calculate(
                      "No.", GetStartingDate(StartingDate), EndingDate, DeprBookCode, BeforeAmount, EndingAmount);

                i := 0;
                while i < NumberOfTypes do begin
                    i := i + 1;
                    case i of
                        1:
                            PostingType := FADeprBook.FieldNo("Acquisition Cost");
                        2:
                            PostingType := FADeprBook.FieldNo(Depreciation);
                        3:
                            PostingType := FADeprBook.FieldNo("Write-Down");
                        4:
                            PostingType := FADeprBook.FieldNo(Appreciation);
                        5:
                            PostingType := FADeprBook.FieldNo("Custom 1");
                        6:
                            PostingType := FADeprBook.FieldNo("Custom 2");
                    end;
                    if StartingDate <= 00000101D then
                        StartAmounts[i] := 0
                    else
                        StartAmounts[i] := FAGenReport.CalcFAPostedAmount("No.", PostingType, Period::"Before Starting Date", StartingDate,
                          EndingDate, DeprBookCode, BeforeAmount, EndingAmount, false, true);
                    NetChangeAmounts[i] :=
                      FAGenReport.CalcFAPostedAmount(
                        "No.", PostingType, Period::"Net Change", StartingDate, EndingDate,
                        DeprBookCode, BeforeAmount, EndingAmount, false, true);

                    // Start HIS Ticket#200177249
                    // Eigene Routine zur Ermittelung Umbuchungen
                    //if i = 1 then
                    // ReclassAmount := FAGenReport.CalcFAPostedAmount(
                    //      "No.", PostingType, Period::"Net Change", StartingDate, EndingDate,
                    //      DeprBookCode, 0, 0, true, true);
                    //if i = 2 then
                    //    ReclassAmount2 := FAGenReport.CalcFAPostedAmount(
                    //         "No.", PostingType, Period::"Net Change", StartingDate, EndingDate,
                    //         DeprBookCode, 0, 0, true, true);

                    if i = 1 then
                        ReclassAmount := CalcFAPostedReclassAmount(
                          "No.", PostingType, StartingDate, EndingDate, DeprBookCode)
                    else
                        ReclassAmount2 := CalcFAPostedReclassAmount(
                          "No.", PostingType, StartingDate, EndingDate, DeprBookCode);
                    // Stop HIS Ticket#200177249

                    if GetPeriodDisposal() then
                        DisposalAmounts[i] := -(StartAmounts[i] + NetChangeAmounts[i])
                    else
                        DisposalAmounts[i] := 0;
                    if (i >= 3) and (i <> 4) then
                        AddPostingType(i - 3);
                end;
                for j := 1 to NumberOfTypes do
                    TotalEndingAmounts[j] := StartAmounts[j] + NetChangeAmounts[j] + DisposalAmounts[j];
                BookValueAtEndingDate := 0;
                BookValueAtStartingDate := 0;
                for j := 1 to NumberOfTypes do begin
                    BookValueAtEndingDate := BookValueAtEndingDate + TotalEndingAmounts[j];
                    BookValueAtStartingDate := BookValueAtStartingDate + StartAmounts[j];
                end;
                MakeGroupHeadLine();
                MakeMainGroupHeadLine();
            end;

            trigger OnPostDataItem()
            begin
                CreateTotals();
            end;
        }
    }

    requestpage
    {
        SaveValues = true;

        layout
        {
            area(Content)
            {
                group(Optionen)
                {
                    Caption = 'Options';

                    field(DeprBookCodeFld; DeprBookCode)
                    {
                        ApplicationArea = All;
                        Caption = 'Depreciation Book';
                        TableRelation = "Depreciation Book";
                    }
                    field(StartingDateFld; StartingDate)
                    {
                        ApplicationArea = All;
                        Caption = 'Starting Date';
                        ShowMandatory = true;
                    }
                    field(EndingDateFld; EndingDate)
                    {
                        ApplicationArea = All;
                        Caption = 'Ending Date';
                        ShowMandatory = true;
                    }
                    field(GroupTotalsFld; GroupTotals)
                    {
                        ApplicationArea = All;
                        Caption = 'Group Totals';
                        OptionCaption = ' ,FA Class,FA Subclass,FA Location,Main Asset,Global Dimension 1,Global Dimension 2,FA Posting Group,FA Class/Subclass';
                    }
                    field(PrintDetailsFld; PrintDetails)
                    {
                        ApplicationArea = All;
                        Caption = 'Print per Fixed Asset';
                    }
                    field(BudgetReportFld; BudgetReport)
                    {
                        ApplicationArea = All;
                        Caption = 'Budget Report';
                    }
                }
            }
        }

        trigger OnOpenPage()
        begin
            if DeprBookCode = '' then begin
                FASetup.Get();
                DeprBookCode := FASetup."Default Depr. Book";
            end;
        end;
    }

    labels
    {
        PageLbl = 'Page';
        AdditionLbl = 'Additions';
        DisposalLbl = 'Dispatchs';
        ReclassificationsLbl = 'Reclassifications/ Appreciations';
        ReclassificationLbl = 'Reclassifications';
        DepreciationsLbl = 'Depreciations';
        AcquisitionCostsLbl = 'Acquisition Costs';
        BookValueLbl = 'Book Values';
        TotalLbl = 'Total';
    }

    trigger OnPreReport()
    var
        BudgetReportTxt: Label '(Budget Report)';
        HeadLineTxt: Label 'Fixed Asset - Book Value Advanced';
    begin
        GLSetup.Get();

        NumberOfTypes := 6;
        DeprBook.Get(DeprBookCode);
        if GroupTotals = GroupTotals::"FA Posting Group" then
            FAGenReport.SetFAPostingGroup(FixedAssetDI, DeprBook.Code);
        FAGenReport.AppendFAPostingFilter(FixedAssetDI, StartingDate, EndingDate);
        FAFilter := CopyStr(FixedAssetDI.GetFilters, 1, MaxStrLen(FAFilter));
        MainHeadLineText := HeadLineTxt;
        if BudgetReport then
            MainHeadLineText := CopyStr(StrSubstNo('%1 %2', MainHeadLineText, BudgetReportTxt), 1, MaxStrLen(MainHeadLineText));
        DeprBookText := StrSubstNo('%1%2 %3', DeprBook.TableCaption, ':', DeprBookCode);
        MakeGroupTotalText();
        FAGenReport.ValidateDates(StartingDate, EndingDate);
        MakeDateText();
        MakeHeadLine();
        if PrintDetails then begin
            FANo := FixedAssetDI.FieldCaption("No.");
            FADescription := FixedAssetDI.FieldCaption(Description);
        end;
    end;

    var
        DeprBook: Record "Depreciation Book";
        DimValue: Record "Dimension Value";
        FAClass: Record "FA Class";
        FADeprBook: Record "FA Depreciation Book";
        FALocation: Record "FA Location";
        FAPostingTypeSetup: Record "FA Posting Type Setup";
        FASetup: Record "FA Setup";
        FASubclass: Record "FA Subclass";
        FA: Record "Fixed Asset";
        BudgetDepreciation: Codeunit "Budget Depreciation";
        FAGenReport: Codeunit "FA General Report";
        BudgetReport, PrintDetails : Boolean;
        DeprBookCode: Code[10];
        AcquisitionDate, DisposalDate, EndingDate, StartingDate : Date;
        BeforeAmount, BookValueAtEndingDate, BookValueAtStartingDate, EndingAmount, GroupReclassAmount, MainGroupReclassAmount, ReclassAmount, ReclassAmount2 : Decimal;
        DisposalAmounts, GroupDisposalAmounts, GroupNetChangeAmounts, GroupStartAmounts, MainGroupDisposalAmounts, MainGroupNetChangeAmounts : array[6] of Decimal;
        NetChangeAmounts, StartAmounts, TotalDisposalAmounts, TotalEndingAmounts, TotalStartAmounts : array[6] of Decimal;
        GroupFieldIndex, i, j, NumberOfTypes, PostingType : Integer;
        TotalTxt: Label 'Total';
        GroupTotals: Option " ","FA Class","FA Subclass","FA Location","Main Asset","Global Dimension 1","Global Dimension 2","FA Posting Group","FA Class/Subclass";
        Period: Option "Before Starting Date","Net Change","at Ending Date";
        DeprBookText, FADescription, FANo : Text;
        EndText, StartText, StartTextYear : Text[30];
        GroupHeadLine, MainGroupHeadLine : Text[50];
        HeadLineText: array[10] of Text[50];
        FAClassFilter, GroupCodeName : Text[80];
        MainHeadLineText: Text[100];
        FAFilter: Text[250];

    var
        GLSetup: Record "General Ledger Setup";

    local procedure AddPostingType(PostingTypePar: Option "Write-Down",Appreciation,"Custom 1","Custom 2")
    var
        k: Integer;
        l: Integer;
    begin
        k := PostingTypePar + 3;
        case PostingTypePar of
            PostingTypePar::"Write-Down":
                FAPostingTypeSetup.Get(DeprBookCode, FAPostingTypeSetup."FA Posting Type"::"Write-Down");
            PostingTypePar::Appreciation:
                FAPostingTypeSetup.Get(DeprBookCode, FAPostingTypeSetup."FA Posting Type"::Appreciation);
            PostingTypePar::"Custom 1":
                FAPostingTypeSetup.Get(DeprBookCode, FAPostingTypeSetup."FA Posting Type"::"Custom 1");
            PostingTypePar::"Custom 2":
                FAPostingTypeSetup.Get(DeprBookCode, FAPostingTypeSetup."FA Posting Type"::"Custom 2");
        end;
        if FAPostingTypeSetup."Depreciation Type" then
            l := 2
        else
            if FAPostingTypeSetup."Acquisition Type" then
                l := 1;
        if l > 0 then begin
            StartAmounts[l] := StartAmounts[l] + StartAmounts[k];
            StartAmounts[k] := 0;
            NetChangeAmounts[l] := NetChangeAmounts[l] + NetChangeAmounts[k];
            NetChangeAmounts[k] := 0;
            DisposalAmounts[l] := DisposalAmounts[l] + DisposalAmounts[k];
            DisposalAmounts[k] := 0;
        end;
    end;

    local procedure CreateTotals()
    begin
        for j := 1 to NumberOfTypes do
            TotalEndingAmounts[j] :=
              TotalStartAmounts[j] + TotalDisposalAmounts[j];
        BookValueAtEndingDate := 0;
        BookValueAtStartingDate := 0;
        for j := 1 to NumberOfTypes do begin
            BookValueAtEndingDate := BookValueAtEndingDate + TotalEndingAmounts[j];
            BookValueAtStartingDate := BookValueAtStartingDate + TotalStartAmounts[j];
        end;
    end;

    local procedure GetPeriodDisposal(): Boolean
    begin
        if DisposalDate > 0D then
            if (EndingDate = 0D) or (DisposalDate <= EndingDate) then
                exit(true);
        exit(false);
    end;

    local procedure GetStartingDate(StartingDatePar: Date): Date
    begin
        if StartingDatePar <= 00000101D then
            exit(0D);
        exit(StartingDatePar - 1);
    end;

    local procedure MakeDateText()
    begin
        StartText := StrSubstNo('%1', StartingDate - 1);
        EndText := StrSubstNo('%1', EndingDate);
        StartTextYear := StrSubstNo('%1', StartingDate);
    end;

    local procedure MakeGroupHeadLine()
    begin
        for j := 1 to NumberOfTypes do begin
            GroupStartAmounts[j] := 0;
            GroupNetChangeAmounts[j] := 0;
            GroupDisposalAmounts[j] := 0;
        end;
        GroupReclassAmount := 0;
        case GroupTotals of
            GroupTotals::"FA Class":
                // Start gl02.sk
                // Start gl02.sk

                if FAClass.Get(FixedAssetDI."FA Class Code") then
                    GroupHeadLine := Format(FAClass.Name)
                else
                    // Stop gl02.sk
                    GroupHeadLine := Format(FixedAssetDI."FA Class Code");
            GroupTotals::"FA Subclass":
                // Start gl02.sk
                // Start gl02.sk

                if FASubclass.Get(FixedAssetDI."FA Subclass Code") then
                    GroupHeadLine := Format(FASubclass.Name)
                else
                    // Stop gl02.sk
                    GroupHeadLine := Format(FixedAssetDI."FA Subclass Code");
            GroupTotals::"FA Location":
                // Start gl02.sk
                // Start gl02.sk

                if FALocation.Get(FixedAssetDI."FA Location Code") then
                    GroupHeadLine := Format(FALocation.Name)
                else
                    // Stop gl02.sk
                    GroupHeadLine := Format(FixedAssetDI."FA Location Code");
            GroupTotals::"Main Asset":
                begin
                    FA."Main Asset/Component" := FA."Main Asset/Component"::"Main Asset";
                    GroupHeadLine :=
                      Format(StrSubstNo('%1 %2', Format(FA."Main Asset/Component"), FixedAssetDI."Component of Main Asset"));
                    if FixedAssetDI."Component of Main Asset" = '' then
                        GroupHeadLine := Format(StrSubstNo('%1 %2', GroupHeadLine, '*****'));
                end;
            GroupTotals::"Global Dimension 1":

                if DimValue.Get(GLSetup."Global Dimension 1 Code", FixedAssetDI."Global Dimension 1 Code") then
                    GroupHeadLine := Format(DimValue.Name)
                else
                    GroupHeadLine := Format(FixedAssetDI."Global Dimension 1 Code");
            GroupTotals::"Global Dimension 2":

                if DimValue.Get(GLSetup."Global Dimension 2 Code", FixedAssetDI."Global Dimension 2 Code") then
                    GroupHeadLine := Format(DimValue.Name)
                else
                    GroupHeadLine := Format(FixedAssetDI."Global Dimension 2 Code");
            GroupTotals::"FA Posting Group":
                GroupHeadLine := Format(FixedAssetDI."FA Posting Group");
            GroupTotals::"FA Class/Subclass":
                if FASubclass.Get(FixedAssetDI."FA Subclass Code") then
                    GroupHeadLine := Format(FASubclass.Name);
        end;
        if GroupHeadLine = '' then
            GroupHeadLine := Format('*****');
    end;

    local procedure MakeGroupTotalText()
    var
        GroupTotalTxt: Label 'Group Totals: %1';
    begin
        case GroupTotals of
            GroupTotals::"FA Class":
                GroupCodeName := CopyStr(FixedAssetDI.FieldCaption("FA Class Code"), 1, MaxStrLen(GroupCodeName));
            GroupTotals::"FA Subclass":
                GroupCodeName := CopyStr(FixedAssetDI.FieldCaption("FA Subclass Code"), 1, MaxStrLen(GroupCodeName));
            GroupTotals::"FA Location":
                GroupCodeName := CopyStr(FixedAssetDI.FieldCaption("FA Location Code"), 1, MaxStrLen(GroupCodeName));
            GroupTotals::"Main Asset":
                GroupCodeName := CopyStr(FixedAssetDI.FieldCaption("Main Asset/Component"), 1, MaxStrLen(GroupCodeName));
            GroupTotals::"Global Dimension 1":
                GroupCodeName := CopyStr(FixedAssetDI.FieldCaption("Global Dimension 1 Code"), 1, MaxStrLen(GroupCodeName));
            GroupTotals::"Global Dimension 2":
                GroupCodeName := CopyStr(FixedAssetDI.FieldCaption("Global Dimension 2 Code"), 1, MaxStrLen(GroupCodeName));
            GroupTotals::"FA Posting Group":
                GroupCodeName := CopyStr(FixedAssetDI.FieldCaption("FA Posting Group"), 1, MaxStrLen(GroupCodeName));
            GroupTotals::"FA Class/Subclass":
                GroupCodeName := CopyStr(FixedAssetDI.FieldCaption("FA Class Code") + '/' + FixedAssetDI.FieldCaption("FA Subclass Code"), 1, MaxStrLen(GroupCodeName));
        end;
        if GroupCodeName <> '' then
            GroupCodeName := CopyStr(StrSubstNo(GroupTotalTxt, GroupCodeName), 1, MaxStrLen(GroupCodeName));
    end;

    local procedure MakeHeadLine()
    var
        HeadLineTok: Label 'Status     %1', Locked = true;
    begin
        HeadLineText[1] := StrSubstNo(HeadLineTok, StartTextYear);
        HeadLineText[2] := StrSubstNo(HeadLineTok, EndText);
        HeadLineText[3] := StrSubstNo(HeadLineTok, StartText);
    end;

    local procedure MakeMainGroupHeadLine()
    begin
        for j := 1 to NumberOfTypes do begin
            MainGroupNetChangeAmounts[j] := 0;
            MainGroupDisposalAmounts[j] := 0;
        end;
        MainGroupReclassAmount := 0;
        case GroupTotals of
            GroupTotals::"FA Class/Subclass":

                if FAClass.Get(FixedAssetDI."FA Class Code") then
                    MainGroupHeadLine := Format(FAClass.Name);
        end;
        if MainGroupHeadLine = '' then
            MainGroupHeadLine := Format('*****');
    end;

    local procedure SkipRecord(): Boolean
    begin
        AcquisitionDate := FADeprBook."Acquisition Date";
        DisposalDate := FADeprBook."Disposal Date";
        exit(
          FixedAssetDI.Inactive or
          (AcquisitionDate = 0D) or
          (AcquisitionDate > EndingDate) and (EndingDate > 0D) or
          (DisposalDate > 0D) and (DisposalDate < StartingDate))
    end;

    // Start HIS Ticket#200177249
    local procedure CalcFAPostedReclassAmount(FANo_l: Code[20]; PostingType_l: Integer; StartingDate_l: Date; EndingDate_l: Date; DeprBookCode_l: Code[10]) Result: Decimal
    var
        FALedgEntry: Record "FA Ledger Entry";
    begin
        if PostingType_l = 0 then
            exit(0);
        if EndingDate_l = 0D then
            EndingDate_l := DMY2Date(31, 12, 9999);
        FALedgEntry.Reset();
        case PostingType_l of
            FADeprBook.FieldNo("Book Value"):
                FALedgEntry.SetCurrentKey("FA No.", "Depreciation Book Code", "Part of Book Value");
            FADeprBook.FieldNo("Depreciable Basis"):
                FALedgEntry.SetCurrentKey("FA No.", "Depreciation Book Code", "Part of Depreciable Basis");
            else begin
                FALedgEntry.SetCurrentKey(
                  "FA No.", "Depreciation Book Code",
                  "FA Posting Category", "FA Posting Type", "FA Posting Date");
                FALedgEntry.SetRange("FA Posting Category", FALedgEntry."FA Posting Category"::" ");
            end;
        end;
        case PostingType_l of
            FADeprBook.FieldNo("Acquisition Cost"):
                FALedgEntry.SetRange("FA Posting Type", FALedgEntry."FA Posting Type"::"Acquisition Cost");
            FADeprBook.FieldNo(Depreciation):
                FALedgEntry.SetRange("FA Posting Type", FALedgEntry."FA Posting Type"::Depreciation);
            FADeprBook.FieldNo("Write-Down"):
                FALedgEntry.SetRange("FA Posting Type", FALedgEntry."FA Posting Type"::"Write-Down");
            FADeprBook.FieldNo(Appreciation):
                FALedgEntry.SetRange("FA Posting Type", FALedgEntry."FA Posting Type"::Appreciation);
            FADeprBook.FieldNo("Custom 1"):
                FALedgEntry.SetRange("FA Posting Type", FALedgEntry."FA Posting Type"::"Custom 1");
            FADeprBook.FieldNo("Custom 2"):
                FALedgEntry.SetRange("FA Posting Type", FALedgEntry."FA Posting Type"::"Custom 2");
            FADeprBook.FieldNo("Proceeds on Disposal"):
                FALedgEntry.SetRange("FA Posting Type", FALedgEntry."FA Posting Type"::"Proceeds on Disposal");
            FADeprBook.FieldNo("Gain/Loss"):
                FALedgEntry.SetRange("FA Posting Type", FALedgEntry."FA Posting Type"::"Gain/Loss");
            FADeprBook.FieldNo("Book Value on Disposal"):
                FALedgEntry.SetRange("FA Posting Type", FALedgEntry."FA Posting Type"::"Book Value on Disposal");
        end;
        FALedgEntry.SetRange("FA No.", FANo_l);
        FALedgEntry.SetRange("Depreciation Book Code", DeprBookCode_l);
        FALedgEntry.SetRange("Reclassification Entry", true);
        FALedgEntry.SetRange("Part of Book Value", true);
        case PostingType of
            FADeprBook.FieldNo("Acquisition Cost"):
                FALedgEntry.SetRange("FA Posting Type", FALedgEntry."FA Posting Type"::"Acquisition Cost");
            FADeprBook.FieldNo(Depreciation):
                FALedgEntry.SetRange("FA Posting Type", FALedgEntry."FA Posting Type"::Depreciation);
        end;
        FALedgEntry.SetRange("FA Posting Date", StartingDate_l, EndingDate_l);
        FALedgEntry.SetRange("Reclassification Entry", true);
        FALedgEntry.CalcSums(Amount);

        if (PostingType_l = FADeprBook.FieldNo("Book Value")) or
           (PostingType_l = FADeprBook.FieldNo(Depreciation))
        then
            FALedgEntry.Amount := FALedgEntry.Amount - BeforeAmount;

        Result := FALedgEntry.Amount;
    end;
    // Stop HIS Ticket#200177249
}
