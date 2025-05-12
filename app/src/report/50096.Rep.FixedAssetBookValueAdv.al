report 50096 "Fixed Asset - Book Value Adv."
{
    ApplicationArea = All;
    Caption = 'Fixed Asset - Book Value Adv.';
    DefaultLayout = RDLC;
    Permissions = tabledata "Fixed Asset" = rimd;
    RDLCLayout = './src/layout/FixedAssetBookValueAdv.rdlc';
    UsageCategory = ReportsAndAnalysis;

    dataset
    {
        dataitem("Fixed Asset"; "Fixed Asset")
        {
            RequestFilterFields = "No.", "FA Class Code", "FA Subclass Code", "Budgeted Asset";
            column("AbgängeCaption_Control1000000011"; AbgängeCaption_Control1000000011Lbl) { }
            column("AbgängeCaption"; AbgängeCaptionLbl) { }
            column("ZugängeCaption_Control1000000010"; ZugängeCaption_Control1000000010Lbl) { }
            column("ZugängeCaption"; ZugängeCaptionLbl) { }
            column(AbschreibungenCaption; AbschreibungenCaptionLbl) { }
            column(AnschaffungskostenCaption; AnschaffungskostenCaptionLbl) { }
            column(BookValueAtEndingDate; BookValueAtEndingDate)
            {
                AutoFormatType = 1;
            }
            column(BookValueAtEndingDate_Control66; BookValueAtEndingDate)
            {
                AutoFormatType = 1;
            }
            column(BookValueAtEndingDate_Control67; BookValueAtEndingDate)
            {
                AutoFormatType = 1;
            }
            column(BookValueAtEndingDate_Control1000000020; BookValueAtEndingDate)
            {
                AutoFormatType = 1;
            }
            column(BookValueAtStartingDate; BookValueAtStartingDate)
            {
                AutoFormatType = 1;
            }
            column(BookValueAtStartingDate_Control63; BookValueAtStartingDate)
            {
                AutoFormatType = 1;
            }
            column(BookValueAtStartingDate_Control64; BookValueAtStartingDate)
            {
                AutoFormatType = 1;
            }
            column(BookValueAtStartingDate_Control1000000021; BookValueAtStartingDate)
            {
                AutoFormatType = 1;
            }
            column(BuchwerteCaption; BuchwerteCaptionLbl) { }
            column(BudgetReport; BudgetReport) { }
            column(COMPANYNAME; CompanyName) { }
            column(CurrReport_PAGENO; CurrReport.PageNo()) { }
            column(CurrReport_PAGENOCaption; CurrReport_PAGENOCaptionLbl) { }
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
            column(EmptyString_Control1000000017; '') { }
            column(EmptyString_Control1000000018; '') { }
            column(EndGroup; "HISEnd Group") { }
            column(FADescription; FADescription) { }
            column(FANo; FANo) { }
            column(Fixed_Asset__No__; "No.") { }
            column(Fixed_Asset__TABLECAPTION__________FAFilter; "Fixed Asset".TableCaption + ': ' + FAFilter) { }
            column(Fixed_Asset_Component_of_Main_Asset; "Component of Main Asset") { }
            column(Fixed_Asset_Description; Description) { }
            column(Fixed_Asset_FA_Class_Code; "FA Class Code") { }
            column(Fixed_Asset_FA_Location_Code; "FA Location Code") { }
            column(Fixed_Asset_FA_Posting_Group; "FA Posting Group") { }
            column(Fixed_Asset_FA_Subclass_Code; "FA Subclass Code") { }
            column(Fixed_Asset_Global_Dimension_1_Code; "Global Dimension 1 Code") { }
            column(Fixed_Asset_Global_Dimension_2_Code; "Global Dimension 2 Code") { }
            column(FORMAT_Text002__________GroupHeadLine_; Format(Text002 + ': ' + GroupHeadLine)) { }
            column(FORMAT_TODAY_0_4_; Format(Today, 0, 4)) { }
            column(GesamtCaption; GesamtCaptionLbl) { }
            column(GroupCodeName; GroupCodeName) { }
            column(GroupDisposalAmounts_1_; GroupDisposalAmounts[1])
            {
                AutoFormatType = 1;
            }
            column(GroupDisposalAmounts_2_; GroupDisposalAmounts[2])
            {
                AutoFormatType = 1;
            }
            column(GroupFieldIndex; GroupFieldIndex) { }
            column(GroupHeadLine; GroupHeadLine) { }
            column(GroupNetChangeAmounts_1____GroupReclassAmount; GroupNetChangeAmounts[1] - GroupReclassAmount)
            {
                AutoFormatType = 1;
            }
            column(GroupNetChangeAmounts_2_; GroupNetChangeAmounts[2])
            {
                AutoFormatType = 1;
            }
            column(GroupReclassAmount_GroupNetChangeAmounts_4_; GroupReclassAmount + GroupNetChangeAmounts[4])
            {
                AutoFormatType = 1;
            }
            column(GroupStartAmounts_1_; GroupStartAmounts[1])
            {
                AutoFormatType = 1;
            }
            column(GroupStartAmounts_2_; GroupStartAmounts[2])
            {
                AutoFormatType = 1;
            }
            column(GroupTotals; Format(GroupTotals)) { }
            column(HeadLineText_1_; HeadLineText[1]) { }
            column(HeadLineText_1__Control1000000001; HeadLineText[1]) { }
            column(HeadLineText_2_; HeadLineText[2]) { }
            column(HeadLineText_2__Control1000000003; HeadLineText[2]) { }
            column(HeadLineText_2__Control1000000005; HeadLineText[2]) { }
            column(HeadLineText_3_; HeadLineText[3]) { }
            column(MainGroupDisposalAmounts_1_; MainGroupDisposalAmounts[1])
            {
                AutoFormatType = 1;
            }
            column(MainGroupDisposalAmounts_2_; MainGroupDisposalAmounts[2])
            {
                AutoFormatType = 1;
            }
            column(MainGroupHeadLine; MainGroupHeadLine) { }
            column(MainGroupNetChangeAmounts_1____MainGroupReclassAmount; MainGroupNetChangeAmounts[1] - MainGroupReclassAmount)
            {
                AutoFormatType = 1;
            }
            column(MainGroupNetChangeAmounts_2_; MainGroupNetChangeAmounts[2])
            {
                AutoFormatType = 1;
            }
            column(MainGroupReclassAmount_MainGroupNetChangeAmounts_4_; MainGroupReclassAmount + MainGroupNetChangeAmounts[4])
            {
                AutoFormatType = 1;
            }
            column(MainGroupStartAmounts_1_; MainGroupStartAmounts[1])
            {
                AutoFormatType = 1;
            }
            column(MainGroupStartAmounts_2_; MainGroupStartAmounts[2])
            {
                AutoFormatType = 1;
            }
            column(MainHeadLineText; MainHeadLineText) { }
            column(NetChangeAmounts_1____ReclassAmount; NetChangeAmounts[1] - ReclassAmount)
            {
                AutoFormatType = 1;
            }
            column(NetChangeAmounts_2_; NetChangeAmounts[2])
            {
                AutoFormatType = 1;
            }
            column(PrintDetails; PrintDetails) { }
            column(ReclassAmount_NetChangeAmounts_4_; ReclassAmount + NetChangeAmounts[4])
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
            column(Text002__________MainGroupHeadLine; Text002 + ': ' + MainGroupHeadLine) { }
            column(TotalDisposalAmounts_1_; TotalDisposalAmounts[1])
            {
                AutoFormatType = 1;
            }
            column(TotalDisposalAmounts_2_; TotalDisposalAmounts[2])
            {
                AutoFormatType = 1;
            }
            column(TotalEndingAmounts_1__GroupNetChangeAmounts_4_; TotalEndingAmounts[1] + GroupNetChangeAmounts[4])
            {
                AutoFormatType = 1;
            }
            column(TotalEndingAmounts_1__MainGroupNetChangeAmounts_4_; TotalEndingAmounts[1] + MainGroupNetChangeAmounts[4])
            {
                AutoFormatType = 1;
            }
            column(TotalEndingAmounts_1__NetChangeAmounts_4_; TotalEndingAmounts[1] + NetChangeAmounts[4])
            {
                AutoFormatType = 1;
            }
            column(TotalEndingAmounts_1__TotalNetChangeAmounts_4_; TotalEndingAmounts[1] + TotalNetChangeAmounts[4])
            {
                AutoFormatType = 1;
            }
            column(TotalEndingAmounts_2_; TotalEndingAmounts[2])
            {
                AutoFormatType = 1;
            }
            column(TotalEndingAmounts_2__Control60; TotalEndingAmounts[2])
            {
                AutoFormatType = 1;
            }
            column(TotalEndingAmounts_2__Control61; TotalEndingAmounts[2])
            {
                AutoFormatType = 1;
            }
            column(TotalEndingAmounts_2__Control1000000022; TotalEndingAmounts[2])
            {
                AutoFormatType = 1;
            }
            column(TotalNetChangeAmounts_1____TotalReclassAmount; TotalNetChangeAmounts[1] - TotalReclassAmount)
            {
                AutoFormatType = 1;
            }
            column(TotalNetChangeAmounts_2_; TotalNetChangeAmounts[2])
            {
                AutoFormatType = 1;
            }
            column(TotalReclassAmount_TotalNetChangeAmounts_4_; TotalReclassAmount + TotalNetChangeAmounts[4])
            {
                AutoFormatType = 1;
            }
            column(TotalStartAmounts_1_; TotalStartAmounts[1])
            {
                AutoFormatType = 1;
            }
            column(TotalStartAmounts_2_; TotalStartAmounts[2])
            {
                AutoFormatType = 1;
            }
            column(Umbuchungen__ZuschreibungenCaption; Umbuchungen__ZuschreibungenCaptionLbl) { }
            column(USERID; UserId) { }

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

                FAClassFilter := COPYSTR(GetFilter("FA Class Code"), 1, MaxStrLen(FAClassFilter));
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
            begin
                if not FADeprBook.Get("No.", DeprBookCode) then
                    CurrReport.Skip();
                if SkipRecord() then
                    CurrReport.Skip();

                if GroupTotals = GroupTotals::"FA Posting Group" then
                    if "FA Posting Group" <> FADeprBook."FA Posting Group" then
                        Error(Text007, FieldCaption("FA Posting Group"), "No.");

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
                        StartAmounts[i] := FAGenReport.CalcFAPostedAmount("No.", PostingType, Period1, StartingDate,
                          EndingDate, DeprBookCode, BeforeAmount, EndingAmount, false, true);
                    NetChangeAmounts[i] :=
                      FAGenReport.CalcFAPostedAmount(
                        "No.", PostingType, Period2, StartingDate, EndingDate,
                        DeprBookCode, BeforeAmount, EndingAmount, false, true);
                    if i = 1 then
                        ReclassAmount := FAGenReport.CalcFAPostedAmount(
                          "No.", PostingType, Period2, StartingDate, EndingDate,
                          DeprBookCode, 0, 0, true, true);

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
                if IsServiceTier then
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
                    }
                    field(EndingDateFld; EndingDate)
                    {
                        ApplicationArea = All;
                        Caption = 'Ending Date';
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

    labels { }

    trigger OnPreReport()
    begin
        NumberOfTypes := 6;
        DeprBook.Get(DeprBookCode);
        if GroupTotals = GroupTotals::"FA Posting Group" then
            FAGenReport.SetFAPostingGroup("Fixed Asset", DeprBook.Code);
        FAGenReport.AppendFAPostingFilter("Fixed Asset", StartingDate, EndingDate);
        FAFilter := CopyStr("Fixed Asset".GetFilters, 1, MaxStrLen(FAFilter));
        MainHeadLineText := Text000;
        if BudgetReport then
            MainHeadLineText := CopyStr(StrSubstNo('%1 %2', MainHeadLineText, Text001), 1, MaxStrLen(MainHeadLineText));
        DeprBookText := CopyStr(StrSubstNo('%1%2 %3', DeprBook.TableCaption, ':', DeprBookCode), 1, MaxStrLen(DeprBookText));
        MakeGroupTotalText();
        FAGenReport.ValidateDates(StartingDate, EndingDate);
        MakeDateText();
        MakeHeadLine();
        if PrintDetails then begin
            FANo := CopyStr("Fixed Asset".FieldCaption("No."), 1, MaxStrLen(FANo));
            FADescription := CopyStr("Fixed Asset".FieldCaption(Description), 1, MaxStrLen(FADescription));
        end;
        Period1 := Period1::"Before Starting Date";
        Period2 := Period2::"Net Change";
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
        GLSetup: Record "General Ledger Setup";
        BudgetDepreciation: Codeunit "Budget Depreciation";
        FAGenReport: Codeunit "FA General Report";
        BudgetReport: Boolean;
        PrintDetails: Boolean;
        DeprBookCode: Code[10];
        AcquisitionDate: Date;
        DisposalDate: Date;
        EndingDate: Date;
        StartingDate: Date;
        BeforeAmount: Decimal;
        BookValueAtEndingDate: Decimal;
        BookValueAtStartingDate: Decimal;
        DisposalAmounts: array[6] of Decimal;
        EndingAmount: Decimal;
        GroupDisposalAmounts: array[6] of Decimal;
        GroupNetChangeAmounts: array[6] of Decimal;
        GroupReclassAmount: Decimal;
        GroupStartAmounts: array[6] of Decimal;
        MainGroupDisposalAmounts: array[6] of Decimal;
        MainGroupNetChangeAmounts: array[6] of Decimal;
        MainGroupReclassAmount: Decimal;
        MainGroupStartAmounts: array[6] of Decimal;
        NetChangeAmounts: array[6] of Decimal;
        ReclassAmount: Decimal;
        StartAmounts: array[6] of Decimal;
        TotalDisposalAmounts: array[6] of Decimal;
        TotalEndingAmounts: array[6] of Decimal;
        TotalNetChangeAmounts: array[6] of Decimal;
        TotalReclassAmount: Decimal;
        TotalStartAmounts: array[6] of Decimal;
        GroupFieldIndex: Integer;
        i: Integer;
        j: Integer;
        NumberOfTypes: Integer;
        PostingType: Integer;
        "AbgängeCaption_Control1000000011Lbl": Label 'Dispatchs';
        "AbgängeCaptionLbl": Label 'Dispatchs';
        AbschreibungenCaptionLbl: Label 'Depreciations';
        AnschaffungskostenCaptionLbl: Label 'Acquisition Costs';
        BuchwerteCaptionLbl: Label 'Book Values';
        CurrReport_PAGENOCaptionLbl: Label 'Page';
        GesamtCaptionLbl: Label 'Total';
        Text000: Label 'Fixed Asset - Book Value Advanced';
        Text001: Label '(Budget Report)';
        Text002: Label 'Total';
        Text003: Label 'Group Totals';
        Text004: Label 'Status';
        Text007: Label '%1 has been modified in fixed asset %2';
        Umbuchungen__ZuschreibungenCaptionLbl: Label 'Reclassifications/ Appreciations';
        "ZugängeCaption_Control1000000010Lbl": Label 'Additions';
        "ZugängeCaptionLbl": Label 'Additions';
        GroupTotals: Option " ","FA Class","FA Subclass","FA Location","Main Asset","Global Dimension 1","Global Dimension 2","FA Posting Group","FA Class/Subclass";
        Period1: Option "Before Starting Date","Net Change","at Ending Date";
        Period2: Option "Before Starting Date","Net Change","at Ending Date";
        EndText: Text[30];
        StartText: Text[30];
        StartTextYear: Text[30];
        DeprBookText: Text[50];
        FADescription: Text[50];
        FANo: Text[50];
        GroupHeadLine: Text[50];
        HeadLineText: array[10] of Text[50];
        MainGroupHeadLine: Text[50];
        FAClassFilter: Text[80];
        GroupCodeName: Text[80];
        MainHeadLineText: Text[100];
        FAFilter: Text[250];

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

    local procedure SkipRecord(): Boolean
    begin
        AcquisitionDate := FADeprBook."Acquisition Date";
        DisposalDate := FADeprBook."Disposal Date";
        exit(
          "Fixed Asset".Inactive or
          (AcquisitionDate = 0D) or
          (AcquisitionDate > EndingDate) and (EndingDate > 0D) or
          (DisposalDate > 0D) and (DisposalDate < StartingDate))
    end;

    local procedure GetPeriodDisposal(): Boolean
    begin
        if DisposalDate > 0D then
            if (EndingDate = 0D) or (DisposalDate <= EndingDate) then
                exit(true);
        exit(false);
    end;

    local procedure MakeGroupTotalText()
    begin
        case GroupTotals of
            GroupTotals::"FA Class":
                GroupCodeName := CopyStr("Fixed Asset".FieldCaption("FA Class Code"), 1, MaxStrLen(GroupCodeName));
            GroupTotals::"FA Subclass":
                GroupCodeName := CopyStr("Fixed Asset".FieldCaption("FA Subclass Code"), 1, MaxStrLen(GroupCodeName));
            GroupTotals::"FA Location":
                GroupCodeName := CopyStr("Fixed Asset".FieldCaption("FA Location Code"), 1, MaxStrLen(GroupCodeName));
            GroupTotals::"Main Asset":
                GroupCodeName := CopyStr("Fixed Asset".FieldCaption("Main Asset/Component"), 1, MaxStrLen(GroupCodeName));
            GroupTotals::"Global Dimension 1":
                GroupCodeName := CopyStr("Fixed Asset".FieldCaption("Global Dimension 1 Code"), 1, MaxStrLen(GroupCodeName));
            GroupTotals::"Global Dimension 2":
                GroupCodeName := CopyStr("Fixed Asset".FieldCaption("Global Dimension 2 Code"), 1, MaxStrLen(GroupCodeName));
            GroupTotals::"FA Posting Group":
                GroupCodeName := CopyStr("Fixed Asset".FieldCaption("FA Posting Group"), 1, MaxStrLen(GroupCodeName));
            GroupTotals::"FA Class/Subclass":
                GroupCodeName := CopyStr("Fixed Asset".FieldCaption("FA Class Code") + '/' + "Fixed Asset".FieldCaption("FA Subclass Code"), 1, MaxStrLen(GroupCodeName));
        end;
        if GroupCodeName <> '' then
            GroupCodeName := CopyStr(StrSubstNo('%1%2 %3', Text003, ':', GroupCodeName), 1, MaxStrLen(GroupCodeName));
    end;

    local procedure MakeDateText()
    begin
        StartText := StrSubstNo('%1', StartingDate - 1);
        EndText := StrSubstNo('%1', EndingDate);
        StartTextYear := StrSubstNo('%1', StartingDate);
    end;

    local procedure MakeHeadLine()
    begin
        HeadLineText[1] := StrSubstNo('%1     %2', Text004, StartTextYear);
        HeadLineText[2] := StrSubstNo('%1     %2', Text004, EndText);
        HeadLineText[3] := StrSubstNo('%1     %2', Text004, StartText);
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

                if FAClass.Get("Fixed Asset"."FA Class Code") then
                    GroupHeadLine := Format(FAClass.Name)
                else
                    // Stop gl02.sk
                    GroupHeadLine := Format("Fixed Asset"."FA Class Code");
            GroupTotals::"FA Subclass":
                // Start gl02.sk
                // Start gl02.sk

                if FASubclass.Get("Fixed Asset"."FA Subclass Code") then
                    GroupHeadLine := Format(FASubclass.Name)
                else
                    // Stop gl02.sk
                    GroupHeadLine := Format("Fixed Asset"."FA Subclass Code");
            GroupTotals::"FA Location":
                // Start gl02.sk
                // Start gl02.sk

                if FALocation.Get("Fixed Asset"."FA Location Code") then
                    GroupHeadLine := Format(FALocation.Name)
                else
                    // Stop gl02.sk
                    GroupHeadLine := Format("Fixed Asset"."FA Location Code");
            GroupTotals::"Main Asset":
                begin
                    FA."Main Asset/Component" := FA."Main Asset/Component"::"Main Asset";
                    GroupHeadLine :=
                      Format(StrSubstNo('%1 %2', Format(FA."Main Asset/Component"), "Fixed Asset"."Component of Main Asset"));
                    if "Fixed Asset"."Component of Main Asset" = '' then
                        GroupHeadLine := Format(StrSubstNo('%1 %2', GroupHeadLine, '*****'));
                end;
            GroupTotals::"Global Dimension 1":
                // Start gl02.sk
                begin
                    GLSetup.Get();
                    if DimValue.Get(GLSetup."Global Dimension 1 Code", "Fixed Asset"."Global Dimension 1 Code") then
                        GroupHeadLine := Format(DimValue.Name)
                    else
                        // Stop gl02.sk
                        GroupHeadLine := Format("Fixed Asset"."Global Dimension 1 Code");
                end;
            GroupTotals::"Global Dimension 2":
                // Start gl02.sk
                begin
                    GLSetup.Get();
                    if DimValue.Get(GLSetup."Global Dimension 2 Code", "Fixed Asset"."Global Dimension 2 Code") then
                        GroupHeadLine := Format(DimValue.Name)
                    else
                        // Stop gl02.sk
                        GroupHeadLine := Format("Fixed Asset"."Global Dimension 2 Code");
                end;
            GroupTotals::"FA Posting Group":
                GroupHeadLine := Format("Fixed Asset"."FA Posting Group");
            GroupTotals::"FA Class/Subclass":

                //start gl01.sst
                if FASubclass.Get("Fixed Asset"."FA Subclass Code") then
                    //FASubclass.GET("Fixed Asset"."FA Subclass Code");
                    //stop gl01.sst
                    GroupHeadLine := Format(FASubclass.Name);
        end;
        if GroupHeadLine = '' then
            GroupHeadLine := Format('*****');
    end;

    local procedure UpdateTotals()
    begin
        for j := 1 to NumberOfTypes do begin
            GroupStartAmounts[j] := GroupStartAmounts[j] + StartAmounts[j];
            GroupNetChangeAmounts[j] := GroupNetChangeAmounts[j] + NetChangeAmounts[j];
            GroupDisposalAmounts[j] := GroupDisposalAmounts[j] + DisposalAmounts[j];
            MainGroupStartAmounts[j] := MainGroupStartAmounts[j] + StartAmounts[j];
            MainGroupNetChangeAmounts[j] := MainGroupNetChangeAmounts[j] + NetChangeAmounts[j];
            MainGroupDisposalAmounts[j] := MainGroupDisposalAmounts[j] + DisposalAmounts[j];
            TotalStartAmounts[j] := TotalStartAmounts[j] + StartAmounts[j];
            TotalNetChangeAmounts[j] := TotalNetChangeAmounts[j] + NetChangeAmounts[j];
            TotalDisposalAmounts[j] := TotalDisposalAmounts[j] + DisposalAmounts[j];
        end;
        GroupReclassAmount := GroupReclassAmount + ReclassAmount;
        MainGroupReclassAmount := MainGroupReclassAmount + ReclassAmount;
        TotalReclassAmount := TotalReclassAmount + ReclassAmount;
    end;

    local procedure CreateGroupTotals()
    begin
        for j := 1 to NumberOfTypes do
            TotalEndingAmounts[j] :=
              GroupStartAmounts[j] + GroupNetChangeAmounts[j] + GroupDisposalAmounts[j];
        BookValueAtEndingDate := 0;
        BookValueAtStartingDate := 0;
        for j := 1 to NumberOfTypes do begin
            BookValueAtEndingDate := BookValueAtEndingDate + TotalEndingAmounts[j];
            BookValueAtStartingDate := BookValueAtStartingDate + GroupStartAmounts[j];
        end;
    end;

    local procedure CreateTotals()
    begin
        for j := 1 to NumberOfTypes do
            TotalEndingAmounts[j] :=
              TotalStartAmounts[j] + TotalNetChangeAmounts[j] + TotalDisposalAmounts[j];
        BookValueAtEndingDate := 0;
        BookValueAtStartingDate := 0;
        for j := 1 to NumberOfTypes do begin
            BookValueAtEndingDate := BookValueAtEndingDate + TotalEndingAmounts[j];
            BookValueAtStartingDate := BookValueAtStartingDate + TotalStartAmounts[j];
        end;
    end;

    local procedure GetStartingDate(StartingDatePar: Date): Date
    begin
        if StartingDatePar <= 00000101D then
            exit(0D)
        else
            exit(StartingDatePar - 1);
    end;

    local procedure MakeMainGroupHeadLine()
    begin
        for j := 1 to NumberOfTypes do begin
            MainGroupStartAmounts[j] := 0;
            MainGroupNetChangeAmounts[j] := 0;
            MainGroupDisposalAmounts[j] := 0;
        end;
        MainGroupReclassAmount := 0;
        case GroupTotals of
            GroupTotals::"FA Class/Subclass":

                //start gl01.sst
                if FAClass.Get("Fixed Asset"."FA Class Code") then
                    //FAClass.GET("FA Class Code");
                    //stop gl01.sst
                    MainGroupHeadLine := Format(FAClass.Name);
        end;
        if MainGroupHeadLine = '' then
            MainGroupHeadLine := Format('*****');
    end;
}
