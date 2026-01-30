
report 50100 "HISOPP FA Book Value"
{
    // Kopie von report 5483222 "HISOPP FA Book Value"
    DefaultLayout = RDLC;
    RDLCLayout = './layout/HISOPP FA Book Value.rdlc';
    ApplicationArea = All;
    Caption = 'Ext. Fixed Asset - Book Value (Hörmann)';
    EnableHyperlinks = true;
    UsageCategory = ReportsAndAnalysis;

    dataset
    {
        dataitem(SingleRowData; "Integer")
        {
            DataItemTableView = sorting(Number) where(Number = const(1));
            column(MainHeadLineText; MainHeadLineText)
            {
            }
            column(COMPANYNAME; OPPTriggerMgt.GetReportCompany(ShowCompany))
            {
            }
            column(DeprBookText; DeprBookText)
            {
            }
            column(FAFilter; "Fixed Asset".TableCaption + ': ' + Format(FAFilter))
            {
            }
            column(GroupTotals; Format(GroupTotals))
            {
            }
            column(PrintDetails; PrintDetails)
            {
            }
            column(PrintFADates; PrintFADates)
            {
            }
            column(BudgetReport; BudgetReport)
            {
            }
            column(GroupCodeName; GroupCodeName)
            {
            }
            column(WithReadingLines; UseSectionLining)
            {
            }
            column(DeprBookCode; DeprBookCode)
            {
            }
            column(StartingDate; Format(GlobalStartingDate))
            {
            }
            column(EndingDate; Format(GlobalEndingDate))
            {
            }
            column(HyperlinkColor; OPPFASetup."Hyperlink Color")
            {
            }
        }
        dataitem("Fixed Asset"; "Fixed Asset")
        {
            RequestFilterFields = "No.", "FA Class Code", "FA Subclass Code", "Budgeted Asset";
            column(InteractiveMode; InteractiveMode)
            {
            }
            column(Counter; Counter)
            {
            }
            column(FANo; FANo)
            {
            }
            column(FADescription; FADescription)
            {
            }
            column(GroupFieldIndex; GroupFieldIndex)
            {
            }
            column(GroupHeadLine; GroupHeadLine)
            {
            }
            column(GroupHeadLineName; GroupHeadLineName)
            {
            }
            column(No_FixedAsset; "No.")
            {
            }
            column(Description_FixedAsset; Description)
            {
            }
            column(StartAmounts1; StartAmounts[1])
            {
                AutoFormatType = 1;
            }
            column(NetChangeAmounts1; NetChangeAmounts[1] - ReclassAmount)
            {
                AutoFormatType = 1;
            }
            column(DisposalAmounts1; DisposalAmounts[1])
            {
                AutoFormatType = 1;
            }
            column(ReclassAmount; ReclassAmount)
            {
                AutoFormatType = 1;
            }
            column(NetChangeAmounts4; NetChangeAmounts[4])
            {
                AutoFormatType = 1;
            }
            column(StartAmounts2; StartAmounts[2])
            {
                AutoFormatType = 1;
            }
            column(NetChangeAmounts2; NetChangeAmounts[2] - ReclassAmount2)
            {
                AutoFormatType = 1;
            }
            column(ReclassAmount2; ReclassAmount2)
            {
                AutoFormatType = 1;
            }

            column(DisposalAmounts2; DisposalAmounts[2])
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
            column(GroupTotal; Format(Text1140002 + ': ' + GroupHeadLine))
            {
            }
            column(GroupStartAmounts1; GroupStartAmounts[1])
            {
                AutoFormatType = 1;
            }
            column(GroupNetChangeAmounts1; GroupNetChangeAmounts[1] - GroupReclassAmount)
            {
                AutoFormatType = 1;
            }
            column(GroupDisposalAmounts1; GroupDisposalAmounts[1])
            {
                AutoFormatType = 1;
            }
            column(GroupReclassAmount; GroupReclassAmount)
            {
                AutoFormatType = 1;
            }
            column(GroupNetChangeAmounts4; GroupNetChangeAmounts[4])
            {
                AutoFormatType = 1;
            }
            column(GroupStartAmounts2; GroupStartAmounts[2])
            {
                AutoFormatType = 1;
            }
            column(GroupNetChangeAmounts2; GroupNetChangeAmounts[2])
            {
                AutoFormatType = 1;
            }
            column(GroupDisposalAmounts2; GroupDisposalAmounts[2])
            {
                AutoFormatType = 1;
            }
            column(GroupHeadLine2; Format(GroupHeadLine))
            {
            }
            column(SubGroupHeadLine; SubGroupHeadLine)
            {
            }
            column(SubGroupHeadLineName; SubGroupHeadLineName)
            {
            }
            column(SubGroupTotal; Format(SubGroupTotalLbl + ': ' + SubGroupHeadLine))
            {
            }
            column(SubGroupFieldIndex; SubGroupFieldIndex)
            {
            }
            column(TotalStartAmounts1; TotalStartAmounts[1])
            {
                AutoFormatType = 1;
            }
            column(TotalNetChangeAmounts1; TotalNetChangeAmounts[1] - TotalReclassAmount)
            {
                AutoFormatType = 1;
            }
            column(TotalDisposalAmounts1; TotalDisposalAmounts[1])
            {
                AutoFormatType = 1;
            }
            column(TotalReclassAmount; TotalReclassAmount)
            {
                AutoFormatType = 1;
            }
            column(TotalNetChangeAmounts4; TotalNetChangeAmounts[4])
            {
                AutoFormatType = 1;
            }
            column(TotalStartAmounts2; TotalStartAmounts[2])
            {
                AutoFormatType = 1;
            }
            column(TotalNetChangeAmounts2; TotalNetChangeAmounts[2])
            {
                AutoFormatType = 1;
            }
            column(TotalDisposalAmounts2; TotalDisposalAmounts[2])
            {
                AutoFormatType = 1;
            }
            column(ClassCode_FixedAsset; "FA Class Code")
            {
            }
            column(FASubclassCode_FixedAsset; "FA Subclass Code")
            {
            }
            column(GlobalDimension1Code_FixedAsset; "Global Dimension 1 Code")
            {
            }
            column(GlobalDimension2Code_FixedAsset; "Global Dimension 2 Code")
            {
            }
            column(FALocationCode_FixedAsset; "FA Location Code")
            {
            }
            column(ComponentOfMainAsset_FixedAsset; "Component of Main Asset")
            {
            }
            column(FAPostingGroup_FixedAsset; "FA Posting Group")
            {
            }
            column(ScrappedText; ScrappedText)
            {
            }
            column(TotalEndingAmounts1; TotalEndingAmounts[1])
            {
            }
            column(TotalEndingAmounts2; TotalEndingAmounts[2])
            {
            }
            column(URL_FA; URL_FA)
            {
            }
            column(FADeprBookDepreciationStartingDate; Format(FADeprBook."Depreciation Starting Date"))
            {
            }
            column(FADeprBookNoofDepreciationYears; Format(FADeprBook."No. of Depreciation Years", 0, 1))
            {
            }
            column(FADeprBookAcquisitionDate; Format(FADeprBook."Acquisition Date"))
            {
            }
            column(StartAmountsWriteDown; StartAmounts[3])
            {
            }
            column(StartAmountsAppreciation; StartAmounts[4])
            {
            }
            column(TotalEndingAmountsWriteDown; TotalEndingAmounts[3])
            {
            }
            column(TotalEndingAmountsAppreciation; TotalEndingAmounts[4])
            {
            }
            trigger OnAfterGetRecord()
            var
                i: Integer;
                j: Integer;
            begin
                Counter += 1;

                if not FADeprBook.Get("No.", DeprBookCode) then
                    CurrReport.Skip();
                if OPPFATools.SkipRecord("Fixed Asset", FADeprBook, GlobalStartingDate, GlobalEndingDate) then
                    CurrReport.Skip();

                DisposalDate := FADeprBook."Disposal Date";

                if GroupTotals = GroupTotals::"FA Posting Group" then
                    if "FA Posting Group" <> FADeprBook."FA Posting Group" then
                        Error(Text1140007, FieldCaption("FA Posting Group"), "No.");

                BeforeAmount := 0;
                EndingAmount := 0;
                if BudgetReport then
                    BudgetDepreciation.Calculate(
                      "No.", GetStartingDate(GlobalStartingDate), GlobalEndingDate, DeprBookCode, BeforeAmount, EndingAmount);

                i := 0;
                while i < NumberOfTypes do begin
                    // this is not necessary!!!
                    //OPPFASetupInfo.SetGlobalSetExcelReclEntriesSet(false);
                    i := i + 1;
                    case i of
                        1:

                            GlobalPostingType := FADeprBook.FieldNo("Acquisition Cost");
                        // this is not necessary!!!
                        //OPPFASetupInfo.SetGlobalSetExcelReclEntriesSet(true);
                        2:

                            GlobalPostingType := FADeprBook.FieldNo(Depreciation);
                        // this is not necessary!!!
                        //OPPFASetupInfo.SetGlobalSetExcelReclEntriesSet(true);
                        3:
                            GlobalPostingType := FADeprBook.FieldNo("Write-Down");
                        4:
                            GlobalPostingType := FADeprBook.FieldNo(Appreciation);
                        5:
                            GlobalPostingType := FADeprBook.FieldNo("Custom 1");
                        6:
                            GlobalPostingType := FADeprBook.FieldNo("Custom 2");
                    end;
                    if GlobalStartingDate <= 00000101D then
                        StartAmounts[i] := 0
                    else
                        StartAmounts[i] := FAGenReport.CalcFAPostedAmount(
                            "No.", GlobalPostingType, Period1, GlobalStartingDate,
                            GlobalEndingDate, DeprBookCode, BeforeAmount, EndingAmount, false, true);
                    NetChangeAmounts[i] :=
                      FAGenReport.CalcFAPostedAmount(
                        "No.", GlobalPostingType, Period2, GlobalStartingDate, GlobalEndingDate,
                        DeprBookCode, BeforeAmount, EndingAmount, false, true);

                    if i = 1 then Begin
                        ReclassAmount := FAGenReport.CalcFAPostedAmount(
                            "No.", GlobalPostingType, Period2, GlobalStartingDate, GlobalEndingDate,
                            DeprBookCode, 0, 0, true, true);
                        // Zuschreibungen als Anschaffungskosten / Zuschreibung                       
                        ReclassAmount := ReclassAmount + FAGenReport.CalcFAPostedAmount(
                            "No.", FADeprBook.FieldNo(Appreciation), Period2, GlobalStartingDate, GlobalEndingDate,
                            DeprBookCode, 0, 0, false, true);
                    end else
                        ReclassAmount2 := FAGenReport.CalcFAPostedAmount(
                                "No.", GlobalPostingType, Period2, GlobalStartingDate, GlobalEndingDate,
                                DeprBookCode, 0, 0, true, true);

                    if GetPeriodDisposal() then
                        DisposalAmounts[i] := -(StartAmounts[i] + NetChangeAmounts[i])
                    else
                        DisposalAmounts[i] := 0;
                    if i >= 3 then
                        AddPostingType(i - 3);
                end;

                for j := 1 to NumberOfTypes do
                    TotalEndingAmounts[j] := StartAmounts[j] + NetChangeAmounts[j] + DisposalAmounts[j];

                ScrappedText := '';
                if FADeprBook."OPP Scrapped at Date" <> 0D then
                    if FADeprBook."OPP Scrapped at Date" <= GlobalEndingDate then
                        ScrappedText := '*';

                MakeGroupHeadLine();
                MakeSubGroupHeadLine();
                UpdateTotals();
                CreateGroupTotals();
                if ExcelOutPut then begin
                    if FirstFA then begin
                        MakeExcelInfo(0);
                        MakeExcelInfo(1);
                        FirstFA := false;
                    end;
                    if SubGroupFieldIndex <> 0 then begin
                        if (SubGroupCodeExcel[1] <> '') and
                           (SubGroupCodeExcel[1] <> SubGroupHeadLine) then
                            MakeExcelInfo(3);
                        SubGroupCodeExcel[1] := SubGroupHeadLine;
                        SubGroupCodeExcel[2] := SubGroupHeadLineName;
                    end;
                    if GroupFieldIndex <> 0 then begin
                        if (GroupCodeExcel[1] <> '') and
                           (GroupCodeExcel[1] <> GroupHeadLine) then begin
                            MakeExcelInfo(4);
                            SubGroupCodeExcel[1] := '';
                            SubGroupCodeExcel[2] := '';
                        end;
                        GroupCodeExcel[1] := GroupHeadLine;
                        GroupCodeExcel[2] := GroupHeadLineName;
                    end;
                    MakeExcelInfo(2);
                end;
                Clear(URL_FA);
                RecRef.GetTable("Fixed Asset");
                URL_FA := OPPTriggerMgt.GenerateHyperlink(Format(RecRef.RecordID, 0, 10), Page::"Fixed Asset Card");
            end;

            trigger OnPostDataItem()
            begin
                if ExcelOutPut then begin
                    if SubGroupFieldIndex <> 0 then
                        MakeExcelInfo(3);
                    if GroupFieldIndex <> 0 then
                        MakeExcelInfo(4);
                    MakeExcelInfo(5);
                end;
            end;

            trigger OnPreDataItem()
            begin
                // Indexes:
                // 1 - FA Class Code
                // 2 - FA Subclass Code
                // 3 - FA Location Code
                // 4 - Component of Main Asset
                // 5 - Global Dimension 1 Code
                // 6 - Global Dimension 2 Code
                // 7 - FA Posting Group
                case GroupTotals of
                    GroupTotals::"FA Class":
                        case SubGroupTotals of
                            SubGroupTotals::"FA Subclass":
                                SetCurrentKey("FA Class Code", "FA Subclass Code");
                            SubGroupTotals::"FA Posting Group":
                                SetCurrentKey("FA Class Code", "FA Posting Group");
                            else
                                SetCurrentKey("FA Class Code");
                        end;
                    GroupTotals::"FA Subclass":
                        SetCurrentKey("FA Subclass Code");
                    GroupTotals::"FA Location":
                        SetCurrentKey("FA Location Code");
                    GroupTotals::"Main Asset":
                        SetCurrentKey("Component of Main Asset");
                    GroupTotals::"Global Dimension 1":
                        SetCurrentKey("Global Dimension 1 Code");
                    GroupTotals::"Global Dimension 2":
                        SetCurrentKey("Global Dimension 2 Code");
                    GroupTotals::"FA Posting Group":
                        SetCurrentKey("FA Posting Group");
                end;
                Counter := 0;
                FirstFA := true;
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
                group(Options)
                {
                    Caption = 'Options';
                    field(DepreciationBook; DeprBookCode)
                    {
                        ApplicationArea = All;
                        Caption = 'Depreciation Book';
                        Lookup = true;
                        TableRelation = "Depreciation Book";
                        ToolTip = 'Specifies the code for the depreciation book to be included in the report or batch job.';
                    }
                    field(StartingDate; GlobalStartingDate)
                    {
                        ApplicationArea = All;
                        Caption = 'Starting Date';
                        ToolTip = 'Specifies the date when you want the report to start.';
                    }
                    field(EndingDate; GlobalEndingDate)
                    {
                        ApplicationArea = All;
                        Caption = 'Ending Date';
                        ToolTip = 'Specifies the date when you want the report to end.';
                    }
                    field(ShowCompany; ShowCompany)
                    {
                        ApplicationArea = All;
                        Caption = 'Show Company';
                        OptionCaption = 'Name,Display Name';
                        ToolTip = 'Use this field to specify whether the name or the display name of the company should be used.';
                    }
                    field(GroupTotals; GroupTotals)
                    {
                        ApplicationArea = All;
                        Caption = 'Group Totals';
                        OptionCaption = ' ,FA Class,FA Subclass,FA Location,Main Asset,Global Dimension 1,Global Dimension 2,FA Posting Group';
                        ToolTip = 'Specifies if you want the report to group fixed assets and print totals using the category defined in this field. For example, maintenance expenses for fixed assets can be shown for each fixed asset class.';

                        trigger OnValidate()
                        begin
                            SetEnableSubGroupTotals(GroupTotals = GroupTotals::"FA Class");
                        end;
                    }
                    field(SubGroupTotals; SubGroupTotals)
                    {
                        ApplicationArea = All;
                        Caption = 'Sub Group Totals';
                        Enabled = EnableSubGroupTotals;
                        OptionCaption = ' ,FA Subclass,FA Posting Group';
                        ToolTip = 'Specifies if you want the report to group fixed assets and print totals using the sub category defined in this field. For example, maintenance expenses for fixed assets can be shown for each fixed asset class.';
                    }
                    field(PrintPerFixedAsset; PrintDetails)
                    {
                        ApplicationArea = All;
                        Caption = 'Print per Fixed Asset';
                        ToolTip = 'If you activate this field, the information is printed individually for each asset.';
                    }
                    field(PrintFADates; PrintFADates)
                    {
                        ApplicationArea = All;
                        Caption = 'Print ext. Fixed Asset Informations';
                        ToolTip = 'If you activate this field, additional information such acquisition date and No. of depreciation years is printed under the asset.';
                    }
                    field(BudgetReport; BudgetReport)
                    {
                        ApplicationArea = All;
                        Caption = 'Budget Report';
                        ToolTip = 'Specifies if you want the report to calculate future depreciation and book value. This is valid only if you have selected Depreciation and Book Value for Amount Field 1, 2 or 3.';
                    }
                    field("Ausgabe in Excel"; ExcelOutPut)
                    {
                        ApplicationArea = All;
                        Caption = 'Output in Excel';
                        ToolTip = 'A check mark in this field indicates that the report contents are transferred to an Excelsheet.';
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
                FASetup.Get();
                DeprBookCode := FASetup."Default Depr. Book";
            end;

            SetEnableSubGroupTotals(GroupTotals = GroupTotals::"FA Class");
        end;
    }

    labels
    {
        PageCaption = 'Page: {0} of {1}';
        TotalCaption = 'Total';
        APCCaption = 'Acquisition Costs';
        DeprCaption = 'Depreciations';
        BookValueCaption = 'Remaining Book Values';
        AdditionsCaption = 'Additions';
        DisposalsCaption = 'Disposals';
        ReclassificationsCaption = 'Reclassifications';
        DepreciationStartingDateCaption = 'Depreciation Starting Date';
        NoofDepreciationYearsCaption = 'No. of Depreciation Years';
        AcquisitionDateCaption = 'Acquisition Date';
    }

    trigger OnInitReport()
    var
        OPPLicInfo: Codeunit "OPP License Information";
    begin
        if not OPPLicInfo.IsFALicensed() then
            OPPLicInfo.NotLicensedError(5483210);
        OPPFASetup.Get();
        UseSectionLining := OPPFASetup."Use Section Lining";
        InteractiveMode := true;
    end;

    trigger OnPostReport()
    begin
        if ExcelOutPut then
            OPPTriggerMgt.CreateAndOpenExcel(TempExcelBuffer, Text1140000);
    end;

    trigger OnPreReport()
    begin
        NumberOfTypes := 6;
        DeprBook.Get(DeprBookCode);
        if (GroupTotals = GroupTotals::"FA Posting Group") or (SubGroupTotals = SubGroupTotals::"FA Posting Group") then
            FAGenReport.SetFAPostingGroup("Fixed Asset", DeprBook.Code);
        FAGenReport.AppendFAPostingFilter("Fixed Asset", GlobalStartingDate, GlobalEndingDate);
        FAFilter := "Fixed Asset".GetFilters;
        MainHeadLineText := Text1140000;
        if BudgetReport then
            MainHeadLineText := StrSubStNo(Perc2Txt, MainHeadLineText, Text1140001);
        DeprBookText := StrSubStNo(Perc3Txt, DeprBook.TableCaption, ':', DeprBookCode);
        MakeGroupTotalText();
        FAGenReport.ValidateDates(GlobalStartingDate, GlobalEndingDate);
        MakeDateText();
        if PrintDetails then begin
            FANo := FALedgerEntry.FieldCaption("FA No.");
            FADescription := "Fixed Asset".FieldCaption(Description);
        end;
        Period1 := Period1::"Before Starting Date";
        Period2 := Period2::"Net Change";

        case GroupTotals of
            GroupTotals::"FA Class":
                case SubGroupTotals of
                    SubGroupTotals::"FA Subclass":
                        begin
                            GroupFieldIndex := 1;
                            SubGroupFieldIndex := 2;
                        end;
                    SubGroupTotals::"FA Posting Group":
                        begin
                            GroupFieldIndex := 1;
                            SubGroupFieldIndex := 7;
                        end;
                    else begin
                        GroupFieldIndex := 1;
                        SubGroupFieldIndex := 0;
                    end;
                end;
            GroupTotals::"FA Subclass":
                begin
                    GroupFieldIndex := 2;
                    SubGroupFieldIndex := 0;
                end;
            GroupTotals::"FA Location":
                begin
                    GroupFieldIndex := 3;
                    SubGroupFieldIndex := 0;
                end;
            GroupTotals::"Main Asset":
                begin
                    GroupFieldIndex := 4;
                    SubGroupFieldIndex := 0;
                end;
            GroupTotals::"Global Dimension 1":
                begin
                    GroupFieldIndex := 5;
                    SubGroupFieldIndex := 0;
                end;
            GroupTotals::"Global Dimension 2":
                begin
                    GroupFieldIndex := 6;
                    SubGroupFieldIndex := 0;
                end;
            GroupTotals::"FA Posting Group":
                begin
                    GroupFieldIndex := 7;
                    SubGroupFieldIndex := 0;
                end;
        end;
    end;

    var
        DeprBook: Record "Depreciation Book";
        TempExcelBuffer: Record "Excel Buffer" temporary;
        FADeprBook: Record "FA Depreciation Book";
        FALedgerEntry: Record "FA Ledger Entry";
        FAPostingTypeSetup: Record "FA Posting Type Setup";
        FASetup: Record "FA Setup";
        FA: Record "Fixed Asset";
        OPPFASetup: Record "OPP FA Setup";
        BudgetDepreciation: Codeunit "Budget Depreciation";
        FAGenReport: Codeunit "FA General Report";
        OPPFATools: Codeunit "OPP FA Tools";
        OPPTriggerMgt: Codeunit "OPP Trigger Management";
        RecRef: RecordRef;
        BudgetReport: Boolean;
        EnableSubGroupTotals: Boolean;
        ExcelOutPut: Boolean;
        FirstFA: Boolean;
        InteractiveMode: Boolean;
        PrintDetails: Boolean;
        PrintFADates: Boolean;
        UseSectionLining: Boolean;
        DeprBookCode: Code[10];
        GroupCodeCode: Code[30];
        SubGroupCodeCode: Code[30];
        DisposalDate: Date;
        GlobalEndingDate: Date;
        GlobalStartingDate: Date;
        BeforeAmount: Decimal;
        BookValueAtEndingDate: Decimal;
        BookValueAtStartingDate: Decimal;
        DisposalAmounts: array[6] of Decimal;
        EndingAmount: Decimal;
        GroupDisposalAmounts: array[6] of Decimal;
        GroupNetChangeAmounts: array[6] of Decimal;
        GroupReclassAmount: Decimal;
        GroupStartAmounts: array[6] of Decimal;
        NetChangeAmounts: array[6] of Decimal;
        ReclassAmount, ReclassAmount2 : Decimal;
        StartAmounts: array[6] of Decimal;
        TotalAmt: array[11] of Decimal;
        TotalDisposalAmounts: array[6] of Decimal;
        TotalEndingAmounts: array[6] of Decimal;
        TotalNetChangeAmounts: array[6] of Decimal;
        TotalReclassAmount: Decimal;
        TotalStartAmounts: array[6] of Decimal;
        Counter: Integer;
        FirstGroupRow: Integer;
        FirstSubGroupRow: Integer;
        GlobalPostingType: Integer;
        GroupFieldIndex: Integer;
        NumberOfTypes: Integer;
        SubGroupFieldIndex: Integer;
        Perc1Txt: Label '%1', locked = true;
        Perc2Txt: Label '%1 %2', locked = true;
        Perc3Txt: Label '%1%2 %3', locked = true;
        SubGroupTotalLbl: Label 'Sub Total';
        Text001: Label ' (%1)', locked = true;
        Text003: Label ' (%1 %2)', locked = true;
        Text1140000: Label 'Fixed Asset - Book Value 03';
        Text1140001: Label '( B u d g e t  R e p o r t )';
        Text1140002: Label 'Total';
        Text1140007: Label '%1 has been modified in fixed asset %2';
        GroupTotals: Option " ","FA Class","FA Subclass","FA Location","Main Asset","Global Dimension 1","Global Dimension 2","FA Posting Group";
        SubGroupTotals: Option " ","FA Subclass","FA Posting Group";
        Period1: Option "Before Starting Date","Net Change","at Ending Date";
        Period2: Option "Before Starting Date","Net Change","at Ending Date";
        ShowCompany: Option Companyname,Displayname;
        FADescription: Text;
        FAFilter: Text;
        FANo: Text;
        GroupCodeExcel: array[2] of Text;
        GroupCodeName: Text;
        GroupHeadLine: Text;
        GroupHeadLineName: Text;
        ScrappedText: Text;
        SubGroupCodeExcel: array[2] of Text;
        SubGroupCodeName: Text;
        SubGroupHeadLineName: Text;
        URL_FA: Text;
        EndText: Text[30];
        StartText: Text[30];
        DeprBookText: Text[50];
        SubGroupHeadLine: Text[50];
        MainHeadLineText: Text[100];

    local procedure AddPostingType(PostingType: Option "Write-Down",Appreciation,"Custom 1","Custom 2")
    var
        i: Integer;
        j: Integer;
    begin
        i := PostingType + 3;
        case PostingType of
            PostingType::"Write-Down":
                FAPostingTypeSetup.Get(DeprBookCode, FAPostingTypeSetup."FA Posting Type"::"Write-Down");
            PostingType::Appreciation:
                FAPostingTypeSetup.Get(DeprBookCode, FAPostingTypeSetup."FA Posting Type"::Appreciation);
            PostingType::"Custom 1":
                FAPostingTypeSetup.Get(DeprBookCode, FAPostingTypeSetup."FA Posting Type"::"Custom 1");
            PostingType::"Custom 2":
                FAPostingTypeSetup.Get(DeprBookCode, FAPostingTypeSetup."FA Posting Type"::"Custom 2");
        end;
        if FAPostingTypeSetup."Depreciation Type" then
            j := 2
        else
            if FAPostingTypeSetup."Acquisition Type" then
                j := 1;
        if j > 0 then begin
            StartAmounts[j] := StartAmounts[j] + StartAmounts[i];
            StartAmounts[i] := 0;
            NetChangeAmounts[j] := NetChangeAmounts[j] + NetChangeAmounts[i];
            NetChangeAmounts[i] := 0;
            DisposalAmounts[j] := DisposalAmounts[j] + DisposalAmounts[i];
            DisposalAmounts[i] := 0;
        end;
    end;

    local procedure GetPeriodDisposal(): Boolean
    begin
        if DisposalDate > 0D then
            if (GlobalEndingDate = 0D) or (DisposalDate <= GlobalEndingDate) then
                exit(true);
        exit(false);
    end;

    local procedure MakeGroupTotalText()
    var
        GroupText: Text;
    begin
        case SubGroupTotals of
            SubGroupTotals::"FA Subclass":
                SubGroupCodeName := Format("Fixed Asset".FieldCaption("FA Subclass Code"));
            SubGroupTotals::"FA Posting Group":
                SubGroupCodeName := Format("Fixed Asset".FieldCaption("FA Posting Group"));
        end;
        SubGroupCodeCode := CopyStr(SubGroupCodeName, 1, MaxStrLen(GroupCodeCode));
        OPPFATools.MakeGroupCodeName(GroupTotals, GroupCodeName, GroupText);
        GroupCodeCode := CopyStr(GroupText, 1, MaxStrLen(GroupCodeCode));
        if SubGroupCodeName <> '' then
            GroupCodeName := CopyStr(GroupCodeName + '/' + SubGroupCodeName, 1, MaxStrLen(GroupCodeName));
    end;

    local procedure MakeDateText()
    begin
        StartText := StrSubStNo(Perc1Txt, GlobalStartingDate - 1);
        EndText := StrSubStNo(Perc1Txt, GlobalEndingDate);
    end;

    local procedure MakeGroupHeadLine()
    var
        FA_Class_l: Record "FA Class";
        FA_Posting_Group_l: Record "FA Posting Group";
        FA_Subclass_l: Record "FA Subclass";
        GLAccount: Record "G/L Account";
        j: Integer;
    begin
        for j := 1 to NumberOfTypes do begin
            GroupStartAmounts[j] := 0;
            GroupNetChangeAmounts[j] := 0;
            GroupDisposalAmounts[j] := 0;
        end;
        GroupReclassAmount := 0;
        case GroupTotals of
            GroupTotals::"FA Class":
                begin
                    GroupHeadLine := Format("Fixed Asset"."FA Class Code");
                    if FA_Class_l.Get("Fixed Asset"."FA Class Code") then
                        GroupHeadLineName := StrSubStNo(Text001, FA_Class_l.Name);
                end;
            GroupTotals::"FA Subclass":
                begin
                    GroupHeadLine := Format("Fixed Asset"."FA Subclass Code");
                    if FA_Subclass_l.Get("Fixed Asset"."FA Subclass Code") then
                        GroupHeadLineName := StrSubStNo(Text001, FA_Subclass_l.Name);
                end;
            GroupTotals::"FA Location":
                GroupHeadLine := Format("Fixed Asset"."FA Location Code");
            GroupTotals::"Main Asset":
                begin
                    FA."Main Asset/Component" := FA."Main Asset/Component"::"Main Asset";
                    GroupHeadLine :=
                      Format(StrSubStNo(Perc2Txt, Format(FA."Main Asset/Component"), "Fixed Asset"."Component of Main Asset"));
                    if "Fixed Asset"."Component of Main Asset" = '' then
                        GroupHeadLine := Format(StrSubStNo(Perc2Txt, GroupHeadLine, '*****'));
                end;
            GroupTotals::"Global Dimension 1":
                GroupHeadLine := Format("Fixed Asset"."Global Dimension 1 Code");
            GroupTotals::"Global Dimension 2":
                GroupHeadLine := Format("Fixed Asset"."Global Dimension 2 Code");
            GroupTotals::"FA Posting Group":
                begin
                    GroupHeadLine := Format("Fixed Asset"."FA Posting Group");
                    if FA_Posting_Group_l.Get("Fixed Asset"."FA Posting Group") then
                        if GLAccount.Get(FA_Posting_Group_l."Acquisition Cost Account") then;
                    GroupHeadLineName := StrSubStNo(Text003, Format(FA_Posting_Group_l."Acquisition Cost Account"), GLAccount.Name);
                end;
        end;

        if GroupHeadLine = '' then
            GroupHeadLine := Format('*****');
    end;

    local procedure MakeSubGroupHeadLine()
    var
        FA_Posting_Group_l: Record "FA Posting Group";
        FA_Subclass_l: Record "FA Subclass";
        GLAccount: Record "G/L Account";
    begin
        SubGroupHeadLineName := '';
        SubGroupHeadLine := '';
        case SubGroupTotals of
            SubGroupTotals::"FA Subclass":
                begin
                    SubGroupHeadLine := Format("Fixed Asset"."FA Subclass Code");
                    if FA_Subclass_l.Get("Fixed Asset"."FA Subclass Code") then
                        if UpperCase(FA_Subclass_l.Name) <> "Fixed Asset"."FA Subclass Code" then
                            SubGroupHeadLineName := StrSubStNo(Text001, FA_Subclass_l.Name);
                end;
            SubGroupTotals::"FA Posting Group":
                begin
                    SubGroupHeadLine := Format("Fixed Asset"."FA Posting Group");
                    if FA_Posting_Group_l.Get("Fixed Asset"."FA Posting Group") then
                        if GLAccount.Get(FA_Posting_Group_l."Acquisition Cost Account") then;
                    SubGroupHeadLineName := StrSubStNo(Text003, Format(FA_Posting_Group_l."Acquisition Cost Account"), GLAccount.Name);
                end;
        end;

        if SubGroupFieldIndex <> 0 then
            if SubGroupHeadLine = '' then
                SubGroupHeadLine := Format('*****');
    end;

    local procedure UpdateTotals()
    var
        j: Integer;
    begin
        for j := 1 to NumberOfTypes do begin
            GroupStartAmounts[j] := GroupStartAmounts[j] + StartAmounts[j];
            GroupNetChangeAmounts[j] := GroupNetChangeAmounts[j] + NetChangeAmounts[j];
            GroupDisposalAmounts[j] := GroupDisposalAmounts[j] + DisposalAmounts[j];
            TotalStartAmounts[j] := TotalStartAmounts[j] + StartAmounts[j];
            TotalNetChangeAmounts[j] := TotalNetChangeAmounts[j] + NetChangeAmounts[j];
            TotalDisposalAmounts[j] := TotalDisposalAmounts[j] + DisposalAmounts[j];
        end;
        GroupReclassAmount := GroupReclassAmount + ReclassAmount;
        TotalReclassAmount := TotalReclassAmount + ReclassAmount;
    end;

    local procedure CreateGroupTotals()
    var
        j: Integer;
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

    local procedure GetStartingDate(StartDate: Date): Date
    begin
        if StartDate <= 00000101D then
            exit(0D);

        exit(StartDate - 1);
    end;

    local procedure SetEnableSubGroupTotals(Enable: Boolean)
    begin
        if Enable then
            EnableSubGroupTotals := true
        else begin
            EnableSubGroupTotals := false;
            SubGroupTotals := SubGroupTotals::" ";
        end;
    end;

    local procedure MakeExcelInfo(CreateOption: Option BookHeader,TableHeader,DetailLine,SubGroupTotal,GroupTotal,EndValues)
    var
        CurrRow: Integer;
        AdditionTxt: Label 'Addition';
        CompanyTxt: Label 'Company Name';
        DateTxt: Label 'Date';
        DeprTxt: Label 'Depreciations';
        DisposalTxt: Label 'Disposal';
        ExcFormatTxt: Label '#.##0,00', locked = true;
        ReclasTxt: Label 'Reclassification';
        RemBookValueTxt: Label 'Remaining Book Value';
        ReportNameTxt: Label 'Report Name';
        ReportNoTxt: Label 'Report No.';
        SumTxt: Label '=TEXT(SUM(%1%2:%1%3),"%4")', locked = true;
        TotalTxt: Label 'Total';
        UserIdTxt: Label 'User ID';
        Variant: Variant;
    begin
        case CreateOption of
            CreateOption::BookHeader:
                begin
                    TempExcelBuffer.SetUseInfoSheet();
                    TempExcelBuffer.AddInfoColumn(Format(ReportNameTxt), false, true, false, false, '', TempExcelBuffer."Cell Type"::Text);
                    TempExcelBuffer.AddInfoColumn(Format(Text1140000), false, false, false, false, '', TempExcelBuffer."Cell Type"::Text);
                    TempExcelBuffer.NewRow();
                    TempExcelBuffer.AddInfoColumn(Format(CompanyTxt), false, true, false, false, '', TempExcelBuffer."Cell Type"::Text);
                    TempExcelBuffer.AddInfoColumn(CompanyName, false, false, false, false, '', TempExcelBuffer."Cell Type"::Text);
                    TempExcelBuffer.NewRow();
                    TempExcelBuffer.AddInfoColumn(Format(ReportNoTxt), false, true, false, false, '', TempExcelBuffer."Cell Type"::Text);
                    TempExcelBuffer.AddInfoColumn(Format(CurrReport.ObjectId(false)), false, false, false, false, '', TempExcelBuffer."Cell Type"::Number);
                    TempExcelBuffer.NewRow();
                    TempExcelBuffer.AddInfoColumn(Format(UserIdTxt), false, true, false, false, '', TempExcelBuffer."Cell Type"::Text);
                    TempExcelBuffer.AddInfoColumn(UserId, false, false, false, false, '', TempExcelBuffer."Cell Type"::Text);
                    TempExcelBuffer.NewRow();
                    TempExcelBuffer.AddInfoColumn(Format(DateTxt), false, true, false, false, '', TempExcelBuffer."Cell Type"::Text);
                    TempExcelBuffer.AddInfoColumn(Today, false, false, false, false, '', TempExcelBuffer."Cell Type"::Date);
                    TempExcelBuffer.NewRow();
                    TempExcelBuffer.AddInfoColumn(Format(DeprBook.TableCaption), false, true, false, false, '', TempExcelBuffer."Cell Type"::Text);
                    TempExcelBuffer.AddInfoColumn(DeprBookCode, false, false, false, false, '', TempExcelBuffer."Cell Type"::Text);
                    if FAFilter <> '' then begin
                        TempExcelBuffer.NewRow();
                        TempExcelBuffer.AddInfoColumn(Format("Fixed Asset".TableCaption), false, true, false, false, '', TempExcelBuffer."Cell Type"::Text);
                        TempExcelBuffer.AddInfoColumn(FAFilter, false, false, false, false, '', TempExcelBuffer."Cell Type"::Text);
                    end;
                    TempExcelBuffer.ClearNewRow();
                end;
            CreateOption::TableHeader:
                begin
                    TempExcelBuffer.NewRow();
                    OPPTriggerMgt.ExcelBufSetCol(TempExcelBuffer, 2);
                    TempExcelBuffer.AddColumn(FADeprBook.FieldCaption("Acquisition Cost"), false, '', true, false, false, '', TempExcelBuffer."Cell Type"::Text);
                    OPPTriggerMgt.ExcelBufSetCol(TempExcelBuffer, 7);
                    TempExcelBuffer.AddColumn(Format(DeprTxt), false, '', true, false, false, '', TempExcelBuffer."Cell Type"::Text);
                    OPPTriggerMgt.ExcelBufSetCol(TempExcelBuffer, 11);
                    TempExcelBuffer.AddColumn(Format(RemBookValueTxt), false, '', true, false, false, '', TempExcelBuffer."Cell Type"::Text);
                    TempExcelBuffer.NewRow();
                    TempExcelBuffer.AddColumn(FALedgerEntry.FieldCaption("FA No."), false, '', true, false, true, '', TempExcelBuffer."Cell Type"::Text);
                    TempExcelBuffer.AddColumn(FALedgerEntry.FieldCaption(Description), false, '', true, false, true, '', TempExcelBuffer."Cell Type"::Text);
                    TempExcelBuffer.AddColumn(GlobalStartingDate, false, '', true, false, true, '', TempExcelBuffer."Cell Type"::Date);
                    TempExcelBuffer.AddColumn(Format(AdditionTxt), false, '', true, false, true, '', TempExcelBuffer."Cell Type"::Text);
                    TempExcelBuffer.AddColumn(Format(DisposalTxt), false, '', true, false, true, '', TempExcelBuffer."Cell Type"::Text);
                    TempExcelBuffer.AddColumn(Format(ReclasTxt), false, '', true, false, true, '', TempExcelBuffer."Cell Type"::Text);
                    TempExcelBuffer.AddColumn(GlobalEndingDate, false, '', true, false, true, '', TempExcelBuffer."Cell Type"::Date);
                    TempExcelBuffer.AddColumn(GlobalStartingDate, false, '', true, false, true, '', TempExcelBuffer."Cell Type"::Date);
                    TempExcelBuffer.AddColumn(Format(AdditionTxt), false, '', true, false, true, '', TempExcelBuffer."Cell Type"::Text);
                    TempExcelBuffer.AddColumn(Format(DisposalTxt), false, '', true, false, true, '', TempExcelBuffer."Cell Type"::Text);
                    TempExcelBuffer.AddColumn(GlobalEndingDate, false, '', true, false, true, '', TempExcelBuffer."Cell Type"::Date);
                    TempExcelBuffer.AddColumn(GlobalStartingDate, false, '', true, false, true, '', TempExcelBuffer."Cell Type"::Date);
                    TempExcelBuffer.AddColumn(GlobalEndingDate, false, '', true, false, true, '', TempExcelBuffer."Cell Type"::Date);
                    if GroupFieldIndex <> 0 then
                        TempExcelBuffer.AddColumn(Format(GroupCodeCode), false, '', true, false, true, '', TempExcelBuffer."Cell Type"::Text);
                    if SubGroupFieldIndex <> 0 then
                        TempExcelBuffer.AddColumn(Format(SubGroupCodeCode), false, '', true, false, true, '', TempExcelBuffer."Cell Type"::Text);
                end;
            CreateOption::DetailLine:
                begin
                    TempExcelBuffer.NewRow();
                    TempExcelBuffer.AddColumn("Fixed Asset"."No.", false, '', false, false, false, '', TempExcelBuffer."Cell Type"::Text);
                    TempExcelBuffer.AddColumn("Fixed Asset".Description, false, '', false, false, false, '', TempExcelBuffer."Cell Type"::Text);

                    TempExcelBuffer.AddColumn(StartAmounts[1], false, '', false, false, false, '#,##0.00', TempExcelBuffer."Cell Type"::Number);
                    TempExcelBuffer.AddColumn((NetChangeAmounts[1] - ReclassAmount), false, '', false, false, false, '#,##0.00', TempExcelBuffer."Cell Type"::Number);
                    TempExcelBuffer.AddColumn(DisposalAmounts[1], false, '', false, false, false, '#,##0.00', TempExcelBuffer."Cell Type"::Number);
                    TempExcelBuffer.AddColumn(ReclassAmount, false, '', false, false, false, '#,##0.00', TempExcelBuffer."Cell Type"::Number);
                    TempExcelBuffer.AddColumn(TotalEndingAmounts[1], false, '', false, false, false, '#,##0.00', TempExcelBuffer."Cell Type"::Number);
                    TotalAmt[1] += StartAmounts[1];
                    TotalAmt[2] += (NetChangeAmounts[1] - ReclassAmount);
                    TotalAmt[3] += DisposalAmounts[1];
                    TotalAmt[4] += ReclassAmount;
                    TotalAmt[5] += TotalEndingAmounts[1];

                    TempExcelBuffer.AddColumn(StartAmounts[2], false, '', false, false, false, '#,##0.00', TempExcelBuffer."Cell Type"::Number);
                    TempExcelBuffer.AddColumn(NetChangeAmounts[2], false, '', false, false, false, '#,##0.00', TempExcelBuffer."Cell Type"::Number);
                    TempExcelBuffer.AddColumn(DisposalAmounts[2], false, '', false, false, false, '#,##0.00', TempExcelBuffer."Cell Type"::Number);
                    TempExcelBuffer.AddColumn(TotalEndingAmounts[2], false, '', false, false, false, '#,##0.00', TempExcelBuffer."Cell Type"::Number);
                    TotalAmt[6] += StartAmounts[2];
                    TotalAmt[7] += NetChangeAmounts[2];
                    TotalAmt[8] += DisposalAmounts[2];
                    TotalAmt[9] += TotalEndingAmounts[2];

                    TempExcelBuffer.AddColumn(BookValueAtStartingDate, false, '', false, false, false, '#,##0.00', TempExcelBuffer."Cell Type"::Number);
                    TempExcelBuffer.AddColumn(BookValueAtEndingDate, false, '', false, false, false, '#,##0.00', TempExcelBuffer."Cell Type"::Number);
                    TotalAmt[10] += BookValueAtStartingDate;
                    TotalAmt[11] += BookValueAtEndingDate;
                    if GroupCodeCode <> '' then
                        TempExcelBuffer.AddColumn(Format(GroupHeadLine), false, '', false, false, false, '', TempExcelBuffer."Cell Type"::Text);
                    if SubGroupCodeCode <> '' then
                        TempExcelBuffer.AddColumn(Format(SubGroupHeadLine), false, '', false, false, false, '', TempExcelBuffer."Cell Type"::Text);
                end;
            CreateOption::SubGroupTotal:
                begin
                    if FirstSubGroupRow = 0 then
                        FirstSubGroupRow := 3;
                    TempExcelBuffer.NewRow();
                    TempExcelBuffer.AddColumn(SubGroupTotalLbl + ': ' + SubGroupCodeExcel[1] + SubGroupCodeExcel[2], false, '', true, true, false, '', TempExcelBuffer."Cell Type"::Text);
                    OPPTriggerMgt.ExcelBufSetCol(TempExcelBuffer, 2);
                    TempExcelBuffer.UTgetGlobalValue('CurrentRow', Variant);
                    CurrRow := Variant;
                    TempExcelBuffer.AddColumn(Format(StrSubStNo(SumTxt, 'C', FirstSubGroupRow, CurrRow - 1, ExcFormatTxt)), true, '', true, true, false, '#,##0.00', TempExcelBuffer."Cell Type"::Text);
                    TempExcelBuffer.AddColumn(Format(StrSubStNo(SumTxt, 'D', FirstSubGroupRow, CurrRow - 1, ExcFormatTxt)), true, '', true, true, false, '#,##0.00', TempExcelBuffer."Cell Type"::Text);
                    TempExcelBuffer.AddColumn(Format(StrSubStNo(SumTxt, 'E', FirstSubGroupRow, CurrRow - 1, ExcFormatTxt)), true, '', true, true, false, '#,##0.00', TempExcelBuffer."Cell Type"::Text);
                    TempExcelBuffer.AddColumn(Format(StrSubStNo(SumTxt, 'F', FirstSubGroupRow, CurrRow - 1, ExcFormatTxt)), true, '', true, true, false, '#,##0.00', TempExcelBuffer."Cell Type"::Text);
                    TempExcelBuffer.AddColumn(Format(StrSubStNo(SumTxt, 'G', FirstSubGroupRow, CurrRow - 1, ExcFormatTxt)), true, '', true, true, false, '#,##0.00', TempExcelBuffer."Cell Type"::Text);
                    TempExcelBuffer.AddColumn(Format(StrSubStNo(SumTxt, 'H', FirstSubGroupRow, CurrRow - 1, ExcFormatTxt)), true, '', true, true, false, '#,##0.00', TempExcelBuffer."Cell Type"::Text);
                    TempExcelBuffer.AddColumn(Format(StrSubStNo(SumTxt, 'I', FirstSubGroupRow, CurrRow - 1, ExcFormatTxt)), true, '', true, true, false, '#,##0.00', TempExcelBuffer."Cell Type"::Text);
                    TempExcelBuffer.AddColumn(Format(StrSubStNo(SumTxt, 'J', FirstSubGroupRow, CurrRow - 1, ExcFormatTxt)), true, '', true, true, false, '#,##0.00', TempExcelBuffer."Cell Type"::Text);
                    TempExcelBuffer.AddColumn(Format(StrSubStNo(SumTxt, 'K', FirstSubGroupRow, CurrRow - 1, ExcFormatTxt)), true, '', true, true, false, '#,##0.00', TempExcelBuffer."Cell Type"::Text);
                    TempExcelBuffer.AddColumn(Format(StrSubStNo(SumTxt, 'L', FirstSubGroupRow, CurrRow - 1, ExcFormatTxt)), true, '', true, true, false, '#,##0.00', TempExcelBuffer."Cell Type"::Text);
                    TempExcelBuffer.AddColumn(Format(StrSubStNo(SumTxt, 'M', FirstSubGroupRow, CurrRow - 1, ExcFormatTxt)), true, '', true, true, false, '#,##0.00', TempExcelBuffer."Cell Type"::Text);
                    FirstSubGroupRow := CurrRow + 1;
                end;
            CreateOption::GroupTotal:
                begin
                    if FirstGroupRow = 0 then
                        FirstGroupRow := 3;
                    TempExcelBuffer.NewRow();
                    TempExcelBuffer.AddColumn(GroupCodeExcel[1] + GroupCodeExcel[2], false, '', true, false, false, '', TempExcelBuffer."Cell Type"::Text);
                    OPPTriggerMgt.ExcelBufSetCol(TempExcelBuffer, 2);
                    TempExcelBuffer.UTgetGlobalValue('CurrentRow', Variant);
                    CurrRow := Variant;
                    TempExcelBuffer.AddColumn(Format(StrSubStNo(SumTxt, 'C', FirstGroupRow, CurrRow - 1, ExcFormatTxt)), true, '', true, false, false, '#,##0.00', TempExcelBuffer."Cell Type"::Number);
                    TempExcelBuffer.AddColumn(Format(StrSubStNo(SumTxt, 'D', FirstGroupRow, CurrRow - 1, ExcFormatTxt)), true, '', true, false, false, '#,##0.00', TempExcelBuffer."Cell Type"::Number);
                    TempExcelBuffer.AddColumn(Format(StrSubStNo(SumTxt, 'E', FirstGroupRow, CurrRow - 1, ExcFormatTxt)), true, '', true, false, false, '#,##0.00', TempExcelBuffer."Cell Type"::Number);
                    TempExcelBuffer.AddColumn(Format(StrSubStNo(SumTxt, 'F', FirstGroupRow, CurrRow - 1, ExcFormatTxt)), true, '', true, false, false, '#,##0.00', TempExcelBuffer."Cell Type"::Number);
                    TempExcelBuffer.AddColumn(Format(StrSubStNo(SumTxt, 'G', FirstGroupRow, CurrRow - 1, ExcFormatTxt)), true, '', true, false, false, '#,##0.00', TempExcelBuffer."Cell Type"::Number);
                    TempExcelBuffer.AddColumn(Format(StrSubStNo(SumTxt, 'H', FirstGroupRow, CurrRow - 1, ExcFormatTxt)), true, '', true, false, false, '#,##0.00', TempExcelBuffer."Cell Type"::Number);
                    TempExcelBuffer.AddColumn(Format(StrSubStNo(SumTxt, 'I', FirstGroupRow, CurrRow - 1, ExcFormatTxt)), true, '', true, false, false, '#,##0.00', TempExcelBuffer."Cell Type"::Number);
                    TempExcelBuffer.AddColumn(Format(StrSubStNo(SumTxt, 'J', FirstGroupRow, CurrRow - 1, ExcFormatTxt)), true, '', true, false, false, '#,##0.00', TempExcelBuffer."Cell Type"::Number);
                    TempExcelBuffer.AddColumn(Format(StrSubStNo(SumTxt, 'K', FirstGroupRow, CurrRow - 1, ExcFormatTxt)), true, '', true, false, false, '#,##0.00', TempExcelBuffer."Cell Type"::Number);
                    TempExcelBuffer.AddColumn(Format(StrSubStNo(SumTxt, 'L', FirstGroupRow, CurrRow - 1, ExcFormatTxt)), true, '', true, false, false, '#,##0.00', TempExcelBuffer."Cell Type"::Number);
                    TempExcelBuffer.AddColumn(Format(StrSubStNo(SumTxt, 'M', FirstGroupRow, CurrRow - 1, ExcFormatTxt)), true, '', true, false, false, '#,##0.00', TempExcelBuffer."Cell Type"::Number);
                    FirstGroupRow := CurrRow + 1;
                    FirstSubGroupRow := CurrRow + 1;
                end;
            CreateOption::EndValues:
                begin
                    TempExcelBuffer.NewRow();
                    TempExcelBuffer.AddColumn(Format(TotalTxt), false, '', true, false, false, '', TempExcelBuffer."Cell Type"::Text);
                    OPPTriggerMgt.ExcelBufSetCol(TempExcelBuffer, 2);
                    TempExcelBuffer.AddColumn(TotalAmt[1], false, '', true, false, false, '#,##0.00', TempExcelBuffer."Cell Type"::Number);
                    TempExcelBuffer.AddColumn(TotalAmt[2], false, '', true, false, false, '#,##0.00', TempExcelBuffer."Cell Type"::Number);
                    TempExcelBuffer.AddColumn(TotalAmt[3], false, '', true, false, false, '#,##0.00', TempExcelBuffer."Cell Type"::Number);
                    TempExcelBuffer.AddColumn(TotalAmt[4], false, '', true, false, false, '#,##0.00', TempExcelBuffer."Cell Type"::Number);
                    TempExcelBuffer.AddColumn(TotalAmt[5], false, '', true, false, false, '#,##0.00', TempExcelBuffer."Cell Type"::Number);
                    TempExcelBuffer.AddColumn(TotalAmt[6], false, '', true, false, false, '#,##0.00', TempExcelBuffer."Cell Type"::Number);
                    TempExcelBuffer.AddColumn(TotalAmt[7], false, '', true, false, false, '#,##0.00', TempExcelBuffer."Cell Type"::Number);
                    TempExcelBuffer.AddColumn(TotalAmt[8], false, '', true, false, false, '#,##0.00', TempExcelBuffer."Cell Type"::Number);
                    TempExcelBuffer.AddColumn(TotalAmt[9], false, '', true, false, false, '#,##0.00', TempExcelBuffer."Cell Type"::Number);
                    TempExcelBuffer.AddColumn(TotalAmt[10], false, '', true, false, false, '#,##0.00', TempExcelBuffer."Cell Type"::Number);
                    TempExcelBuffer.AddColumn(TotalAmt[11], false, '', true, false, false, '#,##0.00', TempExcelBuffer."Cell Type"::Number);
                end;
        end;
    end;
}
