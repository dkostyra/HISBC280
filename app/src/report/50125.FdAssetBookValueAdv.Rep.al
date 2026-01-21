// ---------------------------------------------------------------
// HÖRMANN INFORMATIONSSYSTEME GmbH
// ---------------------------------------------------------------
// Date        Dev     Ticket      Description
// ---------------------------------------------------------------
// 2026-01-15  AnMa    200177249   Correction calculation ReclassAmounts

report 50125 "HISFd Asset - Book Value Adv."
{
    ApplicationArea = All;
    Caption = 'Fd Asset - Book Value Adv.';
    DefaultLayout = RDLC;
    Permissions = tabledata "Fixed Asset" = rim;
    RDLCLayout = './src/layout/HISFdAssetBookValueAdv.rdlc';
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
            column(BudgetReport_Ctrl; BudgetReport) { }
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
            column(EndGroup; "Fixed Asset"."HISEnd Group") { }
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
            column(NetChangeAmounts_2____ReclassAmount; NetChangeAmounts[2] - ReclassAmount2)
            {
                AutoFormatType = 1;
            }

            column(NetChangeAmounts_2_; NetChangeAmounts[2])
            {
                AutoFormatType = 1;
            }
            column(PrintDetails; PrintDetails) { }
            // Start HIS Ticket#200177249
            //column(ReclassAmount_NetChangeAmounts_4_; ReclassAmount + NetChangeAmounts[4])
            column(ReclassAmount_NetChangeAmounts_4_; ReclassAmount)
            // Stop HIS Ticket#200177249
            {
                AutoFormatType = 1;
            }
            // Start HIS Ticket#200177249
            //column(ReclassAmount_NetChangeAmounts_2_; ReclassAmount2 + NetChangeAmounts[2])
            column(ReclassAmount_NetChangeAmounts_2_; ReclassAmount2)
            // Stop HIS Ticket#200177249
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
            column(StartGroup; "Fixed Asset"."HISStart Group") { }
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
            // Start HIS Ticket#200177249
            //column(TotalReclassAmount_TotalNetChangeAmounts_4_; TotalReclassAmount + TotalNetChangeAmounts[4])
            column(TotalReclassAmount_TotalNetChangeAmounts_4_; TotalReclassAmount)
            // Stop HIS Ticket#200177249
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
            column(Umbuchungen_Caption; Umbuchungen_CaptionLbl) { }
            column("USERID"; UserId) { }

            trigger OnPreDataItem()
            begin
                case GroupTotals of
                    GroupTotals::"FA Class":
                        begin
                            SetCurrentKey("FA Class Code");
                            if IsServiceTier then
                                GroupFieldIndex := 1;
                        end;
                    GroupTotals::"FA Subclass":
                        begin
                            SetCurrentKey("FA Subclass Code");
                            if IsServiceTier then
                                GroupFieldIndex := 2;
                        end;
                    GroupTotals::"FA Location":
                        begin
                            SetCurrentKey("FA Location Code");
                            if IsServiceTier then
                                GroupFieldIndex := 3;
                        end;
                    GroupTotals::"Main Asset":
                        begin
                            SetCurrentKey("Component of Main Asset");
                            if IsServiceTier then
                                GroupFieldIndex := 4;
                        end;
                    GroupTotals::"Global Dimension 1":
                        begin
                            SetCurrentKey("Global Dimension 1 Code");
                            if IsServiceTier then
                                GroupFieldIndex := 5;
                        end;
                    GroupTotals::"Global Dimension 2":
                        begin
                            SetCurrentKey("Global Dimension 2 Code");
                            if IsServiceTier then
                                GroupFieldIndex := 6;
                        end;
                    GroupTotals::"FA Posting Group":
                        begin
                            SetCurrentKey("FA Posting Group");
                            if IsServiceTier then
                                GroupFieldIndex := 7;
                        end;
                    GroupTotals::"FA Class/Subclass":
                        begin
                            SetCurrentKey("FA Class Code", "FA Subclass Code");
                            if IsServiceTier() then
                                GroupFieldIndex := 8;
                        end;
                end;

                if Find('-') then
                    repeat
                        "Fixed Asset"."HISStart Group" := false;
                        "Fixed Asset"."HISEnd Group" := false;
                        "Fixed Asset".Modify();
                    until Next() = 0;

                FAClassFilter := CopyStr(GetFilter("FA Class Code"), 1, 80);
                if GroupTotals = GroupTotals::"FA Class/Subclass" then
                    if FAClass.Find('-') then
                        repeat
                            SetRange("FA Class Code", FAClass.Code);
                            if Find('-') then begin
                                "Fixed Asset"."HISStart Group" := true;
                                Modify();
                            end;
                            if Find('+') then begin
                                "Fixed Asset"."HISEnd Group" := true;
                                Modify();
                            end;
                            SetFilter("FA Class Code", FAClassFilter);
                        until FAClass.Next() = 0;
                //start GL01.sst
                if IsServiceTier then
                    if "Fixed Asset"."HISStart Group" then
                        MakeMainGroupHeadLine();
                //stop  GL01.sst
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

                    // Start HIS Ticket#200177249
                    // Eigene Routine zur Ermittelung Umbuchungen
                    // if i = 1 then
                    // ReclassAmount := FAGenReport.CalcFAPostedAmount(
                    // "No.", PostingType, Period2, StartingDate, EndingDate,
                    // DeprBookCode, 0, 0, true, true);
                    // if i = 2 then
                    //   ReclassAmount2 := FAGenReport.CalcFAPostedAmount(
                    //     "No.", PostingType, Period2, StartingDate, EndingDate,
                    //      DeprBookCode, 0, 0, true, true);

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
                //start GL01.sst
                if IsServiceTier then begin
                    MakeGroupHeadLine();
                    MakeMainGroupHeadLine();
                end;
                //start GL01.sst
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
                    field(DeprBookCodeReq; DeprBookCode)
                    {
                        ApplicationArea = All;
                        Caption = 'Depreciation Book';
                        TableRelation = "Depreciation Book";
                    }
                    field(StartingDateReq; StartingDate)
                    {
                        ApplicationArea = All;
                        Caption = 'Starting Date';
                    }
                    field(EndingDateReq; EndingDate)
                    {
                        ApplicationArea = All;
                        Caption = 'Ending Date';
                    }
                    field(GroupTotalsReq; GroupTotals)
                    {
                        ApplicationArea = All;
                        Caption = 'Group Totals';
                        OptionCaption = ' ,FA Class,FA Subclass,FA Location,Main Asset,Global Dimension 1,Global Dimension 2,FA Posting Group,FA Class/Subclass';
                    }
                    field(PrintDetails_Ctr; PrintDetails)
                    {
                        ApplicationArea = All;
                        Caption = 'Print per Fixed Asset';
                    }
                    field(BudgetReport_Ctr; BudgetReport)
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
        FAFilter := Copystr("Fixed Asset".GetFilters(), 1, 20);
        MainHeadLineText := Text000;
        if BudgetReport then
            MainHeadLineText := Copystr(StrSubstNo('%1 %2', MainHeadLineText, Text001), 1, 100);
        DeprBookText := Copystr(StrSubstNo('%1%2 %3', DeprBook.TableCaption, ':', DeprBookCode), 1, 50);
        MakeGroupTotalText();
        FAGenReport.ValidateDates(StartingDate, EndingDate);
        MakeDateText();
        MakeHeadLine();
        if PrintDetails then begin
            FANo := copystr("Fixed Asset".FieldCaption("No."), 1, 50);
            FADescription := Copystr("Fixed Asset".FieldCaption(Description), 1, 50);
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
        DeprBookCode: Code[10];
        AcquisitionDate: Date;
        DisposalDate: Date;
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
        ReclassAmount, ReclassAmount2 : Decimal;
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
        BudgetReport: Boolean;
        PrintDetails: Boolean;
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
        Umbuchungen_CaptionLbl: Label 'Reclassifications';
        "ZugängeCaption_Control1000000010Lbl": Label 'Additions';
        "ZugängeCaptionLbl": Label 'Additions';
        GroupTotals: Option " ","FA Class","FA Subclass","FA Location","Main Asset","Global Dimension 1","Global Dimension 2","FA Posting Group","FA Class/Subclass";
        EndingDate: Date;
        StartingDate: Date;
        Period1: Option "Before Starting Date","Net Change","at Ending Date";
        Period2: Option "Before Starting Date","Net Change","at Ending Date";
        PostingType: Option "Write-Down",Appreciation,"Custom 1","Custom 2";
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

    local procedure AddPostingType(PostingType_l: Option "Write-Down",Appreciation,"Custom 1","Custom 2")
    var
        k: Integer;
        l: Integer;
    begin
        k := PostingType_l + 3;
        case PostingType_l of
            PostingType_l::"Write-Down":
                FAPostingTypeSetup.Get(DeprBookCode, FAPostingTypeSetup."FA Posting Type"::"Write-Down");
            PostingType_l::Appreciation:
                FAPostingTypeSetup.Get(DeprBookCode, FAPostingTypeSetup."FA Posting Type"::Appreciation);
            PostingType_l::"Custom 1":
                FAPostingTypeSetup.Get(DeprBookCode, FAPostingTypeSetup."FA Posting Type"::"Custom 1");
            PostingType_l::"Custom 2":
                FAPostingTypeSetup.Get(DeprBookCode, FAPostingTypeSetup."FA Posting Type"::"Custom 2");
        end;
        if FAPostingTypeSetup."Depreciation Type" then
            l := 2
        else
            if FAPostingTypeSetup."Acquisition Type" then
                l := 1;

        if (l > 0) then begin
            if (PostingType_l = PostingType_l::"Custom 2") and (l = 2) then begin
                StartAmounts[l - 1] := StartAmounts[l - 1] + StartAmounts[k];
                NetChangeAmounts[l - 1] := NetChangeAmounts[l - 1] + DisposalAmounts[k];
                DisposalAmounts[l - 1] := DisposalAmounts[l - 1] + NetChangeAmounts[k];
            end else begin
                StartAmounts[l] := StartAmounts[l] + StartAmounts[k];
                NetChangeAmounts[l] := NetChangeAmounts[l] + NetChangeAmounts[k];
                DisposalAmounts[l] := DisposalAmounts[l] + DisposalAmounts[k];
            end;
            NetChangeAmounts[k] := 0;
            DisposalAmounts[k] := 0;
            StartAmounts[k] := 0;
        end;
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

    local procedure CreateMainGroupTotals()
    begin
        for j := 1 to NumberOfTypes do
            TotalEndingAmounts[j] :=
              MainGroupStartAmounts[j] + MainGroupNetChangeAmounts[j] + MainGroupDisposalAmounts[j];
        BookValueAtEndingDate := 0;
        BookValueAtStartingDate := 0;
        for j := 1 to NumberOfTypes do begin
            BookValueAtEndingDate := BookValueAtEndingDate + TotalEndingAmounts[j];
            BookValueAtStartingDate := BookValueAtStartingDate + MainGroupStartAmounts[j];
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

    local procedure GetPeriodDisposal(): Boolean
    begin
        if DisposalDate > 0D then
            if (EndingDate = 0D) or (DisposalDate <= EndingDate) then
                exit(true);
        exit(false);
    end;

    local procedure GetStartingDate(StartingDatel: Date): Date
    begin
        if StartingDatel <= 00000101D then
            exit(0D)
        else
            exit(StartingDatel - 1);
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

    local procedure MakeGroupTotalText()
    begin
        case GroupTotals of
            GroupTotals::"FA Class":
                GroupCodeName := Copystr("Fixed Asset".FieldCaption("FA Class Code"), 1, 80);
            GroupTotals::"FA Subclass":
                GroupCodeName := Copystr("Fixed Asset".FieldCaption("FA Subclass Code"), 1, 80);
            GroupTotals::"FA Location":
                GroupCodeName := Copystr("Fixed Asset".FieldCaption("FA Location Code"), 1, 80);
            GroupTotals::"Main Asset":
                GroupCodeName := Copystr("Fixed Asset".FieldCaption("Main Asset/Component"), 1, 80);
            GroupTotals::"Global Dimension 1":
                GroupCodeName := Copystr("Fixed Asset".FieldCaption("Global Dimension 1 Code"), 1, 80);
            GroupTotals::"Global Dimension 2":
                GroupCodeName := Copystr("Fixed Asset".FieldCaption("Global Dimension 2 Code"), 1, 80);
            GroupTotals::"FA Posting Group":
                GroupCodeName := Copystr("Fixed Asset".FieldCaption("FA Posting Group"), 1, 80);
            GroupTotals::"FA Class/Subclass":
                GroupCodeName := Copystr("Fixed Asset".FieldCaption("FA Class Code") + '/' + "Fixed Asset".FieldCaption("FA Subclass Code"), 1, 80);
        end;
        if GroupCodeName <> '' then
            GroupCodeName := Copystr(StrSubstNo('%1%2 %3', Text003, ':', GroupCodeName), 1, 80);
    end;

    local procedure MakeHeadLine()
    begin
        HeadLineText[1] := StrSubstNo('%1     %2', Text004, StartTextYear);
        HeadLineText[2] := StrSubstNo('%1     %2', Text004, EndText);
        HeadLineText[3] := StrSubstNo('%1     %2', Text004, StartText);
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

    local procedure UpdateTotals()
    var
        CredMemoL: Record "Sales Cr.Memo Line";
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

        Result := FALedgEntry.Amount;
    end;
    // Stop HIS Ticket#200177249
}