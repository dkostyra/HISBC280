report 50096 "Fixed Asset - Book Value Adv."
{
    // ---------------------------------------------
    // KUMAvision AG: G/L PRO-Module (GL)
    // ---------------------------------------------
    // Nr. Update Date     SS     Description
    // ---------------------------------------------
    // 00         16.10.08 sk     created
    // 01         21.12.10 sst    Layout Created for RTC
    // 02         23.05.14 sk     (121) RTC: print FAs only if PrintDetail
    //                            print Group Names instead of Group Codes
    // 03         25.02.15 sk     Layout changed
    DefaultLayout = RDLC;
    RDLCLayout = './src/layout/FixedAssetBookValueAdv.rdlc';

    Caption = 'Fixed Asset - Book Value Adv.';
    Permissions = TableData "Fixed Asset" = rimd;

    dataset
    {
        dataitem("Fixed Asset"; "Fixed Asset")
        {
            RequestFilterFields = "No.", "FA Class Code", "FA Subclass Code", "Budgeted Asset";
            column(MainHeadLineText; MainHeadLineText)
            {
            }
            column(COMPANYNAME; CompanyName)
            {
            }
            column(FORMAT_TODAY_0_4_; Format(Today, 0, 4))
            {
            }
            column("USERID"; UserId)
            {
            }
            column(CurrReport_PAGENO; CurrReport.PageNo)
            {
            }
            column(DeprBookText; DeprBookText)
            {
            }
            column(Fixed_Asset__TABLECAPTION__________FAFilter; "Fixed Asset".TableCaption + ': ' + FAFilter)
            {
            }
            column(GroupTotals; Format(GroupTotals))
            {
            }
            column(BudgetReport; BudgetReport)
            {
            }
            column(PrintDetails; PrintDetails)
            {
            }
            column(GroupFieldIndex; GroupFieldIndex)
            {
            }
            column(GroupCodeName; GroupCodeName)
            {
            }
            column(HeadLineText_1_; HeadLineText[1])
            {
            }
            column(HeadLineText_2_; HeadLineText[2])
            {
            }
            column(HeadLineText_3_; HeadLineText[3])
            {
            }
            column(FANo; FANo)
            {
            }
            column(FADescription; FADescription)
            {
            }
            column(HeadLineText_1__Control1000000001; HeadLineText[1])
            {
            }
            column(HeadLineText_2__Control1000000003; HeadLineText[2])
            {
            }
            column(HeadLineText_2__Control1000000005; HeadLineText[2])
            {
            }
            column(EmptyString; '')
            {
            }
            column(EmptyString_Control1000000017; '')
            {
            }
            column(EmptyString_Control1000000018; '')
            {
            }
            column(MainGroupHeadLine; MainGroupHeadLine)
            {
            }
            column(GroupHeadLine; GroupHeadLine)
            {
            }
            column(StartGroup; "Start Group")
            {
            }
            column(EndGroup; "End Group")
            {
            }
            column(Fixed_Asset__No__; "No.")
            {
            }
            column(Fixed_Asset_Description; Description)
            {
            }
            column(StartAmounts_1_; StartAmounts[1])
            {
                AutoFormatType = 1;
            }
            column(DisposalAmounts_1_; DisposalAmounts[1])
            {
                AutoFormatType = 1;
            }
            column(TotalEndingAmounts_1__NetChangeAmounts_4_; TotalEndingAmounts[1] + NetChangeAmounts[4])
            {
                AutoFormatType = 1;
            }
            column(StartAmounts_2_; StartAmounts[2])
            {
                AutoFormatType = 1;
            }
            column(NetChangeAmounts_2_; NetChangeAmounts[2])
            {
                AutoFormatType = 1;
            }
            column(DisposalAmounts_2_; DisposalAmounts[2])
            {
                AutoFormatType = 1;
            }
            column(TotalEndingAmounts_2_; TotalEndingAmounts[2])
            {
                AutoFormatType = 1;
            }
            column(BookValueAtStartingDate; BookValueAtStartingDate)
            {
                AutoFormatType = 1;
            }
            column(BookValueAtEndingDate; BookValueAtEndingDate)
            {
                AutoFormatType = 1;
            }
            column(ReclassAmount_NetChangeAmounts_4_; ReclassAmount + NetChangeAmounts[4])
            {
                AutoFormatType = 1;
            }
            column(NetChangeAmounts_1____ReclassAmount; NetChangeAmounts[1] - ReclassAmount)
            {
                AutoFormatType = 1;
            }
            column(FORMAT_Text002__________GroupHeadLine_; Format(Text002 + ': ' + GroupHeadLine))
            {
            }
            column(GroupStartAmounts_1_; GroupStartAmounts[1])
            {
                AutoFormatType = 1;
            }
            column(GroupDisposalAmounts_1_; GroupDisposalAmounts[1])
            {
                AutoFormatType = 1;
            }
            column(TotalEndingAmounts_1__GroupNetChangeAmounts_4_; TotalEndingAmounts[1] + GroupNetChangeAmounts[4])
            {
                AutoFormatType = 1;
            }
            column(GroupStartAmounts_2_; GroupStartAmounts[2])
            {
                AutoFormatType = 1;
            }
            column(GroupNetChangeAmounts_2_; GroupNetChangeAmounts[2])
            {
                AutoFormatType = 1;
            }
            column(GroupDisposalAmounts_2_; GroupDisposalAmounts[2])
            {
                AutoFormatType = 1;
            }
            column(TotalEndingAmounts_2__Control60; TotalEndingAmounts[2])
            {
                AutoFormatType = 1;
            }
            column(BookValueAtStartingDate_Control63; BookValueAtStartingDate)
            {
                AutoFormatType = 1;
            }
            column(BookValueAtEndingDate_Control66; BookValueAtEndingDate)
            {
                AutoFormatType = 1;
            }
            column(GroupReclassAmount_GroupNetChangeAmounts_4_; GroupReclassAmount + GroupNetChangeAmounts[4])
            {
                AutoFormatType = 1;
            }
            column(GroupNetChangeAmounts_1____GroupReclassAmount; GroupNetChangeAmounts[1] - GroupReclassAmount)
            {
                AutoFormatType = 1;
            }
            column(BookValueAtEndingDate_Control1000000020; BookValueAtEndingDate)
            {
                AutoFormatType = 1;
            }
            column(BookValueAtStartingDate_Control1000000021; BookValueAtStartingDate)
            {
                AutoFormatType = 1;
            }
            column(TotalEndingAmounts_2__Control1000000022; TotalEndingAmounts[2])
            {
                AutoFormatType = 1;
            }
            column(MainGroupDisposalAmounts_2_; MainGroupDisposalAmounts[2])
            {
                AutoFormatType = 1;
            }
            column(MainGroupNetChangeAmounts_2_; MainGroupNetChangeAmounts[2])
            {
                AutoFormatType = 1;
            }
            column(MainGroupStartAmounts_2_; MainGroupStartAmounts[2])
            {
                AutoFormatType = 1;
            }
            column(TotalEndingAmounts_1__MainGroupNetChangeAmounts_4_; TotalEndingAmounts[1] + MainGroupNetChangeAmounts[4])
            {
                AutoFormatType = 1;
            }
            column(MainGroupReclassAmount_MainGroupNetChangeAmounts_4_; MainGroupReclassAmount + MainGroupNetChangeAmounts[4])
            {
                AutoFormatType = 1;
            }
            column(MainGroupDisposalAmounts_1_; MainGroupDisposalAmounts[1])
            {
                AutoFormatType = 1;
            }
            column(MainGroupNetChangeAmounts_1____MainGroupReclassAmount; MainGroupNetChangeAmounts[1] - MainGroupReclassAmount)
            {
                AutoFormatType = 1;
            }
            column(MainGroupStartAmounts_1_; MainGroupStartAmounts[1])
            {
                AutoFormatType = 1;
            }
            column(Text002__________MainGroupHeadLine; Text002 + ': ' + MainGroupHeadLine)
            {
            }
            column(TotalStartAmounts_1_; TotalStartAmounts[1])
            {
                AutoFormatType = 1;
            }
            column(TotalDisposalAmounts_1_; TotalDisposalAmounts[1])
            {
                AutoFormatType = 1;
            }
            column(TotalEndingAmounts_1__TotalNetChangeAmounts_4_; TotalEndingAmounts[1] + TotalNetChangeAmounts[4])
            {
                AutoFormatType = 1;
            }
            column(TotalStartAmounts_2_; TotalStartAmounts[2])
            {
                AutoFormatType = 1;
            }
            column(TotalNetChangeAmounts_2_; TotalNetChangeAmounts[2])
            {
                AutoFormatType = 1;
            }
            column(TotalDisposalAmounts_2_; TotalDisposalAmounts[2])
            {
                AutoFormatType = 1;
            }
            column(TotalEndingAmounts_2__Control61; TotalEndingAmounts[2])
            {
                AutoFormatType = 1;
            }
            column(BookValueAtStartingDate_Control64; BookValueAtStartingDate)
            {
                AutoFormatType = 1;
            }
            column(BookValueAtEndingDate_Control67; BookValueAtEndingDate)
            {
                AutoFormatType = 1;
            }
            column(TotalReclassAmount_TotalNetChangeAmounts_4_; TotalReclassAmount + TotalNetChangeAmounts[4])
            {
                AutoFormatType = 1;
            }
            column(TotalNetChangeAmounts_1____TotalReclassAmount; TotalNetChangeAmounts[1] - TotalReclassAmount)
            {
                AutoFormatType = 1;
            }
            column(CurrReport_PAGENOCaption; CurrReport_PAGENOCaptionLbl)
            {
            }
            column("ZugängeCaption"; ZugängeCaptionLbl)
            {
            }
            column("AbgängeCaption"; AbgängeCaptionLbl)
            {
            }
            column(Umbuchungen__ZuschreibungenCaption; Umbuchungen__ZuschreibungenCaptionLbl)
            {
            }
            column("ZugängeCaption_Control1000000010"; ZugängeCaption_Control1000000010Lbl)
            {
            }
            column("AbgängeCaption_Control1000000011"; AbgängeCaption_Control1000000011Lbl)
            {
            }
            column(AnschaffungskostenCaption; AnschaffungskostenCaptionLbl)
            {
            }
            column(AbschreibungenCaption; AbschreibungenCaptionLbl)
            {
            }
            column(BuchwerteCaption; BuchwerteCaptionLbl)
            {
            }
            column(GesamtCaption; GesamtCaptionLbl)
            {
            }
            column(Fixed_Asset_FA_Class_Code; "FA Class Code")
            {
            }
            column(Fixed_Asset_FA_Subclass_Code; "FA Subclass Code")
            {
            }
            column(Fixed_Asset_Global_Dimension_1_Code; "Global Dimension 1 Code")
            {
            }
            column(Fixed_Asset_Global_Dimension_2_Code; "Global Dimension 2 Code")
            {
            }
            column(Fixed_Asset_FA_Location_Code; "FA Location Code")
            {
            }
            column(Fixed_Asset_Component_of_Main_Asset; "Component of Main Asset")
            {
            }
            column(Fixed_Asset_FA_Posting_Group; "FA Posting Group")
            {
            }

            trigger OnAfterGetRecord()
            begin
                if not FADeprBook.Get("No.", DeprBookCode) then
                    CurrReport.Skip;
                if SkipRecord then
                    CurrReport.Skip;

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

                    if GetPeriodDisposal then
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
                    MakeGroupHeadLine;
                    MakeMainGroupHeadLine;
                end;
                //start GL01.sst
            end;

            trigger OnPostDataItem()
            begin
                if IsServiceTier then
                    CreateTotals;
            end;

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
                            if IsServiceTier then
                                GroupFieldIndex := 8;
                        end;
                end;

                if Find('-') then
                    repeat
                        "Start Group" := false;
                        "End Group" := false;
                        Modify;
                    until Next = 0;

                FAClassFilter := GetFilter("FA Class Code");
                if GroupTotals = GroupTotals::"FA Class/Subclass" then begin
                    if FAClass.Find('-') then
                        repeat
                            SetRange("FA Class Code", FAClass.Code);
                            if Find('-') then begin
                                "Start Group" := true;
                                Modify;
                            end;
                            if Find('+') then begin
                                "End Group" := true;
                                Modify;
                            end;
                            SetFilter("FA Class Code", FAClassFilter);
                        until FAClass.Next = 0;
                end;
                //start GL01.sst
                if IsServiceTier then begin
                    if "Start Group" then
                        MakeMainGroupHeadLine;
                end;
                //stop  GL01.sst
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
                    field(DeprBookCode; DeprBookCode)
                    {
                        Caption = 'Depreciation Book';
                        TableRelation = "Depreciation Book";
                    }
                    field(StartingDate; StartingDate)
                    {
                        Caption = 'Starting Date';
                    }
                    field(EndingDate; EndingDate)
                    {
                        Caption = 'Ending Date';
                    }
                    field(GroupTotals; GroupTotals)
                    {
                        Caption = 'Group Totals';
                        OptionCaption = ' ,FA Class,FA Subclass,FA Location,Main Asset,Global Dimension 1,Global Dimension 2,FA Posting Group,FA Class/Subclass';
                    }
                    field(PrintDetails; PrintDetails)
                    {
                        Caption = 'Print per Fixed Asset';
                    }
                    field(BudgetReport; BudgetReport)
                    {
                        Caption = 'Budget Report';
                    }
                }
            }
        }

        actions
        {
        }

        trigger OnOpenPage()
        begin
            if DeprBookCode = '' then begin
                FASetup.Get;
                DeprBookCode := FASetup."Default Depr. Book";
            end;
        end;
    }

    labels
    {
    }

    trigger OnPreReport()
    begin
        NumberOfTypes := 6;
        DeprBook.Get(DeprBookCode);
        if GroupTotals = GroupTotals::"FA Posting Group" then
            FAGenReport.SetFAPostingGroup("Fixed Asset", DeprBook.Code);
        FAGenReport.AppendFAPostingFilter("Fixed Asset", StartingDate, EndingDate);
        FAFilter := "Fixed Asset".GetFilters;
        MainHeadLineText := Text000;
        if BudgetReport then
            MainHeadLineText := StrSubstNo('%1 %2', MainHeadLineText, Text001);
        DeprBookText := StrSubstNo('%1%2 %3', DeprBook.TableCaption, ':', DeprBookCode);
        MakeGroupTotalText;
        FAGenReport.ValidateDates(StartingDate, EndingDate);
        MakeDateText;
        MakeHeadLine;
        if PrintDetails then begin
            FANo := "Fixed Asset".FieldCaption("No.");
            FADescription := "Fixed Asset".FieldCaption(Description);
        end;
        Period1 := Period1::"Before Starting Date";
        Period2 := Period2::"Net Change";
    end;

    var
        Text000: Label 'Fixed Asset - Book Value Advanced';
        Text001: Label '(Budget Report)';
        Text002: Label 'Total';
        Text003: Label 'Group Totals';
        Text004: Label 'Status';
        Text007: Label '%1 has been modified in fixed asset %2';
        FASetup: Record "FA Setup";
        DeprBook: Record "Depreciation Book";
        FADeprBook: Record "FA Depreciation Book";
        FA: Record "Fixed Asset";
        FAPostingTypeSetup: Record "FA Posting Type Setup";
        FAClass: Record "FA Class";
        FASubclass: Record "FA Subclass";
        FALocation: Record "FA Location";
        GLSetup: Record "General Ledger Setup";
        DimValue: Record "Dimension Value";
        FAGenReport: Codeunit "FA General Report";
        BudgetDepreciation: Codeunit "Budget Depreciation";
        DeprBookCode: Code[10];
        FAFilter: Text[250];
        MainHeadLineText: Text[100];
        DeprBookText: Text[50];
        GroupCodeName: Text[80];
        GroupHeadLine: Text[50];
        FANo: Text[50];
        FADescription: Text[50];
        GroupTotals: Option " ","FA Class","FA Subclass","FA Location","Main Asset","Global Dimension 1","Global Dimension 2","FA Posting Group","FA Class/Subclass";
        HeadLineText: array[10] of Text[50];
        StartAmounts: array[6] of Decimal;
        NetChangeAmounts: array[6] of Decimal;
        DisposalAmounts: array[6] of Decimal;
        GroupStartAmounts: array[6] of Decimal;
        GroupNetChangeAmounts: array[6] of Decimal;
        GroupDisposalAmounts: array[6] of Decimal;
        TotalStartAmounts: array[6] of Decimal;
        TotalNetChangeAmounts: array[6] of Decimal;
        TotalDisposalAmounts: array[6] of Decimal;
        TotalEndingAmounts: array[6] of Decimal;
        BookValueAtStartingDate: Decimal;
        BookValueAtEndingDate: Decimal;
        i: Integer;
        j: Integer;
        NumberOfTypes: Integer;
        PostingType: Integer;
        Period1: Option "Before Starting Date","Net Change","at Ending Date";
        Period2: Option "Before Starting Date","Net Change","at Ending Date";
        StartingDate: Date;
        EndingDate: Date;
        PrintDetails: Boolean;
        BudgetReport: Boolean;
        BeforeAmount: Decimal;
        EndingAmount: Decimal;
        AcquisitionDate: Date;
        DisposalDate: Date;
        StartText: Text[30];
        StartTextYear: Text[30];
        EndText: Text[30];
        ReclassAmount: Decimal;
        GroupReclassAmount: Decimal;
        TotalReclassAmount: Decimal;
        MainGroupReclassAmount: Decimal;
        MainGroupStartAmounts: array[6] of Decimal;
        MainGroupNetChangeAmounts: array[6] of Decimal;
        MainGroupDisposalAmounts: array[6] of Decimal;
        MainGroupHeadLine: Text[50];
        FAClassFilter: Text[80];
        GroupFieldIndex: Integer;
        CurrReport_PAGENOCaptionLbl: Label 'Page';
        "ZugängeCaptionLbl": Label 'Additions';
        "AbgängeCaptionLbl": Label 'Dispatchs';
        Umbuchungen__ZuschreibungenCaptionLbl: Label 'Reclassifications/ Appreciations';
        "ZugängeCaption_Control1000000010Lbl": Label 'Additions';
        "AbgängeCaption_Control1000000011Lbl": Label 'Dispatchs';
        AnschaffungskostenCaptionLbl: Label 'Acquisition Costs';
        AbschreibungenCaptionLbl: Label 'Depreciations';
        BuchwerteCaptionLbl: Label 'Book Values';
        GesamtCaptionLbl: Label 'Total';

    local procedure AddPostingType(PostingType: Option "Write-Down",Appreciation,"Custom 1","Custom 2")
    var
        i: Integer;
        j: Integer;
    begin
        i := PostingType + 3;
        with FAPostingTypeSetup do begin
            case PostingType of
                PostingType::"Write-Down":
                    Get(DeprBookCode, "FA Posting Type"::"Write-Down");
                PostingType::Appreciation:
                    Get(DeprBookCode, "FA Posting Type"::Appreciation);
                PostingType::"Custom 1":
                    Get(DeprBookCode, "FA Posting Type"::"Custom 1");
                PostingType::"Custom 2":
                    Get(DeprBookCode, "FA Posting Type"::"Custom 2");
            end;
            if "Depreciation Type" then
                j := 2
            else
                if "Acquisition Type" then
                    j := 1;
        end;
        if j > 0 then begin
            StartAmounts[j] := StartAmounts[j] + StartAmounts[i];
            StartAmounts[i] := 0;
            NetChangeAmounts[j] := NetChangeAmounts[j] + NetChangeAmounts[i];
            NetChangeAmounts[i] := 0;
            DisposalAmounts[j] := DisposalAmounts[j] + DisposalAmounts[i];
            DisposalAmounts[i] := 0;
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
                GroupCodeName := "Fixed Asset".FieldCaption("FA Class Code");
            GroupTotals::"FA Subclass":
                GroupCodeName := "Fixed Asset".FieldCaption("FA Subclass Code");
            GroupTotals::"FA Location":
                GroupCodeName := "Fixed Asset".FieldCaption("FA Location Code");
            GroupTotals::"Main Asset":
                GroupCodeName := "Fixed Asset".FieldCaption("Main Asset/Component");
            GroupTotals::"Global Dimension 1":
                GroupCodeName := "Fixed Asset".FieldCaption("Global Dimension 1 Code");
            GroupTotals::"Global Dimension 2":
                GroupCodeName := "Fixed Asset".FieldCaption("Global Dimension 2 Code");
            GroupTotals::"FA Posting Group":
                GroupCodeName := "Fixed Asset".FieldCaption("FA Posting Group");
            GroupTotals::"FA Class/Subclass":
                GroupCodeName := "Fixed Asset".FieldCaption("FA Class Code") + '/' + "Fixed Asset".FieldCaption("FA Subclass Code");
        end;
        if GroupCodeName <> '' then
            GroupCodeName := StrSubstNo('%1%2 %3', Text003, ':', GroupCodeName);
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
        with "Fixed Asset" do begin
            case GroupTotals of
                GroupTotals::"FA Class":
                    // Start gl02.sk
                    begin
                        if FAClass.Get("FA Class Code") then
                            GroupHeadLine := Format(FAClass.Name)
                        else
                            // Stop gl02.sk
                            GroupHeadLine := Format("FA Class Code");
                    end;
                GroupTotals::"FA Subclass":
                    // Start gl02.sk
                    begin
                        if FASubclass.Get("FA Subclass Code") then
                            GroupHeadLine := Format(FASubclass.Name)
                        else
                            // Stop gl02.sk
                            GroupHeadLine := Format("FA Subclass Code");
                    end;
                GroupTotals::"FA Location":
                    // Start gl02.sk
                    begin
                        if FALocation.Get("FA Location Code") then
                            GroupHeadLine := Format(FALocation.Name)
                        else
                            // Stop gl02.sk
                            GroupHeadLine := Format("FA Location Code");
                    end;
                GroupTotals::"Main Asset":
                    begin
                        FA."Main Asset/Component" := FA."Main Asset/Component"::"Main Asset";
                        GroupHeadLine :=
                          Format(StrSubstNo('%1 %2', Format(FA."Main Asset/Component"), "Component of Main Asset"));
                        if "Component of Main Asset" = '' then
                            GroupHeadLine := Format(StrSubstNo('%1 %2', GroupHeadLine, '*****'));
                    end;
                GroupTotals::"Global Dimension 1":
                    // Start gl02.sk
                    begin
                        GLSetup.Get;
                        if DimValue.Get(GLSetup."Global Dimension 1 Code", "Global Dimension 1 Code") then
                            GroupHeadLine := Format(DimValue.Name)
                        else
                            // Stop gl02.sk
                            GroupHeadLine := Format("Global Dimension 1 Code");
                    end;
                GroupTotals::"Global Dimension 2":
                    // Start gl02.sk
                    begin
                        GLSetup.Get;
                        if DimValue.Get(GLSetup."Global Dimension 2 Code", "Global Dimension 2 Code") then
                            GroupHeadLine := Format(DimValue.Name)
                        else
                            // Stop gl02.sk
                            GroupHeadLine := Format("Global Dimension 2 Code");
                    end;
                GroupTotals::"FA Posting Group":
                    GroupHeadLine := Format("FA Posting Group");
                GroupTotals::"FA Class/Subclass":
                    begin
                        //start gl01.sst
                        if FASubclass.Get("Fixed Asset"."FA Subclass Code") then
                            //FASubclass.GET("Fixed Asset"."FA Subclass Code");
                            //stop gl01.sst
                            GroupHeadLine := Format(FASubclass.Name);
                    end
            end;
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

    local procedure GetStartingDate(StartingDate: Date): Date
    begin
        if StartingDate <= 00000101D then
            exit(0D)
        else
            exit(StartingDate - 1);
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

    local procedure MakeMainGroupHeadLine()
    begin
        for j := 1 to NumberOfTypes do begin
            MainGroupStartAmounts[j] := 0;
            MainGroupNetChangeAmounts[j] := 0;
            MainGroupDisposalAmounts[j] := 0;
        end;
        MainGroupReclassAmount := 0;
        with "Fixed Asset" do begin
            case GroupTotals of
                GroupTotals::"FA Class/Subclass":
                    begin
                        //start gl01.sst
                        if FAClass.Get("FA Class Code") then
                            //FAClass.GET("FA Class Code");
                            //stop gl01.sst
                            MainGroupHeadLine := Format(FAClass.Name);
                    end;
            end;
        end;
        if MainGroupHeadLine = '' then
            MainGroupHeadLine := Format('*****');
    end;
}

