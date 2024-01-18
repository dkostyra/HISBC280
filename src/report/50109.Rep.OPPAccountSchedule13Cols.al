report 50109 "OPP Account Schedule 13 Cols"
{
    // -----------------------------------------------------
    // (c) gbedv, OPplus, All rights reserved
    // 
    // No.  Date       changed
    // -----------------------------------------------------
    // TAX  01.11.08   Balance and Taxes
    //                 - Object created
    //      19.09.09   - Iteration of dimensions
    // -----------------------------------------------------
    DefaultLayout = RDLC;
    RDLCLayout = './src/layout/OPPAccountSchedule13Cols.rdlc';

    ApplicationArea = All;
    Caption = 'Ext. Account Schedule 13 Columns';
    UsageCategory = ReportsAndAnalysis;

    dataset
    {
        dataitem(SingleRowData; "Integer")
        {
            DataItemTableView = SORTING(Number) WHERE(Number = CONST(1));
            column(AccSchedName; AccSchedName)
            {
            }
            column(UseSectionLining; UseSectionLining)
            {
            }
            column(ColumnLayoutName; ColumnLayoutName)
            {
            }
            column(CompanyNames; CompanyNames)
            {
            }
            column(FiscalStartDate; FiscalStartDate)
            {
            }
            column(PeriodText; PeriodText)
            {
            }
            column(Description_AccScheduleName; AccScheduleName.Description)
            {
            }
            column(Code_AnalysisView; AnalysisView.Code)
            {
            }
            column(Name_AnalysisView; AnalysisView.Name)
            {
            }
            column(HeaderText; HeaderText)
            {
            }
            column(Filters_AccScheduleLine; AccScheduleLine3.TableCaption + ': ' + AccSchedLineFilter)
            {
            }
            column(AccSchedLineHeader1; Header[1])
            {
            }
            column(AccSchedLineHeader2; Header[2])
            {
            }
            column(AccSchedLineHeader3; Header[3])
            {
            }
            column(AccSchedLineHeader4; Header[4])
            {
            }
            column(AccSchedLineHeader5; Header[5])
            {
            }
            column(AccSchedLineHeader6; Header[6])
            {
            }
            column(AccSchedLineHeader7; Header[7])
            {
            }
            column(AccSchedLineHeader8; Header[8])
            {
            }
            column(AccSchedLineHeader9; Header[9])
            {
            }
            column(AccSchedLineHeader10; Header[10])
            {
            }
            column(AccSchedLineHeader11; Header[11])
            {
            }
            column(AccSchedLineHeader12; Header[12])
            {
            }
            column(AccSchedLineHeader13; Header[13])
            {
            }
            column(AccSchedLineHasRounding; HasRounding)
            {
            }
            column(AccSchedLineRoundingHeader1; RoundingHeader[1])
            {
                AutoCalcField = false;
            }
            column(AccSchedLineRoundingHeader2; RoundingHeader[2])
            {
                AutoCalcField = false;
            }
            column(AccSchedLineRoundingHeader3; RoundingHeader[3])
            {
                AutoCalcField = false;
            }
            column(AccSchedLineRoundingHeader4; RoundingHeader[4])
            {
                AutoCalcField = false;
            }
            column(AccSchedLineRoundingHeader5; RoundingHeader[5])
            {
                AutoCalcField = false;
            }
            column(AccSchedLineRoundingHeader6; RoundingHeader[6])
            {
                AutoCalcField = false;
            }
            column(AccSchedLineRoundingHeader7; RoundingHeader[7])
            {
                AutoCalcField = false;
            }
            column(AccSchedLineRoundingHeader8; RoundingHeader[8])
            {
                AutoCalcField = false;
            }
            column(AccSchedLineRoundingHeader9; RoundingHeader[9])
            {
                AutoCalcField = false;
            }
            column(AccSchedLineRoundingHeader10; RoundingHeader[10])
            {
                AutoCalcField = false;
            }
            column(AccSchedLineRoundingHeader11; RoundingHeader[11])
            {
                AutoCalcField = false;
            }
            column(AccSchedLineRoundingHeader12; RoundingHeader[12])
            {
                AutoCalcField = false;
            }
            column(AccSchedLineRoundingHeader13; RoundingHeader[13])
            {
                AutoCalcField = false;
            }

            trigger OnAfterGetRecord()
            begin

                // AccScheduleName
                if UseAmtsInAddCurr then
                    HeaderText := StrSubstNo(Text003, GLSetup."Additional Reporting Currency")
                else
                    if GLSetup."LCY Code" <> '' then
                        HeaderText := StrSubstNo(Text003, GLSetup."LCY Code")
                    else
                        HeaderText := '';

                // Header OnPreData
                if not Initialized then begin
                    InitAccSched;
                    Initialized := true;
                end;

                DimensionMgt.ResolveDimValueFilter(Dim1Filter, AnalysisView."Dimension 1 Code");
                DimensionMgt.ResolveDimValueFilter(Dim2Filter, AnalysisView."Dimension 2 Code");
                DimensionMgt.ResolveDimValueFilter(Dim3Filter, AnalysisView."Dimension 3 Code");
                DimensionMgt.ResolveDimValueFilter(Dim4Filter, AnalysisView."Dimension 4 Code");

                // AccountScheduleLine2
                AccountScheduleLine2.SetFilter("Date Filter", DateFilter);
                AccountScheduleLine2.SetFilter("G/L Budget Filter", BudgetFilter);
                AccountScheduleLine2.SetFilter("Cost Budget Filter", CostBudgetFilter);
                AccountScheduleLine2.SetFilter("Business Unit Filter", BusinessUnitFilter);
                AccountScheduleLine2.SetFilter("Dimension 1 Filter", Dim1Filter);
                AccountScheduleLine2.SetFilter("Dimension 2 Filter", Dim2Filter);
                AccountScheduleLine2.SetFilter("Dimension 3 Filter", Dim3Filter);
                AccountScheduleLine2.SetFilter("Dimension 4 Filter", Dim4Filter);
                AccountScheduleLine2.SetFilter("Cost Center Filter", CostCenterFilter);
                AccountScheduleLine2.SetFilter("Cost Object Filter", CostObjectFilter);
                AccountScheduleLine2.SetFilter("Cash Flow Forecast Filter", CashFlowFilter);
            end;
        }
        dataitem(AccScheduleName; "Acc. Schedule Name")
        {
            DataItemTableView = SORTING(Name);
            dataitem(AccountScheduleLine2; "Acc. Schedule Line")
            {
                DataItemLink = "Schedule Name" = FIELD(Name);
                DataItemTableView = SORTING("Schedule Name", "Line No.");

                trigger OnPreDataItem()
                begin
                    SetFilter("Date Filter", DateFilter);
                    SetFilter("G/L Budget Filter", BudgetFilter);
                    SetFilter("Cost Budget Filter", CostBudgetFilter);
                    SetFilter("Business Unit Filter", BusinessUnitFilter);
                    SetFilter("Dimension 1 Filter", Dim1Filter);
                    SetFilter("Dimension 2 Filter", Dim2Filter);
                    SetFilter("Dimension 3 Filter", Dim3Filter);
                    SetFilter("Dimension 4 Filter", Dim4Filter);
                    SetFilter("Cost Center Filter", CostCenterFilter);
                    SetFilter("Cost Object Filter", CostObjectFilter);
                    SetFilter("Cash Flow Forecast Filter", CashFlowFilter);
                    NoLoop := false;
                    if not DimFilter1 and not DimFilter2 and not DimFilter3 and not DimFilter4 then
                        NoLoop := true;

                    CurrReport.Break;
                end;
            }
            dataitem("Dimension Value"; "Dimension Value")
            {
                DataItemTableView = SORTING("Dimension Code", Code);

                trigger OnAfterGetRecord()
                begin
                    if NoLoop then begin
                        SetRange(Code);
                        NoOfHits := NoOfHits + 1;
                        if NoOfHits > 1 then
                            CurrReport.Break;
                    end;
                end;

                trigger OnPreDataItem()
                begin
                    if not NoLoop then begin
                        Clear(RoundingHeader);
                        Clear(ColumnValuesAsText);
                        Clear(ColumnValuesDisplayed);
                        Clear(Header);
                        if AccScheduleName."Analysis View Name" = '' then begin
                            if DimFilter1 then begin
                                "Dimension Value".SetRange("Dimension Code", GLSetup."Shortcut Dimension 1 Code");
                                DimGroup.Get(GLSetup."Shortcut Dimension 1 Code");
                                if AccountScheduleLine2.GetFilter("Dimension 1 Filter") <> '' then
                                    AccountScheduleLine2.CopyFilter("Dimension 1 Filter", "Dimension Value".Code);
                            end;
                            if DimFilter2 then begin
                                "Dimension Value".SetRange("Dimension Code", GLSetup."Shortcut Dimension 2 Code");
                                DimGroup.Get(GLSetup."Shortcut Dimension 2 Code");
                                if AccountScheduleLine2.GetFilter("Dimension 2 Filter") <> '' then
                                    AccountScheduleLine2.CopyFilter("Dimension 2 Filter", "Dimension Value".Code);
                            end;
                        end else begin
                            if DimFilter1 then begin
                                "Dimension Value".SetRange("Dimension Code", AnalysisView."Dimension 1 Code");
                                DimGroup.Get(AnalysisView."Dimension 1 Code");
                                if AccountScheduleLine2.GetFilter("Dimension 1 Filter") <> '' then
                                    AccountScheduleLine2.CopyFilter("Dimension 1 Filter", "Dimension Value".Code);
                            end;
                            if DimFilter2 then begin
                                "Dimension Value".SetRange("Dimension Code", AnalysisView."Dimension 2 Code");
                                DimGroup.Get(AnalysisView."Dimension 2 Code");
                                if AccountScheduleLine2.GetFilter("Dimension 2 Filter") <> '' then
                                    AccountScheduleLine2.CopyFilter("Dimension 2 Filter", "Dimension Value".Code);
                            end;
                            if DimFilter3 then begin
                                "Dimension Value".SetRange("Dimension Code", AnalysisView."Dimension 3 Code");
                                DimGroup.Get(AnalysisView."Dimension 3 Code");
                                if AccountScheduleLine2.GetFilter("Dimension 3 Filter") <> '' then
                                    AccountScheduleLine2.CopyFilter("Dimension 3 Filter", "Dimension Value".Code);
                            end;
                            if DimFilter4 then begin
                                "Dimension Value".SetRange("Dimension Code", AnalysisView."Dimension 4 Code");
                                DimGroup.Get(AnalysisView."Dimension 4 Code");
                                if AccountScheduleLine2.GetFilter("Dimension 4 Filter") <> '' then
                                    AccountScheduleLine2.CopyFilter("Dimension 4 Filter", "Dimension Value".Code);
                            end;
                        end;
                    end;
                end;
            }
            dataitem("Integer"; "Integer")
            {
                DataItemTableView = SORTING(Number);
                dataitem(Heading; "Integer")
                {
                    DataItemTableView = SORTING(Number) WHERE(Number = CONST(1));
                    column(PageGroupNo; PageGroupNo)
                    {
                    }
                    column(DimDescrip; DimDescrip)
                    {
                    }
                    column(DimText; DimText)
                    {
                    }
                    column(DimValueCode; "Dimension Value".Code)
                    {
                    }
                    column(DimValueName; "Dimension Value".Name)
                    {
                    }
                    dataitem(AccSchedLineSpec; "Acc. Schedule Line")
                    {
                        DataItemLink = "Schedule Name" = FIELD(Name);
                        DataItemLinkReference = AccScheduleName;
                        DataItemTableView = SORTING("Schedule Name", "Line No.");
                        column(Bold_AccScheduleLine; Bold)
                        {
                            IncludeCaption = true;
                        }
                        column(Italic_AccScheduleLine; Italic)
                        {
                            IncludeCaption = true;
                        }
                        column(Underline_AccScheduleLine; Underline)
                        {
                            IncludeCaption = true;
                        }
                        column(ShowOppositeSign_AccScheduleLine; "Show Opposite Sign")
                        {
                            IncludeCaption = true;
                        }
                        column(NewPage_AccScheduleLine; "New Page")
                        {
                            IncludeCaption = true;
                        }
                        column(Bold_format; Format(Bold))
                        {
                        }
                        column(Italic_format; Format(Italic))
                        {
                        }
                        column(Underline_format; Format(Underline))
                        {
                        }
                        column(ShowOppSign_format; Format("Show Opposite Sign"))
                        {
                        }
                        column(NewPage_format; Format("New Page"))
                        {
                        }
                        column(RowNo_AccSchedLineSpec; "Row No.")
                        {
                            IncludeCaption = true;
                        }
                        column(Description_AccSchedLineSpec; Description)
                        {
                            IncludeCaption = true;
                        }
                        column(TotalingType_AccSchedLineSpec; "Totaling Type")
                        {
                            IncludeCaption = true;
                        }
                        column(Totaling_AccSchedLineSpec; Totaling)
                        {
                            IncludeCaption = true;
                        }
                        column(AmountType_AccSchedLineSpec; "Amount Type")
                        {
                            IncludeCaption = true;
                        }
                        column(RowType_AccSchedLineSpec; "Row Type")
                        {
                            IncludeCaption = true;
                        }
                        column(Show_AccSchedLineSpec; Show)
                        {
                            IncludeCaption = true;
                        }
                        column(Dimension1Totaling_AccSchedLineSpec; "Dimension 1 Totaling")
                        {
                        }
                        column(Dimension1Code_AnalysisView; AnalysisView."Dimension 1 Code")
                        {
                        }
                        column(Dimension2Code_AnalysisView; AnalysisView."Dimension 2 Code")
                        {
                        }
                        column(Dimension2Totaling_AccSchedLineSpec; "Dimension 2 Totaling")
                        {
                        }
                        column(Dimension3Code_AnalysisView; AnalysisView."Dimension 3 Code")
                        {
                        }
                        column(Dimension3Totaling_AccSchedLineSpec; "Dimension 3 Totaling")
                        {
                        }
                        column(Dimension4Code_AnalysisView; AnalysisView."Dimension 4 Code")
                        {
                        }
                        column(Dimension4Totaling_AccSchedLineSpec; "Dimension 4 Totaling")
                        {
                        }
                        column(LineNo_AccSchedLineSpec; "Line No.")
                        {
                        }

                        trigger OnPreDataItem()
                        begin
                            if not ShowAccSchedSetup then
                                CurrReport.Break;

                            NextPageGroupNo += 1;
                        end;
                    }
                    dataitem(AccScheduleLine3; "Acc. Schedule Line")
                    {
                        DataItemLink = "Schedule Name" = FIELD(Name);
                        DataItemLinkReference = AccScheduleName;
                        DataItemTableView = SORTING("Schedule Name", "Line No.");
                        column(NextPageGroupNo_AccScheduleLine3; NextPageGroupNo)
                        {
                        }
                        column(Bold_AccScheduleLine3; Bold_control)
                        {
                        }
                        column(Italic_AccScheduleLine3; Italic_control)
                        {
                        }
                        column(Underline_AccScheduleLine3; Underline_control)
                        {
                        }
                        column(DoubleUnderline_AccScheduleLine3; DoubleUnderline_control)
                        {
                        }
                        column(ShowOppSign_AccScheduleLine3; ShowOppSign_control)
                        {
                        }
                        column(NewPage_AccScheduleLine3; NewPage_control)
                        {
                        }
                        column(Show_AccScheduleLine3; Show_control)
                        {
                        }
                        column(ShowError_AccScheduleLine3; ShowError)
                        {
                        }
                        column(NoOfCols_AccScheduleLine3; NoOfCols_control)
                        {
                        }
                        column(ColumnValuesAsText1_AccScheduleLine3; ColumnValuesAsText[1])
                        {
                            AutoCalcField = false;
                        }
                        column(ColumnValuesAsText2_AccScheduleLine3; ColumnValuesAsText[2])
                        {
                            AutoCalcField = false;
                        }
                        column(ColumnValuesAsText3_AccScheduleLine3; ColumnValuesAsText[3])
                        {
                            AutoCalcField = false;
                        }
                        column(ColumnValuesAsText4_AccScheduleLine3; ColumnValuesAsText[4])
                        {
                            AutoCalcField = false;
                        }
                        column(ColumnValuesAsText5_AccScheduleLine3; ColumnValuesAsText[5])
                        {
                            AutoCalcField = false;
                        }
                        column(ColumnValuesAsText6_AccScheduleLine3; ColumnValuesAsText[6])
                        {
                            AutoCalcField = false;
                        }
                        column(ColumnValuesAsText7_AccScheduleLine3; ColumnValuesAsText[7])
                        {
                            AutoCalcField = false;
                        }
                        column(ColumnValuesAsText8_AccScheduleLine3; ColumnValuesAsText[8])
                        {
                            AutoCalcField = false;
                        }
                        column(ColumnValuesAsText9_AccScheduleLine3; ColumnValuesAsText[9])
                        {
                            AutoCalcField = false;
                        }
                        column(ColumnValuesAsText10_AccScheduleLine3; ColumnValuesAsText[10])
                        {
                            AutoCalcField = false;
                        }
                        column(ColumnValuesAsText11_AccScheduleLine3; ColumnValuesAsText[11])
                        {
                            AutoCalcField = false;
                        }
                        column(ColumnValuesAsText12_AccScheduleLine3; ColumnValuesAsText[12])
                        {
                            AutoCalcField = false;
                        }
                        column(ColumnValuesAsText13_AccScheduleLine3; ColumnValuesAsText[13])
                        {
                            AutoCalcField = false;
                        }
                        column(Description_AccScheduleLine3; Description)
                        {
                        }
                        column(StructureCode_AccScheduleLine3; StructureCode)
                        {
                        }
                        column(LineNo_AccScheduleLine3; "Line No.")
                        {
                        }
                        column(SectionLining_AccScheduleLine3; SectionLining)
                        {
                        }
                        dataitem(DetailedLine; "Integer")
                        {
                            DataItemTableView = SORTING(Number);
                            column(SectionLiningDetail; SectionLiningDetail)
                            {
                            }
                            column(ShowdetailLine; ShowDetailLine)
                            {
                            }
                            column(DetailValuesAsText1; DetailValuesAsText[1])
                            {
                                AutoCalcField = false;
                            }
                            column(DetailValuesAsText2; DetailValuesAsText[2])
                            {
                                AutoCalcField = false;
                            }
                            column(DetailValuesAsText3; DetailValuesAsText[3])
                            {
                                AutoCalcField = false;
                            }
                            column(DetailValuesAsText4; DetailValuesAsText[4])
                            {
                                AutoCalcField = false;
                            }
                            column(DetailValuesAsText5; DetailValuesAsText[5])
                            {
                                AutoCalcField = false;
                            }
                            column(DetailValuesAsText6; DetailValuesAsText[6])
                            {
                                AutoCalcField = false;
                            }
                            column(DetailValuesAsText7; DetailValuesAsText[7])
                            {
                                AutoCalcField = false;
                            }
                            column(DetailValuesAsText8; DetailValuesAsText[8])
                            {
                                AutoCalcField = false;
                            }
                            column(DetailValuesAsText9; DetailValuesAsText[9])
                            {
                                AutoCalcField = false;
                            }
                            column(DetailValuesAsText10; DetailValuesAsText[10])
                            {
                                AutoCalcField = false;
                            }
                            column(DetailValuesAsText11; DetailValuesAsText[11])
                            {
                                AutoCalcField = false;
                            }
                            column(DetailValuesAsText12; DetailValuesAsText[12])
                            {
                                AutoCalcField = false;
                            }
                            column(DetailValuesAsText13; DetailValuesAsText[13])
                            {
                                AutoCalcField = false;
                            }
                            column(PrintName; PrintName)
                            {
                            }
                            column(PrintNo; PrintNo)
                            {
                            }

                            trigger OnAfterGetRecord()
                            var
                                SourceType: Option " ",Customer,Vendor,"Bank Account","Fixed Asset";
                            begin
                                if (Number > 1) and (Number <= ToNumber[1]) and (MaxAccounts[1] <> 0) then
                                    GLAccTemp.Next
                                else
                                    if (Number > ToNumber[1] + 1) and (Number <= ToNumber[2]) and (MaxAccounts[2] <> 0) then
                                        GLAcc2Temp.Next
                                    else
                                        if (Number > ToNumber[2] + 1) and (Number <= ToNumber[3]) and (MaxAccounts[3] <> 0) then
                                            CustTemp.Next
                                        else
                                            if (Number > ToNumber[3] + 1) and (Number <= ToNumber[4]) and (MaxAccounts[4] <> 0) then
                                                VendTemp.Next
                                            else
                                                if (Number > ToNumber[4] + 1) and (Number <= ToNumber[5]) and (MaxAccounts[4] <> 0) then
                                                    BankTemp.Next;

                                for i := 1 to MaxColumnsDisplayed do begin
                                    DetailValuesDisplayed[i] := 0;
                                    DetailValuesAsText[i] := '';
                                end;
                                GLAcc.Get(GLAccTemp."No.");
                                AccScheduleLine := AccScheduleLine3;
                                AccScheduleLine.CopyFilters(AccScheduleLine3);
                                AccScheduleLine."Totaling Type" := AccScheduleLine."Totaling Type"::"Posting Accounts";
                                if AccScheduleLine."OPP Balance Position" in
                                   [AccScheduleLine."OPP Balance Position"::"Assets Group",
                                    AccScheduleLine."OPP Balance Position"::"Liabilities Group"]
                                then
                                    AccScheduleLine."OPP Balance Position" := 0;

                                AccScheduleLine.Totaling := GLAccTemp."No.";
                                AccScheduleLineMax."Line No." := AccScheduleLineMax."Line No." + 1;
                                AccScheduleLine."Line No." := AccScheduleLineMax."Line No.";
                                AccScheduleLine."OPP Line No. Base" := AccScheduleLine3."Line No.";
                                AccScheduleLine.Bold := false;
                                AccScheduleLine.Italic := false;
                                AccScheduleLine.Underline := false;

                                if (Number <= ToNumber[1]) and (MaxAccounts[1] <> 0) then begin
                                    CalcDetailColumns;
                                    PrintNo := GLAccTemp."No.";
                                    PrintName := GLAccTemp.Text1;
                                end else
                                    if (Number <= ToNumber[2]) and (MaxAccounts[2] <> 0) then begin
                                        GLAcc.Get(GLAcc2Temp."No.");
                                        SourceType := SourceType::" ";
                                        CalcSubDetailColumns(SourceType, GLAcc2."No.");
                                        PrintNo := GLAcc2."No.";
                                        PrintName := GLAcc2.Name;
                                    end else
                                        if (Number <= ToNumber[3]) and (MaxAccounts[3] <> 0) then begin
                                            GLAcc.Totaling := AccScheduleLine3.Totaling;
                                            SourceType := SourceType::Customer;
                                            CalcSubDetailColumns(SourceType, CustTemp."No.");
                                            PrintNo := CustTemp."No.";
                                            PrintName := CustTemp.Text1;
                                        end else
                                            if (Number <= ToNumber[4]) and (MaxAccounts[4] <> 0) then begin
                                                GLAcc.Totaling := AccScheduleLine3.Totaling;
                                                SourceType := SourceType::Vendor;
                                                CalcSubDetailColumns(SourceType, VendTemp."No.");
                                                PrintNo := VendTemp."No.";
                                                PrintName := VendTemp.Text1;
                                            end else
                                                if (Number <= ToNumber[5]) and (MaxAccounts[5] <> 0) then begin
                                                    GLAcc.Totaling := AccScheduleLine3.Totaling;
                                                    SourceType := SourceType::"Bank Account";
                                                    CalcSubDetailColumns(SourceType, BankTemp."No.");
                                                    PrintNo := BankTemp."No.";
                                                    PrintName := BankTemp.Text1;
                                                end;

                                ShowDetailLine := true;
                                if SuppressZero then
                                    if (DetailValuesAsText[1] = '') and
                                       (DetailValuesAsText[2] = '') and
                                       (DetailValuesAsText[3] = '') and
                                       (DetailValuesAsText[4] = '') and
                                       (DetailValuesAsText[5] = '') and
                                       (DetailValuesAsText[6] = '') and
                                       (DetailValuesAsText[7] = '') and
                                       (DetailValuesAsText[8] = '') and
                                       (DetailValuesAsText[9] = '') and
                                       (DetailValuesAsText[10] = '') and
                                       (DetailValuesAsText[11] = '') and
                                       (DetailValuesAsText[12] = '') and
                                       (DetailValuesAsText[13] = '')
                                    then
                                        ShowDetailLine := false;

                                if not ShowDetailLine then
                                    CurrReport.Skip
                                else begin
                                    DetailsFound := true;
                                    if UseSectionLining then
                                        SectionLiningDetail := not SectionLiningDetail;
                                end;
                            end;

                            trigger OnPostDataItem()
                            begin
                                if UseSectionLining and DetailsFound then
                                    SectionLining := SectionLiningDetail;
                            end;

                            trigger OnPreDataItem()
                            begin
                                DetailsFound := false;
                                if not Detail then
                                    CurrReport.Break;
                                if UseLineDetail and not AccScheduleLine3."OPP Detailed Export" then
                                    CurrReport.Break;
                                if AccScheduleLine3.Show = AccScheduleLine3.Show::No then
                                    CurrReport.Break;
                                if not GLAccTemp.FindFirst then
                                    CurrReport.Break;
                                SetRange(Number, 1, GLAccTemp.Count);

                                Clear(MaxAccounts);
                                Clear(ToNumber);
                                MaxAccounts[1] := GLAccTemp.Count;
                                ToNumber[1] := GLAccTemp.Count;

                                if AccScheduleLine3."OPP Separate Recv. and Pay." and SystemAccount then begin
                                    OPPAccSchedMgt.GetTempRec(GLAcc2Temp, CustTemp, VendTemp, BankTemp);
                                    MaxAccounts[2] := GLAcc2Temp.Count;
                                    MaxAccounts[3] := CustTemp.Count;
                                    MaxAccounts[4] := VendTemp.Count;
                                    MaxAccounts[5] := BankTemp.Count;
                                    ToNumber[2] := ToNumber[1] + MaxAccounts[2];
                                    ToNumber[3] := ToNumber[2] + MaxAccounts[3];
                                    ToNumber[4] := ToNumber[3] + MaxAccounts[4];
                                    ToNumber[5] := ToNumber[4] + MaxAccounts[5];
                                    SetRange(Number, 1, ToNumber[5]);
                                    if GLAcc2Temp.FindFirst then;
                                    if CustTemp.FindFirst then;
                                    if VendTemp.FindFirst then;
                                    if BankTemp.FindFirst then;
                                end;
                                if UseSectionLining then
                                    SectionLiningDetail := SectionLining;
                            end;
                        }

                        trigger OnAfterGetRecord()
                        begin
                            // gbedv BM -------------------------------------------------- BEGIN
                            for i := 1 to MaxColumnsDisplayed do
                                OriginalValues[i] := 0;
                            GLAccTemp.Reset;
                            GLAcc2Temp.Reset;
                            CustTemp.Reset;
                            VendTemp.Reset;
                            BankTemp.Reset;
                            GLAccTemp.DeleteAll;
                            GLAcc2Temp.DeleteAll;
                            CustTemp.DeleteAll;
                            VendTemp.DeleteAll;
                            BankTemp.DeleteAll;
                            OPPAccSchedMgt.SetTempRec;
                            // gbedv BM -------------------------------------------------- END
                            CalcColumns;
                            Bold_control := Bold;
                            Italic_control := Italic;
                            Show_control := Show;
                            case Show of
                                Show::Yes:
                                    begin
                                        Underline_control := Underline;
                                        DoubleUnderline_control := "Double Underline";
                                    end;
                                Show::No:
                                    begin
                                        Underline_control := false;
                                        DoubleUnderline_control := false;
                                    end;
                                Show::"If Any Column Not Zero":
                                    begin
                                        if CalcColumns then begin
                                            Show_control := Show_control::Yes;
                                            Underline_control := Underline;
                                            DoubleUnderline_control := "Double Underline";
                                        end else begin
                                            Show_control := Show_control::No;
                                            Underline_control := false;
                                            DoubleUnderline_control := false;
                                        end;
                                    end;
                                Show::"When Positive Balance":
                                    begin
                                        if CalcColumns then begin
                                            Show_control := Show_control::Yes;
                                            Underline_control := Underline;
                                            DoubleUnderline_control := "Double Underline";
                                        end else begin
                                            Show_control := Show_control::No;
                                            Underline_control := false;
                                            DoubleUnderline_control := false;
                                        end;
                                    end;
                                Show::"When Negative Balance":
                                    begin
                                        if CalcColumns then begin
                                            Show_control := Show_control::Yes;
                                            Underline_control := Underline;
                                            DoubleUnderline_control := "Double Underline";
                                        end else begin
                                            Show_control := Show_control::No;
                                            Underline_control := false;
                                            DoubleUnderline_control := false;
                                        end;
                                    end;
                            end;
                            ShowOppSign_control := "Show Opposite Sign";
                            NewPage_control := "New Page";
                            NoOfCols_control := NoOfCols;
                            PageGroupNo := NextPageGroupNo;
                            if AccScheduleLine3."New Page" then
                                NextPageGroupNo := PageGroupNo + 1;
                            // gbedv BM -------------------------------------------------- BEGIN
                            if (Detail or (CheckValidity and not ValidityCheckCostTypes)) and
                               not (Show = Show::No) and
                               OPPAnalysisTools.IsCollectingLine(AccScheduleLine3)
                            then
                                OPPAnalysisTools.CollectDetailandCheck(GLAccTemp, AccScheduleLine3, Detail, CheckValidity, GLAccCheckTemp);
                            if (CheckValidity and ValidityCheckCostTypes) and
                               not (Show = Show::No) and
                               (("Totaling Type" = "Totaling Type"::"Cost Type") or
                                ("Totaling Type" = "Totaling Type"::"Cost Type Total")) and
                                (Totaling <> '')
                            then begin
                                CostType.SetFilter("No.", Totaling);
                                CostType.SetRange(Type, CostType.Type::"Cost Type");
                                if CostType.FindSet then begin
                                    repeat
                                        OPPAnalysisTools.UpdateValidityBuffer(GLAccCheckTemp, AccScheduleLine3, CostType."No.", CheckValidity);
                                    until CostType.Next = 0;
                                end;
                            end;
                            // gbedv BM -------------------------------------------------- END
                            if PrintStructure then
                                StructureCode := "OPP Structure"
                            else
                                StructureCode := "Row No.";
                            if UseSectionLining and (Show_control = Show_control::Yes) then
                                SectionLining := not SectionLining;
                        end;

                        trigger OnPreDataItem()
                        begin
                            SetFilter("Date Filter", DateFilter);
                            SetFilter("G/L Budget Filter", BudgetFilter);
                            SetFilter("Cost Budget Filter", CostBudgetFilter);
                            SetFilter("Business Unit Filter", BusinessUnitFilter);
                            SetFilter("Dimension 1 Filter", Dim1Filter);
                            SetFilter("Dimension 2 Filter", Dim2Filter);
                            SetFilter("Dimension 3 Filter", Dim3Filter);
                            SetFilter("Dimension 4 Filter", Dim4Filter);
                            SetFilter("Cost Center Filter", CostCenterFilter);
                            SetFilter("Cost Object Filter", CostObjectFilter);
                            SetFilter("Cash Flow Forecast Filter", CashFlowFilter);
                            // gbedv BM -------------------------------------------------- BEGIN
                            OPPAnalysisTools.InsertValidityBuffer(GLAccCheckTemp, AccSchedName, IncludeBlocked, CheckValidity, ValidityCheckCostTypes);
                            // gbedv BM -------------------------------------------------- END

                            CopyFilters(AccountScheduleLine2);
                            AccScheduleLine3 := AccountScheduleLine2;
                            InitAccSched;

                            PageGroupNo := NextPageGroupNo;
                        end;
                    }
                    dataitem(ValCheck; "Integer")
                    {
                        DataItemTableView = SORTING(Number);
                        column(NetChange_ValCheck; GLAcc3."Net Change")
                        {
                        }
                        column(ValidityCheckCostTypes_ValCheck; ValidityCheckCostTypes)
                        {
                        }
                        column(IncomeBalance_ValCheck; SelectStr(GLAccCheckTemp.Option1 + 1, Format(IncomeBalanceOpt)))
                        {
                        }
                        column(ErrorText_ValCheck; ErrorText)
                        {
                        }
                        column(Name_ValCheck; GLAccCheckTemp.Text1)
                        {
                        }
                        column(No_ValCheck; GLAccCheckTemp."No.")
                        {
                        }
                        column(SearchName_ValCheck; GLAccCheckTemp.Code1)
                        {
                        }
                        column(AccountNoTxt_ValCheck; AccountNoTxt)
                        {
                        }
                        column(MissingAccountTxt_ValCheck; MissingAccountTxt)
                        {
                        }

                        trigger OnAfterGetRecord()
                        begin
                            if Number > 1 then
                                GLAccCheckTemp.Next;
                            ErrorText := '';
                            if GLAccCheckTemp.Int1 = 0 then
                                ErrorText := Text70001
                            else
                                if GLAccCheckTemp.Int1 < 0 then
                                    ErrorText := Text70002
                                else
                                    if GLAccCheckTemp.Bool1 and (GLAccCheckTemp.Int1 = 1) then
                                        ErrorText := Text70003
                                    else
                                        if GLAccCheckTemp.Int1 > 0 then
                                            ErrorText := StrSubstNo(Text70000, GLAccCheckTemp.Int1);

                            if GLAcc3.Get(GLAccCheckTemp."No.") then begin
                                GLAcc3.SetFilter("Date Filter", DateFilter);
                                GLAcc3.CalcFields("Net Change");
                            end else
                                Clear(GLAcc3);
                        end;

                        trigger OnPreDataItem()
                        begin
                            if not CheckValidity then
                                CurrReport.Break;

                            GLAccCheckTemp.Reset;

                            if CheckFilter = CheckFilter::"Income Statement" then begin
                                GLAccCheckTemp.SetRange(Option1, GLAccCheckTemp.Option1::Opt1);
                                GLAccCheckTemp.DeleteAll;
                                GLAccCheckTemp.Reset;
                            end;
                            if CheckFilter = CheckFilter::"Balance Sheet" then begin
                                GLAccCheckTemp.SetRange(Option1, GLAccCheckTemp.Option1::Opt0);
                                GLAccCheckTemp.DeleteAll;
                                GLAccCheckTemp.Reset;
                            end;

                            GLAccCheckTemp.SetRange(Bool1, false);
                            GLAccCheckTemp.SetRange(Int1, 1);
                            GLAccCheckTemp.DeleteAll;
                            GLAccCheckTemp.SetRange(Bool1, true);
                            GLAccCheckTemp.SetRange(Int1, 2);
                            GLAccCheckTemp.DeleteAll;
                            GLAccCheckTemp.SetRange(Bool1);
                            GLAccCheckTemp.SetRange(Int1);
                            if not GLAccCheckTemp.FindFirst then
                                CurrReport.Break;

                            if ValidityCheckCostTypes then begin
                                MissingAccountTxt := MissingCostTypesMsg;
                                AccountNoTxt := CostType_CaptionLbl;
                            end else begin
                                MissingAccountTxt := MissingAccountsMsg;
                                AccountNoTxt := AccountNo_CaptionLbl;
                            end;
                            SetRange(Number, 1, GLAccCheckTemp.Count);
                            if GLAccCheckTemp.FindSet then;
                        end;
                    }

                    trigger OnPreDataItem()
                    begin
                        if "Dimension Value".Name = '' then
                            DimText := "Dimension Value".Code
                        else
                            DimText := "Dimension Value".Code + ', ' + "Dimension Value".Name;
                        DimDescrip := DimGroup.Name;
                        if NoLoop then begin
                            DimText := '';
                            DimDescrip := '';
                        end;
                    end;
                }

                trigger OnAfterGetRecord()
                begin
                    if Number > 1 then
                        "Dimension Value".Next;
                end;

                trigger OnPreDataItem()
                begin
                    if NoLoop then
                        SetRange(Number, 1)
                    else
                        if "Dimension Value".Count > 0 then begin
                            SetRange(Number, 1, "Dimension Value".Count);
                            "Dimension Value".FindSet(false);
                        end else
                            SetRange(Number, 1);
                end;
            }

            trigger OnAfterGetRecord()
            begin
                GLSetup.Get;
                OPplusAnalysisSetup.Get;
                if "Analysis View Name" <> '' then begin
                    AnalysisView.Get("Analysis View Name");
                end else begin
                    AnalysisView.Init;
                    AnalysisView."Dimension 1 Code" := GLSetup."Global Dimension 1 Code";
                    AnalysisView."Dimension 2 Code" := GLSetup."Global Dimension 2 Code";
                end;
            end;

            trigger OnPreDataItem()
            begin
                SetRange(Name, AccSchedName);

                PageGroupNo := 1;
                NextPageGroupNo := 1;
            end;
        }
    }

    requestpage
    {
        Caption = 'Ext. Account Schedule 13 Cols';
        SaveValues = true;

        layout
        {
            area(content)
            {
                group(Optionen)
                {
                    Caption = 'Options';
                    group("Layout")
                    {
                        Caption = 'Layout';
                        field(AccSchedName; AccSchedName)
                        {
                            ApplicationArea = All;
                            Caption = 'Acc. Schedule Name';
                            Lookup = true;
                            TableRelation = "Acc. Schedule Name";
                            ToolTip = 'Specifies the name of the account schedule.';

                            trigger OnLookup(var Text: Text): Boolean
                            begin
                                exit(OPPAccSchedMgt.LookupName(AccSchedName, Text));
                            end;

                            trigger OnValidate()
                            begin
                                OPPAccSchedMgt.CheckName(AccSchedName);
                                SetBudgetFilterEnable;
                                RequestOptionsPage.Update(false);
                                AccScheduleName.Get(AccSchedName);
                                if AccScheduleName."Default Column Layout" <> '' then
                                    ColumnLayoutName := AccScheduleName."Default Column Layout";
                                if AccScheduleName."Analysis View Name" <> '' then
                                    AnalysisView.Get(AccScheduleName."Analysis View Name")
                                else begin
                                    Clear(AnalysisView);
                                    AnalysisView."Dimension 1 Code" := GLSetup."Global Dimension 1 Code";
                                    AnalysisView."Dimension 2 Code" := GLSetup."Global Dimension 2 Code";
                                end;
                                Dim1FilterEnable := AnalysisView."Dimension 1 Code" <> '';
                                Dim2FilterEnable := AnalysisView."Dimension 2 Code" <> '';
                                Dim3FilterEnable := AnalysisView."Dimension 3 Code" <> '';
                                Dim4FilterEnable := AnalysisView."Dimension 4 Code" <> '';
                            end;
                        }
                        field(ColumnLayoutName; ColumnLayoutName)
                        {
                            ApplicationArea = All;
                            Caption = 'Column Layout Name';
                            Lookup = true;
                            ShowMandatory = true;
                            TableRelation = "Column Layout Name".Name;
                            ToolTip = 'Specifies the name of the column layout that is used for the report.';

                            trigger OnLookup(var Text: Text): Boolean
                            begin
                                if not OPPAccSchedMgt.LookupColumnName(ColumnLayoutName, Text) then
                                    exit(false);
                                ColumnLayoutName := CopyStr(Text, 1, MaxStrLen(ColumnLayoutName));
                                SetBudgetFilterEnable;
                                ColumnLayoutNameHidden := '';
                                RequestOptionsPage.Update;
                                exit(true);
                            end;

                            trigger OnValidate()
                            begin
                                if ColumnLayoutName = '' then
                                    Error(Text006);
                                OPPAccSchedMgt.CheckColumnName(ColumnLayoutName);
                                SetBudgetFilterEnable;
                                ColumnLayoutNameHidden := '';
                                RequestOptionsPage.Update;
                            end;
                        }
                    }
                    group("Filter")
                    {
                        Caption = 'Filters';
                        field(StartDate; StartDate)
                        {
                            ApplicationArea = All;
                            Caption = 'Starting Date';
                            Enabled = StartDateEnabled;
                            ShowMandatory = true;
                            ToolTip = 'Specifies the date from which the report or batch job processes information.';

                            trigger OnValidate()
                            begin
                                ValidateStartEndDate;
                            end;
                        }
                        field(EndDate; EndDate)
                        {
                            ApplicationArea = All;
                            Caption = 'Ending Date';
                            ShowMandatory = true;
                            ToolTip = 'Specifies the date to which the report or batch job processes information.';

                            trigger OnValidate()
                            begin
                                ValidateStartEndDate;
                            end;
                        }
                        field(BudgetFilter; BudgetFilter)
                        {
                            ApplicationArea = All;
                            Caption = 'G/L Budget Filter';
                            Enabled = BudgetFilterEnable;
                            Importance = Additional;
                            LookupPageID = "G/L Budget Names";
                            TableRelation = "G/L Budget Name".Name;
                            ToolTip = 'Specifies the budget name that you want to work on.';

                            trigger OnValidate()
                            begin
                                AccScheduleLine3.SetFilter("G/L Budget Filter", BudgetFilter);
                                BudgetFilter := AccScheduleLine3.GetFilter("G/L Budget Filter");
                            end;
                        }
                        field(CostBudgetFilter; CostBudgetFilter)
                        {
                            ApplicationArea = All;
                            Caption = 'Cost Budget Filter';
                            Enabled = BudgetFilterEnable;
                            Importance = Additional;
                            TableRelation = "Cost Budget Name".Name;
                            ToolTip = 'Specifies a code for a cost budget that the account schedule line will be filtered on.';

                            trigger OnValidate()
                            begin
                                AccScheduleLine3.SetFilter("Cost Budget Filter", CostBudgetFilter);
                                CostBudgetFilter := AccScheduleLine3.GetFilter("Cost Budget Filter");
                            end;
                        }
                        field(BusinessUnitFilter; BusinessUnitFilter)
                        {
                            ApplicationArea = All;
                            Caption = 'Business Unit Filter';
                            Importance = Additional;
                            LookupPageID = "Business Unit List";
                            TableRelation = "Business Unit";
                            ToolTip = 'Specifies the business unit filter for the account schedule.';
                            Visible = BusinessUnitFilterVisible;

                            trigger OnValidate()
                            begin
                                AccScheduleLine3.SetFilter("Business Unit Filter", BusinessUnitFilter);
                                BusinessUnitFilter := AccScheduleLine3.GetFilter("Business Unit Filter");
                            end;
                        }
                    }
                    group(Dimensionsfilter)
                    {
                        Caption = 'Dimension Filters';
                        field(Dim1Filter; Dim1Filter)
                        {
                            ApplicationArea = All;
                            CaptionClass = FormGetCaptionClass(1);
                            Caption = 'Dimension 1 Filter';
                            Enabled = Dim1FilterEnable;
                            ToolTip = 'Specifies a filter for dimension values within a dimension. The filter uses the dimension you have defined as dimension 1 for the analysis view selected in the Analysis View Code field.';

                            trigger OnLookup(var Text: Text): Boolean
                            begin
                                exit(FormLookUpDimFilter(AnalysisView."Dimension 1 Code", Text));
                            end;
                        }
                        field(DimFilter1; DimFilter1)
                        {
                            ApplicationArea = All;
                            Caption = 'Iterate';
                            Enabled = Dim1FilterEnable;
                            ToolTip = 'If you activate the Iterate option e. g. in the Department Filter field, the respective account schedule will be automatically printed for each department individually by using the respective department as dimension filter. The iteration feature can only be activated for one dimension at a time. If you enter a filter, iteration will be performed for departments specified in the filter.';

                            trigger OnValidate()
                            begin
                                if DimFilter1 then begin
                                    DimFilter2 := false;
                                    DimFilter3 := false;
                                    DimFilter4 := false;
                                end;
                                RequestOptionsPage.Update;
                            end;
                        }
                        field(Dim2Filter; Dim2Filter)
                        {
                            ApplicationArea = All;
                            CaptionClass = FormGetCaptionClass(2);
                            Caption = 'Dimension 2 Filter';
                            Enabled = Dim2FilterEnable;
                            ToolTip = 'Specifies a filter for dimension values within a dimension. The filter uses the dimension you have defined as dimension 2 for the analysis view selected in the Analysis View Code field.';

                            trigger OnLookup(var Text: Text): Boolean
                            begin
                                exit(FormLookUpDimFilter(AnalysisView."Dimension 2 Code", Text));
                            end;
                        }
                        field(DimFilter2; DimFilter2)
                        {
                            ApplicationArea = All;
                            Caption = 'Iterate';
                            Enabled = Dim2FilterEnable;
                            ToolTip = 'If you activate the Iterate option e. g. in the Department Filter field, the respective account schedule will be automatically printed for each department individually by using the respective department as dimension filter. The iteration feature can only be activated for one dimension at a time. If you enter a filter, iteration will be performed for departments specified in the filter.';

                            trigger OnValidate()
                            begin
                                if DimFilter2 then begin
                                    DimFilter1 := false;
                                    DimFilter3 := false;
                                    DimFilter4 := false;
                                end;
                                RequestOptionsPage.Update;
                            end;
                        }
                        field(Dim3Filter; Dim3Filter)
                        {
                            ApplicationArea = All;
                            CaptionClass = FormGetCaptionClass(3);
                            Caption = 'Dimension 3 Filter';
                            Enabled = Dim3FilterEnable;
                            Importance = Additional;
                            ToolTip = 'Specifies a filter for dimension values within a dimension. The filter uses the dimension you have defined as dimension 3 for the analysis view selected in the Analysis View Code field.';

                            trigger OnLookup(var Text: Text): Boolean
                            begin
                                exit(FormLookUpDimFilter(AnalysisView."Dimension 3 Code", Text));
                            end;
                        }
                        field(DimFilter3; DimFilter3)
                        {
                            ApplicationArea = All;
                            Caption = 'Iterate';
                            Enabled = Dim3FilterEnable;
                            Importance = Additional;
                            ToolTip = 'If you activate the Iterate option e. g. in the Department Filter field, the respective account schedule will be automatically printed for each department individually by using the respective department as dimension filter. The iteration feature can only be activated for one dimension at a time. If you enter a filter, iteration will be performed for departments specified in the filter.';

                            trigger OnValidate()
                            begin
                                if DimFilter3 then begin
                                    DimFilter1 := false;
                                    DimFilter2 := false;
                                    DimFilter4 := false;
                                end;
                                RequestOptionsPage.Update;
                            end;
                        }
                        field(Dim4Filter; Dim4Filter)
                        {
                            ApplicationArea = All;
                            CaptionClass = FormGetCaptionClass(4);
                            Caption = 'Dimension 4 Filter';
                            Enabled = Dim4FilterEnable;
                            Importance = Additional;
                            ToolTip = 'Specifies a filter for dimension values within a dimension. The filter uses the dimension you have defined as dimension 4 for the analysis view selected in the Analysis View Code field.';

                            trigger OnLookup(var Text: Text): Boolean
                            begin
                                exit(FormLookUpDimFilter(AnalysisView."Dimension 4 Code", Text));
                            end;
                        }
                        field(DimFilter4; DimFilter4)
                        {
                            ApplicationArea = All;
                            Caption = 'Iterate';
                            Enabled = Dim4FilterEnable;
                            Importance = Additional;
                            ToolTip = 'If you activate the Iterate option e. g. in the Department Filter field, the respective account schedule will be automatically printed for each department individually by using the respective department as dimension filter. The iteration feature can only be activated for one dimension at a time. If you enter a filter, iteration will be performed for departments specified in the filter.';

                            trigger OnValidate()
                            begin
                                if DimFilter4 then begin
                                    DimFilter1 := false;
                                    DimFilter2 := false;
                                    DimFilter3 := false;
                                end;
                                RequestOptionsPage.Update;
                            end;
                        }
                        field("<Control1>"; CostCenterFilter)
                        {
                            ApplicationArea = All;
                            Caption = 'Cost Center Filter';
                            Importance = Additional;
                            ToolTip = 'Specifies a cost center filter for dimension values within a dimension. The filter uses the dimension you have defined as Dimension 1 for the Analysis View selected in the Analysis View Code field. If you have not defined a Dimension 1 for an analysis view, this field will be disabled.';

                            trigger OnLookup(var Text: Text): Boolean
                            var
                                CostCenter: Record "Cost Center";
                            begin
                                exit(CostCenter.LookupCostCenterFilter(Text));
                            end;
                        }
                        field("<Control6>"; CostObjectFilter)
                        {
                            ApplicationArea = All;
                            Caption = 'Cost Object Filter';
                            Importance = Additional;
                            ToolTip = 'Specifies the cost object filter that applies.';

                            trigger OnLookup(var Text: Text): Boolean
                            var
                                CostObject: Record "Cost Object";
                            begin
                                exit(CostObject.LookupCostObjectFilter(Text));
                            end;
                        }
                        field("<Control8>"; CashFlowFilter)
                        {
                            ApplicationArea = All;
                            Caption = 'Cash Flow Filter';
                            Importance = Additional;
                            ToolTip = 'Specifies a cash flow filter for the schedule.';

                            trigger OnLookup(var Text: Text): Boolean
                            var
                                CashFlowForecast: Record "Cash Flow Forecast";
                            begin
                                exit(CashFlowForecast.LookupCashFlowFilter(Text));
                            end;
                        }
                    }
                    group(Anzeigen)
                    {
                        Caption = 'Show';
                        field(ShowError; ShowError)
                        {
                            ApplicationArea = All;
                            Caption = 'Show Error';
                            OptionCaption = 'None,Division by Zero,Period Error,Both';
                            ToolTip = 'Specifies if the report shows error information.';
                        }
                        field(UseAmtsInAddCurr; UseAmtsInAddCurr)
                        {
                            ApplicationArea = All;
                            Caption = 'Show Amounts in Add. Reporting Currency';
                            MultiLine = true;
                            ToolTip = 'Specifies if the reported amounts are shown in the additional reporting currency.';
                            Visible = UseAmtsInAddCurrVisible;
                        }
                        field(ShowAccSchedSetup; ShowAccSchedSetup)
                        {
                            ApplicationArea = All;
                            Caption = 'Show Account Schedule Setup';
                            MultiLine = true;
                            ToolTip = 'If this field is activated, the first page shows the setup of the account schedule and the column layout.';
                        }
                        field(PrintStructure; PrintStructure)
                        {
                            ApplicationArea = All;
                            Caption = 'Print Structure instead of Row No.';
                            ToolTip = 'If you activate this field, the structure is printed instead of the row number. For example, you could use the structure as a balance sheet position.';
                        }
                        field(Detail; Detail)
                        {
                            ApplicationArea = All;
                            Caption = 'Show Accounts';
                            ToolTip = 'If you activate this field, the underlying accounts of a total line will appear below the respective total line in the printout.';

                            trigger OnValidate()
                            begin
                                if not Detail then begin
                                    UseLineDetail := false;
                                    SuppressZero := false;
                                end;

                                DetailExportEnabled := Detail;
                                DetailExportEditable := Detail;

                                SuppressZeroEnabled := Detail;
                                SuppressZeroEditable := Detail;
                            end;
                        }
                        field(SystemAccount; SystemAccount)
                        {
                            ApplicationArea = All;
                            Caption = 'Show System Accounts';
                            Importance = Additional;
                            ToolTip = 'If you place a check mark in this field, the postings will be grouped in separate accounts based on the respective source account (person or bank account) and shown in separate lines. This feature is only effective if the account schedule is set to separate receivables and payables as assets and liabilities.';
                        }
                        field(ZeilenDetailexport; UseLineDetail)
                        {
                            ApplicationArea = All;
                            Caption = 'Use "Detailed Export" from Line';
                            Editable = DetailExportEditable;
                            Enabled = DetailExportEnabled;
                            Importance = Additional;
                            ToolTip = 'If this field contains a check mark, the system will export the accounting proof for all account schedule lines which have a checked "Export Details" field.';
                        }
                        field(Nullsalden; SuppressZero)
                        {
                            ApplicationArea = All;
                            Caption = 'Suppress Export of Acc. without Entries';
                            Editable = SuppressZeroEditable;
                            Enabled = SuppressZeroEnabled;
                            Importance = Additional;
                            ToolTip = 'Depending on the setting of this field, also accounts without entries will be considered in the report (if deactivated) or suppressed (if activated).';
                        }
                        field(CheckValidity; CheckValidity)
                        {
                            ApplicationArea = All;
                            Caption = 'Check Validity';
                            Importance = Additional;
                            ToolTip = 'If you place a check mark in this field, the system will check if all accounts of the chart of account which are not blocked have been specified and/or if any accounts have been considered twice. If you want to include any blocked accounts, the Incl. Blocked Accounts field must be activated as well.Please note that "shifting accounts" must always be specified twice – both as assets and as liabilities.';

                            trigger OnValidate()
                            begin
                                if not CheckValidity then begin
                                    IncludeBlocked := false;
                                    CheckFilter := CheckFilter::All;
                                end;
                                InclBlockedAccountsEnabled := CheckValidity;
                                InclBlockedAccountsEditable := CheckValidity;
                                AccountFilterEnabled := CheckValidity;
                                AccountFilterEditable := CheckValidity;
                            end;
                        }
                        field(IncludeBlocked; IncludeBlocked)
                        {
                            ApplicationArea = All;
                            Caption = 'Incl. blocked accounts';
                            Editable = InclBlockedAccountsEditable;
                            Enabled = InclBlockedAccountsEnabled;
                            Importance = Additional;
                            ToolTip = 'If you place a check mark in this field, any blocked G/L accounts will be considered as well during validity check.';
                        }
                        field(CheckFilter; CheckFilter)
                        {
                            ApplicationArea = All;
                            Caption = 'Account Filter';
                            Editable = AccountFilterEditable;
                            Enabled = AccountFilterEnabled;
                            Importance = Additional;
                            OptionCaption = 'All,Income Statement,Balance Sheet';
                            ToolTip = 'In this field, you can select the "All", "Income Statement" or the "Balance Sheet" option to be considered in the printout.';
                        }
                        field(UseSectionLining; UseSectionLining)
                        {
                            ApplicationArea = All;
                            Caption = 'Use Lining';
                            ToolTip = 'If this field contains a check mark, each second line of the printed trial balance is highlighted in grey in order to improve readability of each single line.';
                        }
                    }
                }
            }
        }

        actions
        {
        }

        trigger OnInit()
        begin
            Dim4FilterEnable := true;
            Dim3FilterEnable := true;
            Dim2FilterEnable := true;
            Dim1FilterEnable := true;
        end;

        trigger OnOpenPage()
        var
            BusinessUnit: Record "Business Unit";
        begin
            GLSetup.Get;
            UseAmtsInAddCurrVisible := GLSetup."Additional Reporting Currency" <> '';
            BusinessUnitFilterVisible := not BusinessUnit.IsEmpty;
            if not UseAmtsInAddCurrVisible then
                UseAmtsInAddCurr := false;

            if AccSchedNameHidden <> '' then
                AccSchedName := AccSchedNameHidden;
            if ColumnLayoutNameHidden <> '' then
                ColumnLayoutName := ColumnLayoutNameHidden;

            if AccSchedName <> '' then
                if not AccScheduleName.Get(AccSchedName) then
                    AccSchedName := '';
            if AccSchedName = '' then
                if AccScheduleName.FindFirst then
                    AccSchedName := AccScheduleName.Name;

            if AccScheduleName."Analysis View Name" <> '' then
                AnalysisView.Get(AccScheduleName."Analysis View Name")
            else begin
                AnalysisView."Dimension 1 Code" := GLSetup."Global Dimension 1 Code";
                AnalysisView."Dimension 2 Code" := GLSetup."Global Dimension 2 Code";
            end;
            Dim1FilterEnable := AnalysisView."Dimension 1 Code" <> '';
            Dim2FilterEnable := AnalysisView."Dimension 2 Code" <> '';
            Dim3FilterEnable := AnalysisView."Dimension 3 Code" <> '';
            Dim4FilterEnable := AnalysisView."Dimension 4 Code" <> '';

            if UseHiddenFilters then begin
                DateFilter := DateFilterHidden;
                BudgetFilter := BudgetFilterHidden;
                BusinessUnitFilter := BusinessUnitFilterHidden;
                Dim1Filter := Dim1FilterHidden;
                Dim2Filter := Dim2FilterHidden;
                Dim3Filter := Dim3FilterHidden;
                Dim4Filter := Dim4FilterHidden;
                CostBudgetFilter := CostBudgetFilterHidden;
                CostCenterFilter := CostCenterFilterHidden;
                CostObjectFilter := CostObjectFilterHidden;
                CashFlowFilter := CashFlowFilterHidden;
            end else begin
                if EndDate = 0D then
                    EndDate := WorkDate;
                if StartDate = 0D then
                    StartDate := CalcDate('<-CM>', EndDate);
            end;

            ValidateStartEndDate;

            if ColumnLayoutName = '' then
                if AccScheduleName.FindFirst then
                    ColumnLayoutName := AccScheduleName."Default Column Layout";

            DetailExportEnabled := Detail;
            DetailExportEditable := Detail;
            SuppressZeroEnabled := Detail;
            SuppressZeroEditable := Detail;
            InclBlockedAccountsEnabled := CheckValidity;
            InclBlockedAccountsEditable := CheckValidity;
            AccountFilterEnabled := CheckValidity;
            AccountFilterEditable := CheckValidity;
            OPplusAnalysisSetup.Get;
            UseSectionLining := OPplusAnalysisSetup."Use Section Lining";
            SetBudgetFilterEnable;
        end;
    }

    labels
    {
        ReportCaption = 'Account Schedule';
        PageCaption = 'Page: {0} / {1}';
        PeriodCaption = 'Period';
        FiscalStartDateCaption = 'Fiscal Start Date';
        ColumnLayoutCaption = 'Column Layout';
        AnalysisViewCaption = 'Analysis View';
        DimensionCodeCaption = 'Dimension Code';
        AccountTypeCaption = 'Account Type';
        NetChangeCaption = 'Net Change';
        RowNoCaption = 'Row No.';
        DescriptionCaption = 'Description';
        ErrortextCaption = 'Errortext';
        TotalingCaption = 'Totaling Type';
    }

    trigger OnPreReport()
    begin
        OPPAnalysisTools.CheckDemand4UpdateAnalysis;
        GLSetup.Get;
        Initialized := false;
        CompanyInformation.Get;
        CompanyNames := '';
        if CompanyName <> CompanyInformation.Name then
            CompanyNames := CompanyName + '\' + CompanyInformation.Name
        else
            CompanyNames := CompanyInformation.Name;
    end;

    var
        ColLayoutTemp: Record "Column Layout" temporary;
        AnalysisView: Record "Analysis View";
        GLSetup: Record "General Ledger Setup";
        OPplusAnalysisSetup: Record "OPP Analysis Setup";
        GLAccTemp: Record "OPP Code Buffer" temporary;
        GLAcc2Temp: Record "OPP Code Buffer" temporary;
        CustTemp: Record "OPP Code Buffer" temporary;
        VendTemp: Record "OPP Code Buffer" temporary;
        BankTemp: Record "OPP Code Buffer" temporary;
        GLAccCheckTemp: Record "OPP Code Buffer" temporary;
        GLAcc: Record "G/L Account";
        GLAcc2: Record "G/L Account";
        GLAcc3: Record "G/L Account";
        AccScheduleLine: Record "Acc. Schedule Line";
        AccScheduleLineMax: Record "Acc. Schedule Line";
        DimGroup: Record Dimension;
        CostType: Record "Cost Type";
        CompanyInformation: Record "Company Information";
        OPPAccSchedMgt: Codeunit "OPP AccSchedManagement";
        AccountingPeriodMgt: Codeunit "Accounting Period Mgt.";
        OPPAnalysisTools: Codeunit "OPP Analysis Tools";
        DimensionMgt: Codeunit DimensionManagement;
        AccSchedName: Code[10];
        AccSchedNameHidden: Code[10];
        ColumnLayoutName: Code[10];
        ColumnLayoutNameHidden: Code[10];
        [InDataSet]
        StartDateEnabled: Boolean;
        StartDate: Date;
        EndDate: Date;
        ShowError: Option "None","Division by Zero","Period Error",Both;
        DateFilter: Text[30];
        UseHiddenFilters: Boolean;
        DateFilterHidden: Text[30];
        [InDataSet]
        BudgetFilterEnable: Boolean;
        BudgetFilter: Text[30];
        BudgetFilterHidden: Text[30];
        CostBudgetFilter: Text[30];
        CostBudgetFilterHidden: Text[30];
        [InDataSet]
        BusinessUnitFilterVisible: Boolean;
        BusinessUnitFilter: Text[30];
        BusinessUnitFilterHidden: Text[30];
        Dim1Filter: Text[250];
        Dim1FilterHidden: Text[250];
        Dim2Filter: Text[250];
        Dim2FilterHidden: Text[250];
        Dim3Filter: Text[250];
        Dim3FilterHidden: Text[250];
        Dim4Filter: Text[250];
        Dim4FilterHidden: Text[250];
        CostCenterFilter: Text[250];
        CostCenterFilterHidden: Text[250];
        CostObjectFilter: Text[250];
        CostObjectFilterHidden: Text[250];
        CashFlowFilter: Text[250];
        CashFlowFilterHidden: Text[250];
        FiscalStartDate: Date;
        ColumnValuesDisplayed: array[15] of Decimal;
        ColumnValuesAsText: array[15] of Text[30];
        PeriodText: Text[30];
        AccSchedLineFilter: Text[250];
        Header: array[15] of Text[30];
        RoundingHeader: array[15] of Text[30];
        HasRounding: Boolean;
        i: Integer;
        MaxColumnsDisplayed: Integer;
        NoOfCols: Integer;
        [InDataSet]
        UseAmtsInAddCurrVisible: Boolean;
        UseAmtsInAddCurr: Boolean;
        ShowAccSchedSetup: Boolean;
        HeaderText: Text[100];
        OriginalValues: array[15] of Decimal;
        DetailValuesDisplayed: array[15] of Decimal;
        DetailValuesAsText: array[15] of Text[250];
        ErrorText: Text[250];
        SuppressZero: Boolean;
        CheckValidity: Boolean;
        Detail: Boolean;
        SystemAccount: Boolean;
        IncludeBlocked: Boolean;
        DimText: Text[100];
        Initialized: Boolean;
        NoLoop: Boolean;
        NoOfHits: Integer;
        DimDescrip: Text[250];
        DimFilter1: Boolean;
        DimFilter2: Boolean;
        DimFilter3: Boolean;
        DimFilter4: Boolean;
        CheckFilter: Option All,"Income Statement","Balance Sheet";
        Bold_control: Boolean;
        Italic_control: Boolean;
        Show_control: Option Yes,No,"If Any Column Not Zero","When Positive Balance","When Negative Balance";
        Underline_control: Boolean;
        DoubleUnderline_control: Boolean;
        ShowOppSign_control: Boolean;
        NewPage_control: Boolean;
        PageGroupNo: Integer;
        NextPageGroupNo: Integer;
        NoOfCols_control: Integer;
        [InDataSet]
        Dim1FilterEnable: Boolean;
        [InDataSet]
        Dim2FilterEnable: Boolean;
        [InDataSet]
        Dim3FilterEnable: Boolean;
        [InDataSet]
        Dim4FilterEnable: Boolean;
        ShowDetailLine: Boolean;
        UseLineDetail: Boolean;
        [InDataSet]
        DetailExportEnabled: Boolean;
        [InDataSet]
        DetailExportEditable: Boolean;
        [InDataSet]
        SuppressZeroEditable: Boolean;
        [InDataSet]
        SuppressZeroEnabled: Boolean;
        UseSectionLining: Boolean;
        SectionLining: Boolean;
        SectionLiningDetail: Boolean;
        DetailsFound: Boolean;
        MaxAccounts: array[5] of Integer;
        ToNumber: array[5] of Integer;
        [InDataSet]
        PrintNo: Code[20];
        [InDataSet]
        PrintName: Text;
        ValidityCheckCostTypes: Boolean;
        MissingAccountTxt: Text[250];
        AccountNoTxt: Text[250];
        PrintStructure: Boolean;
        StructureCode: Code[10];
        Text000: Label '(Thousands)';
        Text001: Label '(Millions)';
        Text002: Label '* ERROR *';
        Text003: Label 'All amounts are in %1.';
        Text004: Label 'Not Available';
        Text005: Label '1,6,,Dimension %1 Filter';
        Text006: Label 'Enter the Column Layout Name.';
        Text70000: Label 'Several Times specified ( %1 Times)';
        Text70001: Label 'Not specified';
        Text70002: Label 'Not Existing or blocked';
        Text70003: Label 'Alternating Accounts must be specified twice.';
        MissingAccountsMsg: Label 'Missing or multiple selected Accounts';
        MissingCostTypesMsg: Label 'Missing or multiple selected Cost Types';
        CostType_CaptionLbl: Label 'Cost Type';
        AccountNo_CaptionLbl: Label 'Account No.';
        IncomeBalanceOpt: Label 'Income Statement,Balance Sheet';
        CompanyNames: Text[150];
        [InDataSet]
        InclBlockedAccountsEnabled: Boolean;
        [InDataSet]
        InclBlockedAccountsEditable: Boolean;
        [InDataSet]
        AccountFilterEnabled: Boolean;
        [InDataSet]
        AccountFilterEditable: Boolean;
        PeriodTextCaptionLbl: Label 'Period';
        PeriodEndingTextCaptionLbl: Label 'Period Ending';

    local procedure InitAccSched()
    begin
        AccScheduleName.SetRange(Name, AccSchedName);
        AccScheduleLine3.SetFilter("Date Filter", DateFilter);
        AccScheduleLine3.SetFilter("G/L Budget Filter", BudgetFilter);
        AccScheduleLine3.SetFilter("Cost Budget Filter", CostBudgetFilter);
        AccScheduleLine3.SetFilter("Business Unit Filter", BusinessUnitFilter);
        AccScheduleLine3.SetFilter("Dimension 1 Filter", Dim1Filter);
        AccScheduleLine3.SetFilter("Dimension 2 Filter", Dim2Filter);
        AccScheduleLine3.SetFilter("Dimension 3 Filter", Dim3Filter);
        AccScheduleLine3.SetFilter("Dimension 4 Filter", Dim4Filter);
        AccScheduleLine3.SetFilter("Cost Center Filter", CostCenterFilter);
        AccScheduleLine3.SetFilter("Cost Object Filter", CostObjectFilter);
        AccScheduleLine3.SetFilter("Cash Flow Forecast Filter", CashFlowFilter);
        if AccScheduleLine3.GetFilter("Date Filter") <> '' then
            EndDate := AccScheduleLine3.GetRangeMax("Date Filter");
        FiscalStartDate := AccountingPeriodMgt.FindFiscalYear(EndDate);

        MaxColumnsDisplayed := ArrayLen(ColumnValuesDisplayed);

        if not NoLoop then begin
            if DimFilter1 then begin
                AccScheduleLine3.SetRange("Dimension 1 Filter", "Dimension Value".Code);
            end else
                if DimFilter2 then begin
                    AccScheduleLine3.SetRange("Dimension 2 Filter", "Dimension Value".Code);
                end else
                    if DimFilter3 then begin
                        AccScheduleLine3.SetRange("Dimension 3 Filter", "Dimension Value".Code);
                    end else
                        if DimFilter4 then begin
                            AccScheduleLine3.SetRange("Dimension 4 Filter", "Dimension Value".Code);
                        end;
        end;
        AccSchedLineFilter := AccScheduleLine3.GetFilters;
        if StartDateEnabled then
            PeriodText := PeriodTextCaptionLbl + ': ' + AccScheduleLine3.GetFilter("Date Filter")
        else
            PeriodText := PeriodEndingTextCaptionLbl + ' ' + Format(EndDate);
        HasRounding := false;
        NoOfCols := 0;
        OPPAccSchedMgt.CopyColumnsToTemp(ColumnLayoutName, ColLayoutTemp);
        OPPAccSchedMgt.CheckAnalysisView(AccSchedName, ColumnLayoutName, true);
        with ColLayoutTemp do begin
            i := 0;
            if FindSet then begin
                repeat
                    if Show <> Show::Never then begin
                        i := i + 1;
                        if i <= MaxColumnsDisplayed then begin
                            Header[i] := OPplusAnalysisSetup.CalcHeadline(AccScheduleLine3, ColLayoutTemp, Header[i]);
                            RoundingHeader[i] := '';
                            if "Rounding Factor" in ["Rounding Factor"::"1000", "Rounding Factor"::"1000000"] then begin
                                HasRounding := true;
                                case "Rounding Factor" of
                                    "Rounding Factor"::"1000":
                                        RoundingHeader[i] := Text000;
                                    "Rounding Factor"::"1000000":
                                        RoundingHeader[i] := Text001;
                                end;
                            end;
                        end;
                    end;
                    NoOfCols := NoOfCols + 1;
                until (i >= MaxColumnsDisplayed) or (Next = 0);
                MaxColumnsDisplayed := i;
            end;
        end;

        // Exploded Detail Lines must have a different number
        AccScheduleLineMax.SetRange("Schedule Name", AccSchedName);
        if AccScheduleLineMax.FindLast then
            AccScheduleLineMax."Line No." := AccScheduleLineMax."Line No." + 100000;
    end;

    local procedure CalcColumns(): Boolean
    var
        NonZero: Boolean;
        ShowFormulaLine: Boolean;
    begin
        NonZero := false;
        ShowFormulaLine := false;
        with ColLayoutTemp do begin
            SetRange("Column Layout Name", ColumnLayoutName);
            i := 0;
            if FindSet then
                repeat
                    if Show <> Show::Never then begin
                        i := i + 1;
                        // gbedv BM -------------------------------------------------- BEGIN
                        if AccScheduleLine3."OPP Balance Position" in [AccScheduleLine3."OPP Balance Position"::"Assets Group",
                           AccScheduleLine3."OPP Balance Position"::"Liabilities Group"]
                        then
                            ColumnValuesDisplayed[i] :=
                              OPPAccSchedMgt.CalcCellSum(AccScheduleLine3, ColLayoutTemp, UseAmtsInAddCurr, OriginalValues[i])
                        else
                            // gbedv BM -------------------------------------------------- END
                            ColumnValuesDisplayed[i] :=
                    OPPAccSchedMgt.CalcCell(AccScheduleLine3, ColLayoutTemp, UseAmtsInAddCurr);
                        if OPPAccSchedMgt.GetDivisionError then
                            if ShowError in [ShowError::"Division by Zero", ShowError::Both] then
                                ColumnValuesAsText[i] := Text002
                            else
                                ColumnValuesAsText[i] := ''
                        else
                            if OPPAccSchedMgt.GetPeriodError then
                                if ShowError in [ShowError::"Period Error", ShowError::Both] then
                                    ColumnValuesAsText[i] := Text004
                                else
                                    ColumnValuesAsText[i] := ''
                            else begin
                                NonZero := NonZero or (ColumnValuesDisplayed[i] <> 0);
                                if AccScheduleLine3."Totaling Type" = AccScheduleLine3."Totaling Type"::Formula then begin
                                    if (ColumnValuesDisplayed[i] > 0) and
                                       (AccScheduleLine3.Show = AccScheduleLine3.Show::"When Positive Balance")
                                    then
                                        ShowFormulaLine := true
                                    else
                                        if (ColumnValuesDisplayed[i] < 0) and
                                           (AccScheduleLine3.Show = AccScheduleLine3.Show::"When Negative Balance")
                                        then
                                            ShowFormulaLine := true;
                                    // gbedv BM -------------------------------------------------- BEGIN
                                    // gbedv HF NAV Standard
                                    if (ColumnValuesDisplayed[i] <> 0) and
                                       (AccScheduleLine3.Show = AccScheduleLine3.Show::"If Any Column Not Zero")
                                    then
                                        ShowFormulaLine := true;
                                    // gbedv BM -------------------------------------------------- END
                                end;
                                ColumnValuesAsText[i] :=
                                  OPPAccSchedMgt.FormatCellAsText(ColLayoutTemp, ColumnValuesDisplayed[i], UseAmtsInAddCurr);
                            end;
                    end;
                until (i >= MaxColumnsDisplayed) or (Next = 0);
        end;
        if AccScheduleLine3."Totaling Type" = AccScheduleLine3."Totaling Type"::Formula then
            exit(ShowFormulaLine);
        exit(NonZero);
    end;

    local procedure FormLookUpDimFilter(Dim: Code[20]; var Text: Text[1024]): Boolean
    var
        DimVal: Record "Dimension Value";
        DimValList: Page "Dimension Value List";
    begin
        if Dim = '' then
            exit(false);
        DimValList.LookupMode(true);
        DimVal.SetRange("Dimension Code", Dim);
        DimValList.SetTableView(DimVal);
        if DimValList.RunModal = ACTION::LookupOK then begin
            DimValList.GetRecord(DimVal);
            Text := DimValList.GetSelectionFilter;
            exit(true);
        end;
        exit(false);
    end;

    local procedure FormGetCaptionClass(DimNo: Integer): Text[250]
    begin
        case DimNo of
            1:
                begin
                    if AnalysisView."Dimension 1 Code" <> '' then
                        exit('1,6,' + AnalysisView."Dimension 1 Code")
                    else
                        exit(StrSubstNo(Text005, DimNo));
                end;
            2:
                begin
                    if AnalysisView."Dimension 2 Code" <> '' then
                        exit('1,6,' + AnalysisView."Dimension 2 Code")
                    else
                        exit(StrSubstNo(Text005, DimNo));
                end;
            3:
                begin
                    if AnalysisView."Dimension 3 Code" <> '' then
                        exit('1,6,' + AnalysisView."Dimension 3 Code")
                    else
                        exit(StrSubstNo(Text005, DimNo));
                end;
            4:
                begin
                    if AnalysisView."Dimension 4 Code" <> '' then
                        exit('1,6,' + AnalysisView."Dimension 4 Code")
                    else
                        exit(StrSubstNo(Text005, DimNo));
                end;
        end;
    end;

    local procedure CalcDetailColumns(): Boolean
    var
        NonZero: Boolean;
    begin
        NonZero := false;
        with ColLayoutTemp do begin
            SetRange("Column Layout Name", ColumnLayoutName);
            i := 0;
            if FindSet then
                repeat
                    if Show <> Show::Never then begin
                        i := i + 1;
                        DetailValuesDisplayed[i] :=
                          OPPAccSchedMgt.CalcCell(AccScheduleLine, ColLayoutTemp, UseAmtsInAddCurr);
                        if AccScheduleLine3."OPP Balance Position" in [AccScheduleLine3."OPP Balance Position"::"Assets Group",
                           AccScheduleLine3."OPP Balance Position"::"Liabilities Group"]
                        then begin
                            if OriginalValues[i] = 0 then
                                DetailValuesDisplayed[i] := 0;
                        end;
                        if OPPAccSchedMgt.GetDivisionError then
                            if ShowError in [ShowError::"Division by Zero", ShowError::Both] then
                                DetailValuesAsText[i] := Text002
                            else
                                DetailValuesAsText[i] := ''
                        else
                            if OPPAccSchedMgt.GetPeriodError then
                                if ShowError in [ShowError::"Period Error", ShowError::Both] then
                                    DetailValuesAsText[i] := Text004
                                else
                                    DetailValuesAsText[i] := ''
                            else begin
                                NonZero := NonZero or (DetailValuesDisplayed[i] <> 0);
                                DetailValuesAsText[i] :=
                                  OPPAccSchedMgt.FormatCellAsText(ColLayoutTemp, DetailValuesDisplayed[i], UseAmtsInAddCurr);
                            end;
                    end;
                until (i >= MaxColumnsDisplayed) or (Next = 0);
        end;
        exit(NonZero);
    end;

    local procedure CalcSubDetailColumns(SourceType: Option " ",Customer,Vendor,"Bank Account","Fixed Asset"; SourceNo: Code[20]): Boolean
    var
        NonZero: Boolean;
    begin
        NonZero := false;
        with ColLayoutTemp do begin
            SetRange("Column Layout Name", ColumnLayoutName);
            i := 0;
            if FindSet then
                repeat
                    if Show <> Show::Never then begin
                        i := i + 1;
                        DetailValuesDisplayed[i] :=
                          OPPAccSchedMgt.CalcRPSingleAcc(GLAcc, AccScheduleLine, ColLayoutTemp, UseAmtsInAddCurr, SourceType, SourceNo);
                        if OPPAccSchedMgt.GetDivisionError then
                            if ShowError in [ShowError::"Division by Zero", ShowError::Both] then
                                DetailValuesAsText[i] := Text002
                            else
                                DetailValuesAsText[i] := ''
                        else
                            if OPPAccSchedMgt.GetPeriodError then
                                if ShowError in [ShowError::"Period Error", ShowError::Both] then
                                    DetailValuesAsText[i] := Text004
                                else
                                    DetailValuesAsText[i] := ''
                            else begin
                                NonZero := NonZero or (DetailValuesDisplayed[i] <> 0);
                                DetailValuesAsText[i] :=
                                  OPPAccSchedMgt.FormatCellAsText(ColLayoutTemp, DetailValuesDisplayed[i], UseAmtsInAddCurr);
                            end;
                    end;
                until (i >= MaxColumnsDisplayed) or (Next = 0);
        end;
        exit(NonZero);
    end;

    [Scope('Internal')]
    procedure InitializeRequest(NewAccSchedName: Code[10]; NewColumnLayoutName: Code[10]; NewDateFilter: Text[30]; NewBudgetFilter: Text[30]; NewCostBudgetFilter: Text[30]; NewBusinessUnitFilter: Text[30]; NewDim1Filter: Text[250]; NewDim2Filter: Text[250]; NewDim3Filter: Text[250]; NewDim4Filter: Text[250]; NewCostCenterFilter: Text[250]; NewCostObjectFilter: Text[250]; NewCashFlowFilter: Text[250]; NewDimFilter1: Boolean; NewDimFilter2: Boolean; NewDimFilter3: Boolean; NewDimFilter4: Boolean; NewShowError: Option "None","Division by Zero","Period Error",Both; NewUseAmtsInAddCurr: Boolean; NewShowAccSchedSetup: Boolean; NewSuppressZero: Boolean; NewCheckValidity: Boolean; NewDetail: Boolean; NewSystemAccount: Boolean; NewIncludeBlocked: Boolean; NewCheckFilter: Option All,"Income Statement","Balance Sheet"; NewUseLineDetail: Boolean; NewPrintStructure: Boolean; NewUseSectionLining: Boolean)
    begin
        AccSchedName := NewAccSchedName;
        ColumnLayoutName := NewColumnLayoutName;
        DateFilter := NewDateFilter;
        if DateFilter <> '' then begin
            AccountScheduleLine2.SetFilter("Date Filter", DateFilter);
            if AccountScheduleLine2.GetRangeMin("Date Filter") <> 0D then
                StartDate := AccountScheduleLine2.GetRangeMin("Date Filter");
            if AccountScheduleLine2.GetRangeMax("Date Filter") <> 0D then
                EndDate := AccountScheduleLine2.GetRangeMax("Date Filter");
        end;
        BudgetFilter := NewBudgetFilter;
        CostBudgetFilter := NewCostBudgetFilter;
        BusinessUnitFilter := NewBusinessUnitFilter;
        Dim1Filter := NewDim1Filter;
        DimFilter1 := NewDimFilter1;
        Dim2Filter := NewDim2Filter;
        DimFilter2 := NewDimFilter2;
        Dim3Filter := NewDim3Filter;
        DimFilter3 := NewDimFilter3;
        Dim4Filter := NewDim4Filter;
        DimFilter4 := NewDimFilter4;
        CostCenterFilter := NewCostCenterFilter;
        CostObjectFilter := NewCostObjectFilter;
        CashFlowFilter := NewCashFlowFilter;
        ShowError := NewShowError;
        UseAmtsInAddCurr := NewUseAmtsInAddCurr;
        ShowAccSchedSetup := NewShowAccSchedSetup;
        PrintStructure := NewPrintStructure;
        Detail := NewDetail;
        SystemAccount := NewSystemAccount;
        UseLineDetail := NewUseLineDetail;
        SuppressZero := NewSuppressZero;
        CheckValidity := NewCheckValidity;
        IncludeBlocked := NewIncludeBlocked;
        CheckFilter := NewCheckFilter;
        UseSectionLining := NewUseSectionLining;
    end;

    local procedure SetBudgetFilterEnable()
    var
        ColumnLayout: Record "Column Layout";
    begin
        BudgetFilterEnable := true;
        StartDateEnabled := true;
        if ColumnLayoutName = '' then
            exit;
        ColumnLayout.SetRange("Column Layout Name", ColumnLayoutName);
        ColumnLayout.SetRange("Ledger Entry Type", ColumnLayout."Ledger Entry Type"::"Budget Entries");
        BudgetFilterEnable := not ColumnLayout.IsEmpty;
        if not BudgetFilterEnable then
            BudgetFilter := '';
        ColumnLayout.SetRange("Ledger Entry Type");
        ColumnLayout.SetFilter("Column Type", '<>%1', ColumnLayout."Column Type"::"Balance at Date");
        StartDateEnabled := not ColumnLayout.IsEmpty;
        if not StartDateEnabled then
            StartDate := 0D;
    end;

    local procedure ValidateStartEndDate()
    begin
        if (StartDate = 0D) and (EndDate = 0D) then
            ValidateDateFilter('')
        else
            ValidateDateFilter(StrSubstNo('%1..%2', StartDate, EndDate));
    end;

    local procedure ValidateDateFilter(NewDateFilter: Text[30])
    var
        TextManagement: Codeunit TextManagement;
    begin
        TextManagement.MakeDateFilter(NewDateFilter);
        AccountScheduleLine2.SetFilter("Date Filter", NewDateFilter);
        DateFilter := CopyStr(AccountScheduleLine2.GetFilter("Date Filter"), 1, MaxStrLen(DateFilter));
    end;
}

