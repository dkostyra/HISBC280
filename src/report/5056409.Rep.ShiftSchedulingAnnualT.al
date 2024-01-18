report 5056409 "HISShift Scheduling Annual/T"
{
    DefaultLayout = RDLC;
    RDLCLayout = './src/layout/ShiftSchedulingAnnualT.rdlc';
    ApplicationArea = All;
    Caption = 'Shift Scheduling Annual Overview';
    UsageCategory = ReportsAndAnalysis;

    dataset
    {
        dataitem("Employee/T"; "Employee/T")
        {
            PrintOnlyIfDetail = true;
            RequestFilterFields = "No.", "ID No.", "Department No.", "Division No.", "Activity No.", "Company No.", "Pay Group No.", "Group No. 1", "Group No. 2", "Group No. 3", "Time Object No.";
            column(GrVarRec__Boolean_1__Control1113500073; GrVarRec."Boolean 1")
            {
            }
            column(Employee_T__No__; "No.")
            {
            }
            column(Employee_T__ID_No__; "ID No.")
            {
            }
            column(Employee_T_Name; Name)
            {
            }
            column(GtYear; GtYear)
            {
            }
            column(GrVarRec__Boolean_1__Control1113500075; GrVarRec."Boolean 1")
            {
            }
            column("JahresübersichtCaption"; AnnualReportCaptionLbl)
            {
            }
            column(COMPANYNAME; CompanyName)
            {
            }
            column(CurrReport_PAGENO; CurrReport.PageNo)
            {
            }
            column(CurrReport_PAGENOCaption; CurrReport_PAGENOCaptionLbl)
            {
            }
            column(Objekt_5056409CaptionLbl; Objekt_5056409CaptionLbl)
            {
            }
            column("USERID"; UserId)
            {
            }
            column(GETFILTERS__; GetFilters())
            {
            }
            column(Name_Caption; Name_CaptionLbl)
            {
            }
            column(Ident_Nr__Caption; ID_No_CaptionLbl)
            {
            }
            column(Pers__Nr__Caption; Empl_No_CaptionLbl)
            {
            }
            column(V31Caption; V31CaptionLbl)
            {
            }
            column(V30Caption; V30CaptionLbl)
            {
            }
            column(V29Caption; V29CaptionLbl)
            {
            }
            column(V28Caption; V28CaptionLbl)
            {
            }
            column(V27Caption; V27CaptionLbl)
            {
            }
            column(V26Caption; V26CaptionLbl)
            {
            }
            column(V25Caption; V25CaptionLbl)
            {
            }
            column(V24Caption; V24CaptionLbl)
            {
            }
            column(V23Caption; V23CaptionLbl)
            {
            }
            column(V22Caption; V22CaptionLbl)
            {
            }
            column(V21Caption; V21CaptionLbl)
            {
            }
            column(V20Caption; V20CaptionLbl)
            {
            }
            column(V19Caption; V19CaptionLbl)
            {
            }
            column(V18Caption; V18CaptionLbl)
            {
            }
            column(V17Caption; V17CaptionLbl)
            {
            }
            column(V16Caption; V16CaptionLbl)
            {
            }
            column(V15Caption; V15CaptionLbl)
            {
            }
            column(V14Caption; V14CaptionLbl)
            {
            }
            column(V13Caption; V13CaptionLbl)
            {
            }
            column(V12Caption; V12CaptionLbl)
            {
            }
            column(V11Caption; V11CaptionLbl)
            {
            }
            column(V10Caption; V10CaptionLbl)
            {
            }
            column(V9Caption; V9CaptionLbl)
            {
            }
            column(V8Caption; V8CaptionLbl)
            {
            }
            column(V7Caption; V7CaptionLbl)
            {
            }
            column(V6Caption; V6CaptionLbl)
            {
            }
            column(V5Caption; V5CaptionLbl)
            {
            }
            column(V4Caption; V4CaptionLbl)
            {
            }
            column(V3Caption; V3CaptionLbl)
            {
            }
            column(V2Caption; V2CaptionLbl)
            {
            }
            column(V1Caption; V1CaptionLbl)
            {
            }
            dataitem(Ganzzahl1; "Integer")
            {
                DataItemTableView = SORTING(Number) ORDER(Ascending);
                column(Employee_T__Name; "Employee/T".Name)
                {
                }
                column(Employee_T___ID_No__; "Employee/T"."ID No.")
                {
                }
                column(Employee_T___No__; "Employee/T"."No.")
                {
                }
                column(GtYear_Control1113500037; GtYear)
                {
                }
                column(GrVarRec__Boolean_1__Control1113500048; GrVarRec."Boolean 1")
                {
                }
                column(GrVarRec__Shorttext_1_; GrVarRec."Shorttext 1")
                {
                }
                column(GtmValue_1_GiZ_; GtmValue[1, GiZ])
                {
                }
                column(GtmValue_2_GiZ_; GtmValue[2, GiZ])
                {
                }
                column(GtmValue_3_GiZ_; GtmValue[3, GiZ])
                {
                }
                column(GtmValue_4_GiZ_; GtmValue[4, GiZ])
                {
                }
                column(GtmValue_5_GiZ_; GtmValue[5, GiZ])
                {
                }
                column(GtmValue_6_GiZ_; GtmValue[6, GiZ])
                {
                }
                column(GtmValue_7_GiZ_; GtmValue[7, GiZ])
                {
                }
                column(GtmValue_8_GiZ_; GtmValue[8, GiZ])
                {
                }
                column(GtmValue_9_GiZ_; GtmValue[9, GiZ])
                {
                }
                column(GtmValue_10_GiZ_; GtmValue[10, GiZ])
                {
                }
                column(GtmValue_11_GiZ_; GtmValue[11, GiZ])
                {
                }
                column(GtmValue_12_GiZ_; GtmValue[12, GiZ])
                {
                }
                column(GtmValue_13_GiZ_; GtmValue[13, GiZ])
                {
                }
                column(GtmValue_14_GiZ_; GtmValue[14, GiZ])
                {
                }
                column(GtmValue_15_GiZ_; GtmValue[15, GiZ])
                {
                }
                column(GtmValue_16_GiZ_; GtmValue[16, GiZ])
                {
                }
                column(GtmValue_17_GiZ_; GtmValue[17, GiZ])
                {
                }
                column(GtmValue_18_GiZ_; GtmValue[18, GiZ])
                {
                }
                column(GtmValue_19_GiZ_; GtmValue[19, GiZ])
                {
                }
                column(GtmValue_20_GiZ_; GtmValue[20, GiZ])
                {
                }
                column(GtmValue_21_GiZ_; GtmValue[21, GiZ])
                {
                }
                column(GtmValue_22_GiZ_; GtmValue[22, GiZ])
                {
                }
                column(GtmValue_23_GiZ_; GtmValue[23, GiZ])
                {
                }
                column(GtmValue_24_GiZ_; GtmValue[24, GiZ])
                {
                }
                column(GtmValue_25_GiZ_; GtmValue[25, GiZ])
                {
                }
                column(GtmValue_26_GiZ_; GtmValue[26, GiZ])
                {
                }
                column(GtmValue_27_GiZ_; GtmValue[27, GiZ])
                {
                }
                column(GtmValue_28_GiZ_; GtmValue[28, GiZ])
                {
                }
                column(GtmValue_29_GiZ_; GtmValue[29, GiZ])
                {
                }
                column(GtmValue_30_GiZ_; GtmValue[30, GiZ])
                {
                }
                column(GtmValue_31_GiZ_; GtmValue[31, GiZ])
                {
                }
                column(GtmHEXColor_31_GiZ_; GtmHEXColor[31, GiZ])
                {
                }
                column(GtmHEXColor_25_GiZ_; GtmHEXColor[25, GiZ])
                {
                }
                column(GtmHEXColor_30_GiZ_; GtmHEXColor[30, GiZ])
                {
                }
                column(GtmHEXColor_29_GiZ_; GtmHEXColor[29, GiZ])
                {
                }
                column(GtmHEXColor_24_GiZ_; GtmHEXColor[24, GiZ])
                {
                }
                column(GtmHEXColor_28_GiZ_; GtmHEXColor[28, GiZ])
                {
                }
                column(GtmHEXColor_27_GiZ_; GtmHEXColor[27, GiZ])
                {
                }
                column(GtmHEXColor_26_GiZ_; GtmHEXColor[26, GiZ])
                {
                }
                column(GtmHEXColor_23_GiZ_; GtmHEXColor[23, GiZ])
                {
                }
                column(GtmHEXColor_22_GiZ_; GtmHEXColor[22, GiZ])
                {
                }
                column(GtmHEXColor_20_GiZ_; GtmHEXColor[20, GiZ])
                {
                }
                column(GtmHEXColor_19_GiZ_; GtmHEXColor[19, GiZ])
                {
                }
                column(GtmHEXColor_21_GiZ_; GtmHEXColor[21, GiZ])
                {
                }
                column(GtmHEXColor_18_GiZ_; GtmHEXColor[18, GiZ])
                {
                }
                column(GtmHEXColor_17_GiZ_; GtmHEXColor[17, GiZ])
                {
                }
                column(GtmHEXColor_15_GiZ_; GtmHEXColor[15, GiZ])
                {
                }
                column(GtmHEXColor_16_GiZ_; GtmHEXColor[16, GiZ])
                {
                }
                column(GtmHEXColor_14_GiZ_; GtmHEXColor[14, GiZ])
                {
                }
                column(GtmHEXColor_13_GiZ_; GtmHEXColor[13, GiZ])
                {
                }
                column(GtmHEXColor_12_GiZ_; GtmHEXColor[12, GiZ])
                {
                }
                column(GtmHEXColor_10_GiZ_; GtmHEXColor[10, GiZ])
                {
                }
                column(GtmHEXColor_11_GiZ_; GtmHEXColor[11, GiZ])
                {
                }
                column(GtmHEXColor_9_GiZ_; GtmHEXColor[9, GiZ])
                {
                }
                column(GtmHEXColor_8_GiZ_; GtmHEXColor[8, GiZ])
                {
                }
                column(GtmHEXColor_5_GiZ_; GtmHEXColor[5, GiZ])
                {
                }
                column(GtmHEXColor_7_GiZ_; GtmHEXColor[7, GiZ])
                {
                }
                column(GtmHEXColor_6_GiZ_; GtmHEXColor[6, GiZ])
                {
                }
                column(GtmHEXColor_4_GiZ_; GtmHEXColor[4, GiZ])
                {
                }
                column(GtmHEXColor_3_GiZ_; GtmHEXColor[3, GiZ])
                {
                }
                column(GtmHEXColor_2_GiZ_; GtmHEXColor[2, GiZ])
                {
                }
                column(GtmHEXColor_1_GiZ_; GtmHEXColor[1, GiZ])
                {
                }
                column(GrVarRec__Shorttext_2_; GrVarRec."Shorttext 2")
                {
                }
                column(GrVarRec__Integer_1_; GrVarRec."Integer 1")
                {
                }
                column(FORMAT_TODAY_0_4_; Format(Today, 0, 4))
                {
                }
                column(TgPage001_________FORMAT_CurrReport_PAGENO_; TgPage001 + ' ' + Format(CurrReport.PageNo))
                {
                }
                column(GtmKey_1_2_; GtmKey[1, 2])
                {
                }
                column(GtmKey_1_3_; GtmKey[1, 3])
                {
                }
                column(GtmKey_2_3_; GtmKey[2, 3])
                {
                }
                column(GtmKey_2_2_; GtmKey[2, 2])
                {
                }
                column(GtmKey_4_3_; GtmKey[4, 3])
                {
                }
                column(GtmKey_4_2_; GtmKey[4, 2])
                {
                }
                column(GtmKey_3_3_; GtmKey[3, 3])
                {
                }
                column(GtmKey_3_2_; GtmKey[3, 2])
                {
                }
                column(GtmKey_8_3_; GtmKey[8, 3])
                {
                }
                column(GtmKey_8_2_; GtmKey[8, 2])
                {
                }
                column(GtmKey_7_3_; GtmKey[7, 3])
                {
                }
                column(GtmKey_7_2_; GtmKey[7, 2])
                {
                }
                column(GtmKey_6_3_; GtmKey[6, 3])
                {
                }
                column(GtmKey_6_2_; GtmKey[6, 2])
                {
                }
                column(GtmKey_5_3_; GtmKey[5, 3])
                {
                }
                column(GtmKey_5_2_; GtmKey[5, 2])
                {
                }
                column(GtmKey_9_3_; GtmKey[9, 3])
                {
                }
                column(GtmKey_10_3_; GtmKey[10, 3])
                {
                }
                column(GtmKey_10_2_; GtmKey[10, 2])
                {
                }
                column(GtmKey_12_3_; GtmKey[12, 3])
                {
                }
                column(GtmKey_12_2_; GtmKey[12, 2])
                {
                }
                column(GtmKey_11_2_; GtmKey[11, 2])
                {
                }
                column(GtmKey_16_3_; GtmKey[16, 3])
                {
                }
                column(GtmKey_15_3_; GtmKey[15, 3])
                {
                }
                column(GtmKey_15_2_; GtmKey[15, 2])
                {
                }
                column(GtmKey_14_3_; GtmKey[14, 3])
                {
                }
                column(GtmKey_14_2_; GtmKey[14, 2])
                {
                }
                column(GtmKey_13_3_; GtmKey[13, 3])
                {
                }
                column(GtmKey_13_2_; GtmKey[13, 2])
                {
                }
                column(GtmKey_9_2_; GtmKey[9, 2])
                {
                }
                column(GtmKey_11_3_; GtmKey[11, 3])
                {
                }
                column(GtmKey_16_2_; GtmKey[16, 2])
                {
                }
                column(GtmKey_17_3_; GtmKey[17, 3])
                {
                }
                column(GtmKey_18_3_; GtmKey[18, 3])
                {
                }
                column(GtmKey_18_2_; GtmKey[18, 2])
                {
                }
                column(GtmKey_20_3_; GtmKey[20, 3])
                {
                }
                column(GtmKey_20_2_; GtmKey[20, 2])
                {
                }
                column(GtmKey_19_2_; GtmKey[19, 2])
                {
                }
                column(GtmKey_24_3_; GtmKey[24, 3])
                {
                }
                column(GtmKey_23_3_; GtmKey[23, 3])
                {
                }
                column(GtmKey_23_2_; GtmKey[23, 2])
                {
                }
                column(GtmKey_22_3_; GtmKey[22, 3])
                {
                }
                column(GtmKey_22_2_; GtmKey[22, 2])
                {
                }
                column(GtmKey_21_3_; GtmKey[21, 3])
                {
                }
                column(GtmKey_21_2_; GtmKey[21, 2])
                {
                }
                column(GtmKey_17_2_; GtmKey[17, 2])
                {
                }
                column(GtmKey_19_3_; GtmKey[19, 3])
                {
                }
                column(GtmKey_24_2_; GtmKey[24, 2])
                {
                }
                column(GtmKey_32_3_; GtmKey[32, 3])
                {
                }
                column(GtmKey_32_2_; GtmKey[32, 2])
                {
                }
                column(GtmKey_31_3_; GtmKey[31, 3])
                {
                }
                column(GtmKey_31_2_; GtmKey[31, 2])
                {
                }
                column(GtmKey_30_3_; GtmKey[30, 3])
                {
                }
                column(GtmKey_30_2_; GtmKey[30, 2])
                {
                }
                column(GtmKey_29_3_; GtmKey[29, 3])
                {
                }
                column(GtmKey_29_2_; GtmKey[29, 2])
                {
                }
                column(GtmKey_28_3_; GtmKey[28, 3])
                {
                }
                column(GtmKey_28_2_; GtmKey[28, 2])
                {
                }
                column(GtmKey_27_3_; GtmKey[27, 3])
                {
                }
                column(GtmKey_27_2_; GtmKey[27, 2])
                {
                }
                column(GtmKey_26_3_; GtmKey[26, 3])
                {
                }
                column(GtmKey_26_2_; GtmKey[26, 2])
                {
                }
                column(GtmKey_25_3_; GtmKey[25, 3])
                {
                }
                column(GtmKey_25_2_; GtmKey[25, 2])
                {
                }
                column(GtmKey_40_3_; GtmKey[40, 3])
                {
                }
                column(GtmKey_40_2_; GtmKey[40, 2])
                {
                }
                column(GtmKey_39_3_; GtmKey[39, 3])
                {
                }
                column(GtmKey_39_2_; GtmKey[39, 2])
                {
                }
                column(GtmKey_38_3_; GtmKey[38, 3])
                {
                }
                column(GtmKey_38_2_; GtmKey[38, 2])
                {
                }
                column(GtmKey_37_3_; GtmKey[37, 3])
                {
                }
                column(GtmKey_37_2_; GtmKey[37, 2])
                {
                }
                column(GtmKey_36_3_; GtmKey[36, 3])
                {
                }
                column(GtmKey_36_2_; GtmKey[36, 2])
                {
                }
                column(GtmKey_35_3_; GtmKey[35, 3])
                {
                }
                column(GtmKey_35_2_; GtmKey[35, 2])
                {
                }
                column(GtmKey_34_3_; GtmKey[34, 3])
                {
                }
                column(GtmKey_34_2_; GtmKey[34, 2])
                {
                }
                column(GtmKey_33_3_; GtmKey[33, 3])
                {
                }
                column(GtmKey_33_2_; GtmKey[33, 2])
                {
                }
                column(GtmKey_1_4_; GtmKey[1, 4])
                {
                }
                column(GtmKey_2_4_; GtmKey[2, 4])
                {
                }
                column(GtmKey_4_4_; GtmKey[4, 4])
                {
                }
                column(GtmKey_3_4_; GtmKey[3, 4])
                {
                }
                column(GtmKey_8_4_; GtmKey[8, 4])
                {
                }
                column(GtmKey_7_4_; GtmKey[7, 4])
                {
                }
                column(GtmKey_6_4_; GtmKey[6, 4])
                {
                }
                column(GtmKey_5_4_; GtmKey[5, 4])
                {
                }
                column(GtmKey_16_4_; GtmKey[16, 4])
                {
                }
                column(GtmKey_15_4_; GtmKey[15, 4])
                {
                }
                column(GtmKey_14_4_; GtmKey[14, 4])
                {
                }
                column(GtmKey_12_4_; GtmKey[12, 4])
                {
                }
                column(GtmKey_11_4_; GtmKey[11, 4])
                {
                }
                column(GtmKey_10_4_; GtmKey[10, 4])
                {
                }
                column(GtmKey_9_4_; GtmKey[9, 4])
                {
                }
                column(GtmKey_32_4_; GtmKey[32, 4])
                {
                }
                column(GtmKey_31_4_; GtmKey[31, 4])
                {
                }
                column(GtmKey_30_4_; GtmKey[30, 4])
                {
                }
                column(GtmKey_29_4_; GtmKey[29, 4])
                {
                }
                column(GtmKey_28_4_; GtmKey[28, 4])
                {
                }
                column(GtmKey_27_4_; GtmKey[27, 4])
                {
                }
                column(GtmKey_26_4_; GtmKey[26, 4])
                {
                }
                column(GtmKey_25_4_; GtmKey[25, 4])
                {
                }
                column(GtmKey_20_4_; GtmKey[20, 4])
                {
                }
                column(GtmKey_19_4_; GtmKey[19, 4])
                {
                }
                column(GtmKey_24_4_; GtmKey[24, 4])
                {
                }
                column(GtmKey_23_4_; GtmKey[23, 4])
                {
                }
                column(GtmKey_22_4_; GtmKey[22, 4])
                {
                }
                column(GtmKey_21_4_; GtmKey[21, 4])
                {
                }
                column(GtmKey_18_4_; GtmKey[18, 4])
                {
                }
                column(GtmKey_17_4_; GtmKey[17, 4])
                {
                }
                column(GtmKey_40_4_; GtmKey[40, 4])
                {
                }
                column(GtmKey_39_4_; GtmKey[39, 4])
                {
                }
                column(GtmKey_38_4_; GtmKey[38, 4])
                {
                }
                column(GtmKey_37_4_; GtmKey[37, 4])
                {
                }
                column(GtmKey_35_4_; GtmKey[35, 4])
                {
                }
                column(GtmKey_34_4_; GtmKey[34, 4])
                {
                }
                column(GtmKey_33_4_; GtmKey[33, 4])
                {
                }
                column(GtmKey_13_4_; GtmKey[13, 4])
                {
                }
                column(GtmKey_36_4_; GtmKey[36, 4])
                {
                }
                column(GtmKey_32_1_; GtmKey[32, 1])
                {
                }
                column(GtmKey_31_1_; GtmKey[31, 1])
                {
                }
                column(GtmKey_30_1_; GtmKey[30, 1])
                {
                }
                column(GtmKey_29_1_; GtmKey[29, 1])
                {
                }
                column(GtmKey_27_1_; GtmKey[27, 1])
                {
                }
                column(GtmKey_26_1_; GtmKey[26, 1])
                {
                }
                column(GtmKey_25_1_; GtmKey[25, 1])
                {
                }
                column(GtmKey_18_1_; GtmKey[18, 1])
                {
                }
                column(GtmKey_19_1_; GtmKey[19, 1])
                {
                }
                column(GtmKey_20_1_; GtmKey[20, 1])
                {
                }
                column(GtmKey_23_1_; GtmKey[23, 1])
                {
                }
                column(GtmKey_24_1_; GtmKey[24, 1])
                {
                }
                column(GtmKey_22_1_; GtmKey[22, 1])
                {
                }
                column(GtmKey_21_1_; GtmKey[21, 1])
                {
                }
                column(GtmKey_17_1_; GtmKey[17, 1])
                {
                }
                column(GtmKey_8_1_; GtmKey[8, 1])
                {
                }
                column(GtmKey_7_1_; GtmKey[7, 1])
                {
                }
                column(GtmKey_16_1_; GtmKey[16, 1])
                {
                }
                column(GtmKey_15_1_; GtmKey[15, 1])
                {
                }
                column(GtmKey_6_1_; GtmKey[6, 1])
                {
                }
                column(GtmKey_14_1_; GtmKey[14, 1])
                {
                }
                column(GtmKey_5_1_; GtmKey[5, 1])
                {
                }
                column(GtmKey_13_1_; GtmKey[13, 1])
                {
                }
                column(GtmKey_4_1_; GtmKey[4, 1])
                {
                }
                column(GtmKey_12_1_; GtmKey[12, 1])
                {
                }
                column(GtmKey_3_1_; GtmKey[3, 1])
                {
                }
                column(GtmKey_2_1_; GtmKey[2, 1])
                {
                }
                column(GtmKey_10_1_; GtmKey[10, 1])
                {
                }
                column(GtmKey_1_1_; GtmKey[1, 1])
                {
                }
                column(GtmKey_9_1_; GtmKey[9, 1])
                {
                }
                column(GtmKey_33_1_; GtmKey[33, 1])
                {
                }
                column(GtmKey_34_1_; GtmKey[34, 1])
                {
                }
                column(GtmKey_35_1_; GtmKey[35, 1])
                {
                }
                column(GtmKey_36_1_; GtmKey[36, 1])
                {
                }
                column(GtmKey_37_1_; GtmKey[37, 1])
                {
                }
                column(GtmKey_38_1_; GtmKey[38, 1])
                {
                }
                column(GtmKey_39_1_; GtmKey[39, 1])
                {
                }
                column(GtmKey_40_1_; GtmKey[40, 1])
                {
                }
                column(GtmKey_11_1_; GtmKey[11, 1])
                {
                }
                column(GtmKey_28_1_; GtmKey[28, 1])
                {
                }
                column(V1Caption_Control1113500041; V1Caption_Control1113500041Lbl)
                {
                }
                column(V2Caption_Control1113500118; V2Caption_Control1113500118Lbl)
                {
                }
                column(V3Caption_Control1113500119; V3Caption_Control1113500119Lbl)
                {
                }
                column(V5Caption_Control1113500120; V5Caption_Control1113500120Lbl)
                {
                }
                column(V4Caption_Control1113500121; V4Caption_Control1113500121Lbl)
                {
                }
                column(V9Caption_Control1113500122; V9Caption_Control1113500122Lbl)
                {
                }
                column(V8Caption_Control1113500123; V8Caption_Control1113500123Lbl)
                {
                }
                column(V7Caption_Control1113500124; V7Caption_Control1113500124Lbl)
                {
                }
                column(V6Caption_Control1113500125; V6Caption_Control1113500125Lbl)
                {
                }
                column(V17Caption_Control1113500126; V17Caption_Control1113500126Lbl)
                {
                }
                column(V16Caption_Control1113500127; V16Caption_Control1113500127Lbl)
                {
                }
                column(V15Caption_Control1113500128; V15Caption_Control1113500128Lbl)
                {
                }
                column(V14Caption_Control1113500129; V14Caption_Control1113500129Lbl)
                {
                }
                column(V13Caption_Control1113500130; V13Caption_Control1113500130Lbl)
                {
                }
                column(V12Caption_Control1113500131; V12Caption_Control1113500131Lbl)
                {
                }
                column(V11Caption_Control1113500132; V11Caption_Control1113500132Lbl)
                {
                }
                column(V10Caption_Control1113500133; V10Caption_Control1113500133Lbl)
                {
                }
                column(V25Caption_Control1113500134; V25Caption_Control1113500134Lbl)
                {
                }
                column(V24Caption_Control1113500135; V24Caption_Control1113500135Lbl)
                {
                }
                column(V23Caption_Control1113500136; V23Caption_Control1113500136Lbl)
                {
                }
                column(V22Caption_Control1113500137; V22Caption_Control1113500137Lbl)
                {
                }
                column(V21Caption_Control1113500138; V21Caption_Control1113500138Lbl)
                {
                }
                column(V20Caption_Control1113500139; V20Caption_Control1113500139Lbl)
                {
                }
                column(V19Caption_Control1113500140; V19Caption_Control1113500140Lbl)
                {
                }
                column(V18Caption_Control1113500141; V18Caption_Control1113500141Lbl)
                {
                }
                column(V26Caption_Control1113500142; V26Caption_Control1113500142Lbl)
                {
                }
                column(V28Caption_Control1113500143; V28Caption_Control1113500143Lbl)
                {
                }
                column(V27Caption_Control1113500144; V27Caption_Control1113500144Lbl)
                {
                }
                column(V29Caption_Control1113500145; V29Caption_Control1113500145Lbl)
                {
                }
                column(V30Caption_Control1113500148; V30Caption_Control1113500148Lbl)
                {
                }
                column(V31Caption_Control1113500149; V31Caption_Control1113500149Lbl)
                {
                }
                column(Ident_Nr__Caption_Control1113500000; ID_No_Caption_Control1113500000Lbl)
                {
                }
                column(Pers__Nr__Caption_Control1113500001; Empl_No_Caption_Control1113500001Lbl)
                {
                }
                column(Name_Caption_Control1113500038; Name_Caption_Control1113500038Lbl)
                {
                }
                column(Ganzzahl1_Number; Number)
                {
                }

                trigger OnAfterGetRecord()
                begin
                    GrVarRec.SetRange(GrVarRec."Integer 10", Ganzzahl1.Number);

                    if GrVarRec.Find('-') then;

                    if GiZ < 12 then begin
                        GiZ := GiZ + 1;
                    end;
                end;

                trigger OnPreDataItem()
                begin
                    GrVarRec.Reset;
                    if UpperCase(UserId) <> '' then begin
                        GrVarRec.SetRange(GrVarRec."Code 3", UpperCase(UserId));
                    end;
                    GrVarRec.SetRange(GrVarRec."Code 2", "Employee/T"."No.");
                    GrVarRec.SetRange(GrVarRec."Code 4", '200001', '250000');

                    GiZ := 0;
                    Ganzzahl1.SetRange(Ganzzahl1.Number, 1, GrVarRec.Count);
                end;
            }
            dataitem(Ganzzahl; "Integer")
            {
                DataItemTableView = SORTING(Number) ORDER(Ascending);
                MaxIteration = 15;

                trigger OnAfterGetRecord()
                begin
                    GiX := GiX + 1;

                    case GiX of
                        1:
                            GiY := 1;
                        2:
                            GiY := 4;
                        3:
                            GiY := 7;
                        4:
                            GiY := 10;
                        5:
                            GiY := 13;
                        6:
                            GiY := 16;
                        7:
                            GiY := 19;
                        8:
                            GiY := 22;
                        9:
                            GiY := 25;
                        10:
                            GiY := 28;
                        11:
                            GiY := 31;
                        12:
                            GiY := 34;
                        13:
                            GiY := 37;
                        14:
                            GiY := 40;
                        15:
                            GiY := 43;
                    end;

                    if GrSetup."GE/Time Card Format HHMM" and
                       (GtmTotalDescr[GiX] = '') and
                       (GtmTotalTATot[GiX] = '') and
                       (GtmStatDescr[GiY] = '') and
                       (GtmStatTATot[GiY] = '') and
                       (GtmStatDescr[GiY + 1] = '') and
                       (GtmStatTATot[GiY + 1] = '') and
                       (GtmStatDescr[GiY + 2] = '') and
                       (GtmStatTATot[GiY + 2] = '') and
                       (GtmTATot[GiX] = '') then begin
                        CurrReport.Skip;
                    end;

                    if not GrSetup."GE/Time Card Format HHMM" and
                       (GnmTATot[GiX] = 0) and
                       (GnmStatTATot[GiY] = 0) and
                       (GnmStatTATot[GiY + 1] = 0) and
                       (GnmStatTATot[GiY + 2] = 0) and
                       (GnmTotalTATot[GiX] = 0) then begin
                        CurrReport.Skip;
                    end;
                end;

                trigger OnPreDataItem()
                begin
                    GiX := 0;
                end;
            }

            trigger OnAfterGetRecord()
            var
                LiI: Integer;
            begin
                if UpperCase(UserId) <> '' then begin
                    if not GuStdServices.TvUserCheck("Employee/T", false) then begin
                        CurrReport.Skip;
                    end;
                end;
                if not GbInclAllModDea then begin
                    if "Employee/T"."All Modules Inactive" then
                        CurrReport.Skip;
                end;
                if not GbInclProcDea then begin
                    if "Employee/T"."Time Processing Inactive" then
                        CurrReport.Skip;
                end;
                if GbExclRepDea then begin
                    if "Employee/T"."Reports Inactive" then
                        CurrReport.Skip;
                end;
                if not GbInclInOut then begin
                    if ("Employee/T"."Employment Date" <> 0D) and ("Employee/T"."Employment Date" > GdToDate) then
                        CurrReport.Skip;
                    if ("Employee/T"."Leaving Date" <> 0D) and ("Employee/T"."Leaving Date" < GdFrDate) then
                        CurrReport.Skip;
                end;
                if GcEmplNo <> '' then begin
                    if "Employee/T"."No." <> GcEmplNo then begin
                        CurrReport.Skip;
                    end;
                end;

                GbNewEmpl := true;
                GiZ := 0;

                for GiTemp := 1 to 31 do begin
                    for GjTemp := 1 to 12 do begin
                        GtmValue[GiTemp, GjTemp] := '';
                        GtmHEXColor[GiTemp, GjTemp] := '';
                    end;
                end;

                for GiTemp := 1 to 50 do begin
                    for GjTemp := 1 to 4 do begin
                        GtmKeyDayObjects[GiTemp, GjTemp] := '';
                        GtmKeyTimeAccounts[GiTemp, GjTemp] := '';
                        GtmKey[GiTemp, GjTemp] := '';
                    end;
                end;

                if "Employee/T".CurrentKey = "Employee/T".FieldCaption("Employee/T"."No.") then
                    Fill;
                if "Employee/T".CurrentKey = "Employee/T".FieldCaption("Employee/T".Name) then
                    Fill;
                if "Employee/T".CurrentKey = "Employee/T".FieldCaption("Employee/T"."ID No.") then
                    Fill;
                if ("Employee/T".CurrentKey = "Employee/T".FieldCaption("Employee/T"."Department No.") + ',' +
                                              "Employee/T".FieldCaption("Employee/T"."No.")) or
                   ("Employee/T".CurrentKey = "Employee/T".FieldCaption("Employee/T"."Department No.") + ',' +
                                              "Employee/T".FieldCaption("Employee/T".Name) + ',' +
                                              "Employee/T".FieldCaption("Employee/T"."No.")) then begin
                    if "Employee/T"."Department No." <> '' then begin
                        GtOrgForm := TgField001;
                        GrDepartment.Reset;
                        GrDepartment.SetRange(GrDepartment."Org-Form Type", GrDepartment."Org-Form Type"::Department);
                        GrDepartment.SetRange(GrDepartment."Org-Form Code", "Employee/T"."Department No.");
                        if GrDepartment.Find('-') then
                            GtOrgFormDescr := GrDepartment.Description;
                        if GcOrgFormNo = '' then begin
                            GtOrgFormDescr := GrDepartment.Description;
                            GcOrgFormNo := "Employee/T"."Department No.";
                        end;
                        if GcOrgFormNo <> "Employee/T"."Department No." then begin
                            GcOrgFormNo := "Employee/T"."Department No.";
                        end;
                        if not Fill then begin
                            CurrReport.Skip;
                        end;
                    end;
                end;
                if ("Employee/T".CurrentKey = "Employee/T".FieldCaption("Employee/T"."Division No.") + ',' +
                                              "Employee/T".FieldCaption("Employee/T"."No.")) or
                   ("Employee/T".CurrentKey = "Employee/T".FieldCaption("Employee/T"."Division No.") + ',' +
                                              "Employee/T".FieldCaption("Employee/T".Name) + ',' +
                                              "Employee/T".FieldCaption("Employee/T"."No.")) then begin
                    if "Employee/T"."Division No." <> '' then begin
                        GtOrgForm := TgField002;
                        GrDivision.Reset;
                        GrDivision.SetRange(GrDivision."Org-Form Type", GrDivision."Org-Form Type"::Division);
                        GrDivision.SetRange(GrDivision."Org-Form Code", "Employee/T"."Division No.");
                        if GrDivision.Find('-') then
                            GtOrgFormDescr := GrDivision.Description;
                        if GcOrgFormNo = '' then begin
                            GcOrgFormNo := "Employee/T"."Division No.";
                            GtOrgFormDescr := GrDivision.Description;
                        end;
                        if GcOrgFormNo <> "Employee/T"."Division No." then begin
                            GcOrgFormNo := "Employee/T"."Division No.";
                        end;
                        if not Fill then begin
                            CurrReport.Skip;
                        end;
                    end;
                end;
                if ("Employee/T".CurrentKey = "Employee/T".FieldCaption("Employee/T"."Activity No.") + ',' +
                                              "Employee/T".FieldCaption("Employee/T"."No.")) or
                   ("Employee/T".CurrentKey = "Employee/T".FieldCaption("Employee/T"."Activity No.") + ',' +
                                              "Employee/T".FieldCaption("Employee/T".Name) + ',' +
                                              "Employee/T".FieldCaption("Employee/T"."No.")) then begin
                    if "Employee/T"."Activity No." <> '' then begin
                        GtOrgForm := TgField003;
                        GrActivity.Reset;
                        GrActivity.SetRange(GrActivity."Org-Form Type", GrActivity."Org-Form Type"::Activity);
                        GrActivity.SetRange(GrActivity."Org-Form Code", "Employee/T"."Activity No.");
                        if GrActivity.Find('-') then
                            GtOrgFormDescr := GrActivity.Description;
                        if GcOrgFormNo = '' then begin
                            GcOrgFormNo := "Employee/T"."Activity No.";
                            GtOrgFormDescr := GrActivity.Description;
                        end;
                        if GcOrgFormNo <> "Employee/T"."Activity No." then begin
                            GcOrgFormNo := "Employee/T"."Activity No.";
                        end;
                        if not Fill then begin
                            CurrReport.Skip;
                        end;
                    end;
                end;
                if ("Employee/T".CurrentKey = "Employee/T".FieldCaption("Employee/T"."Company No.") + ',' +
                                              "Employee/T".FieldCaption("Employee/T"."No.")) or
                   ("Employee/T".CurrentKey = "Employee/T".FieldCaption("Employee/T"."Company No.") + ',' +
                                              "Employee/T".FieldCaption("Employee/T".Name) + ',' +
                                              "Employee/T".FieldCaption("Employee/T"."No.")) then begin
                    if "Employee/T"."Company No." <> '' then begin
                        GtOrgForm := TgField004;
                        GrCompany.Reset;
                        GrCompany.SetRange(GrCompany."Org-Form Type", GrCompany."Org-Form Type"::Company);
                        GrCompany.SetRange(GrCompany."Org-Form Code", "Employee/T"."Company No.");
                        if GrCompany.Find('-') then
                            GtOrgFormDescr := GrCompany.Description;
                        if GcOrgFormNo = '' then begin
                            GtOrgFormDescr := GrCompany.Description;
                            GcOrgFormNo := "Employee/T"."Company No.";
                        end;
                        if GcOrgFormNo <> "Employee/T"."Company No." then begin
                            GcOrgFormNo := "Employee/T"."Company No.";
                        end;
                        if not Fill then begin
                            CurrReport.Skip;
                        end;
                    end;
                end;
                if ("Employee/T".CurrentKey = "Employee/T".FieldCaption("Employee/T"."Pay Group No.") + ',' +
                                              "Employee/T".FieldCaption("Employee/T"."No.")) or
                   ("Employee/T".CurrentKey = "Employee/T".FieldCaption("Employee/T"."Pay Group No.") + ',' +
                                              "Employee/T".FieldCaption("Employee/T".Name) + ',' +
                                              "Employee/T".FieldCaption("Employee/T"."No.")) then begin
                    if "Employee/T"."Pay Group No." <> '' then begin
                        GtOrgForm := TgField005;
                        GrPayGroup.Reset;
                        GrPayGroup.SetRange(GrPayGroup."Org-Form Type", GrPayGroup."Org-Form Type"::"Pay Group");
                        GrPayGroup.SetRange(GrPayGroup."Org-Form Code", "Employee/T"."Pay Group No.");
                        if GrPayGroup.Find('-') then
                            GtOrgFormDescr := GrPayGroup.Description;
                        if GcOrgFormNo = '' then begin
                            GcOrgFormNo := "Employee/T"."Pay Group No.";
                            GtOrgFormDescr := GrPayGroup.Description;
                        end;
                        if GcOrgFormNo <> "Employee/T"."Pay Group No." then begin
                            GcOrgFormNo := "Employee/T"."Pay Group No.";
                        end;
                        if not Fill then begin
                            CurrReport.Skip;
                        end;
                    end;
                end;
                if ("Employee/T".CurrentKey = "Employee/T".FieldCaption("Employee/T"."Group No. 1") + ',' +
                                              "Employee/T".FieldCaption("Employee/T"."No.")) or
                   ("Employee/T".CurrentKey = "Employee/T".FieldCaption("Employee/T"."Group No. 1") + ',' +
                                              "Employee/T".FieldCaption("Employee/T".Name) + ',' +
                                              "Employee/T".FieldCaption("Employee/T"."No.")) then begin
                    if "Employee/T"."Group No. 1" <> '' then begin
                        GtOrgForm := TgField006;
                        GrGroup1.Reset;
                        GrGroup1.SetRange(GrGroup1."Org-Form Type", GrGroup1."Org-Form Type"::"Group 1");
                        GrGroup1.SetRange(GrGroup1."Org-Form Code", "Employee/T"."Group No. 1");
                        if GrGroup1.Find('-') then
                            GtOrgFormDescr := GrGroup1.Description;
                        if GcOrgFormNo = '' then begin
                            GcOrgFormNo := "Employee/T"."Group No. 1";
                            GtOrgFormDescr := GrGroup1.Description;
                        end;
                        if GcOrgFormNo <> "Employee/T"."Group No. 1" then begin
                            GcOrgFormNo := "Employee/T"."Group No. 1";
                        end;
                        if not Fill then begin
                            CurrReport.Skip;
                        end;
                    end;
                end;
                if ("Employee/T".CurrentKey = "Employee/T".FieldCaption("Employee/T"."Group No. 2") + ',' +
                                              "Employee/T".FieldCaption("Employee/T"."No.")) or
                   ("Employee/T".CurrentKey = "Employee/T".FieldCaption("Employee/T"."Group No. 2") + ',' +
                                              "Employee/T".FieldCaption("Employee/T".Name) + ',' +
                                              "Employee/T".FieldCaption("Employee/T"."No.")) then begin
                    if "Employee/T"."Group No. 2" <> '' then begin
                        GtOrgForm := TgField007;
                        GrGroup2.Reset;
                        GrGroup2.SetRange(GrGroup2."Org-Form Type", GrGroup2."Org-Form Type"::"Group 1");
                        GrGroup2.SetRange(GrGroup2."Org-Form Code", "Employee/T"."Group No. 2");
                        if GrGroup2.Find('-') then
                            GtOrgFormDescr := GrGroup2.Description;
                        if GcOrgFormNo = '' then begin
                            GcOrgFormNo := "Employee/T"."Group No. 2";
                            GtOrgFormDescr := GrGroup2.Description;
                        end;
                        if GcOrgFormNo <> "Employee/T"."Group No. 2" then begin
                            GcOrgFormNo := "Employee/T"."Group No. 2";
                        end;
                        if not Fill then begin
                            CurrReport.Skip;
                        end;
                    end;
                end;
                if ("Employee/T".CurrentKey = "Employee/T".FieldCaption("Employee/T"."Group No. 3") + ',' +
                                              "Employee/T".FieldCaption("Employee/T"."No.")) or
                   ("Employee/T".CurrentKey = "Employee/T".FieldCaption("Employee/T"."Group No. 3") + ',' +
                                              "Employee/T".FieldCaption("Employee/T".Name) + ',' +
                                              "Employee/T".FieldCaption("Employee/T"."No.")) then begin
                    if "Employee/T"."Group No. 3" <> '' then begin
                        GtOrgForm := TgField008;
                        GrGroup3.Reset;
                        GrGroup3.SetRange(GrGroup3."Org-Form Type", GrGroup3."Org-Form Type"::"Group 1");
                        GrGroup3.SetRange(GrGroup3."Org-Form Code", "Employee/T"."Group No. 3");
                        if GrGroup3.Find('-') then
                            GtOrgFormDescr := GrGroup3.Description;
                        if GcOrgFormNo = '' then begin
                            GcOrgFormNo := "Employee/T"."Group No. 3";
                            GtOrgFormDescr := GrGroup3.Description;
                        end;
                        if GcOrgFormNo <> "Employee/T"."Group No. 3" then begin
                            GcOrgFormNo := "Employee/T"."Group No. 3";
                        end;
                        if not Fill then begin
                            CurrReport.Skip;
                        end;
                    end;
                end;
                if ("Employee/T".CurrentKey = "Employee/T".FieldCaption("Employee/T"."Time Object No.") + ',' +
                                              "Employee/T".FieldCaption("Employee/T"."No.")) or
                   ("Employee/T".CurrentKey = "Employee/T".FieldCaption("Employee/T"."Time Object No.") + ',' +
                                              "Employee/T".FieldCaption("Employee/T".Name) + ',' +
                                              "Employee/T".FieldCaption("Employee/T"."No.")) then begin
                    if "Employee/T"."Time Object No." <> '' then begin
                        GtOrgForm := TgField009;
                        GrTimeObj.Reset;
                        GrTimeObj.SetRange(GrTimeObj."No.", "Employee/T"."Time Object No.");
                        if GrTimeObj.Find('-') then
                            GtOrgFormDescr := GrTimeObj.Description;
                        if GcOrgFormNo = '' then begin
                            GcOrgFormNo := "Employee/T"."Time Object No.";
                            GtOrgFormDescr := GrTimeObj.Description;
                        end;
                        if GcOrgFormNo <> "Employee/T"."Time Object No." then begin
                            GcOrgFormNo := "Employee/T"."Time Object No.";
                        end;
                        if not Fill then begin
                            CurrReport.Skip;
                        end;
                    end;
                end;
            end;

            trigger OnPreDataItem()
            begin
                GiPage := 0;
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
                    Caption = 'Optionen';
                    field(GbInclAllModDea; GbInclAllModDea)
                    {
                        ApplicationArea = All;
                        Caption = 'inkl. Alle Module Inaktiv';
                    }
                    field(GbInclProcDea; GbInclProcDea)
                    {
                        ApplicationArea = All;
                        Caption = 'inkl. Verarbeitung inaktiv';
                    }
                    field(GbExclRepDea; GbExclRepDea)
                    {
                        ApplicationArea = All;
                        Caption = 'exkl. Auswertungen inaktiv';
                    }
                    field(GbInclInOut; GbInclInOut)
                    {
                        ApplicationArea = All;
                        Caption = 'inkl. Ein-Austritt-Überschreitung';
                    }
                    field(GiFrMonth; GiFrMonth)
                    {
                        ApplicationArea = All;
                        Caption = 'Von Monat';

                        trigger OnValidate()
                        begin
                            if (GiFrMonth < 1) or (GiFrMonth > 12) then begin
                                Message('Monatswert muss zwischen 1 und 12 liegen.');
                                GiFrMonth := 1;
                            end;
                        end;
                    }
                    field(GiFrYear; GiFrYear)
                    {
                        ApplicationArea = All;
                        Caption = 'Von Jahr';
                    }
                    field(GiToMonth; GiToMonth)
                    {
                        ApplicationArea = All;
                        Caption = 'Bis Monat';

                        trigger OnValidate()
                        begin
                            if (GiToMonth < 1) or (GiToMonth > 12) then begin
                                Message('Monatswert muss zwischen 1 und 12 liegen.');
                                GiToMonth := 12;
                            end;
                        end;
                    }
                    field(GiToYear; GiToYear)
                    {
                        ApplicationArea = All;
                        Caption = 'Bis Jahr';
                    }
                    field(GbColor; GbColor)
                    {
                        ApplicationArea = All;
                        Caption = 'Output Color';
                    }
                }
            }
        }

        actions
        {
        }

        trigger OnClosePage()
        begin
            if GiRecCount > 0 then begin
                GrVarRec.Reset;
                GrVarRec.SetRange(GrVarRec."Code 3", GcUserID);
                GrVarRec.SetRange(GrVarRec."Code 4", '200001', '250000');
                if GrVarRec.Find('-') then begin
                    repeat
                        GrVarRec.Delete;
                    until GrVarRec.Next = 0;
                end;
            end;
        end;

        trigger OnInit()
        begin
            if not GuStdServices.TvUserPermissionCheckReport(CurrReport.ObjectId(false)) then begin
                CurrReport.Quit;
            end;
        end;

        trigger OnOpenPage()
        begin
            GrSetup.Get('1');
            GiFrMonth := Date2DMY(GrSetup."GE/Begin of Current Year", 2);
            GiToMonth := Date2DMY(GrSetup."GE/End of Current Year", 2);
            GiFrYear := Date2DMY(GrSetup."GE/Begin of Current Year", 3);
            GiToYear := Date2DMY(GrSetup."GE/End of Current Year", 3);

            GiRecCount := 200000;
            GcUserID := UpperCase(UserId);
            if GcUserID = '' then
                GcUserID := '4711';

            GtYear := '';

            GrVarRec.Reset;
            GrVarRec.SetRange(GrVarRec."Code 3", GcUserID);
            GrVarRec.SetRange(GrVarRec."Code 4", '200001', '250000');
            if GrVarRec.Find('-') then begin
                repeat
                    GrVarRec.Delete;
                until GrVarRec.Next = 0;
            end;
        end;
    }

    labels
    {
    }

    trigger OnPreReport()
    begin
        GdFrDate := DMY2Date(1, GiFrMonth, GiFrYear);
        GdToDate := DMY2Date(1, GiToMonth, GiToYear);
        GdToDate := GuStdServices.TvGoMonth(GdToDate, 0, false, true);

        if GdToDate < GdFrDate then begin
            Error(TgError001);
        end;

        GiFrMonth1 := GiFrMonth;
        GiFrYear1 := GiFrYear;

        GiCountMonths := 1;
        while DMY2Date(1, GiFrMonth1, GiFrYear1) < DMY2Date(1, GiToMonth, GiToYear) do begin
            GiCountMonths := GiCountMonths + 1;
            GiFrMonth1 := GiFrMonth1 + 1;
            if GiFrMonth1 > 12 then begin
                GiFrYear1 := GiFrYear1 + 1;
                GiFrMonth1 := 1;
            end;
        end;

        if GiCountMonths > 12 then begin
            Error(TgError002);
        end;

        if GiFrYear = GiToYear then begin
            GtYear := Format(GiFrYear);
        end else begin
            GtYear := Format(GiFrYear) + ' / ' + Format(GiToYear);
        end;
    end;

    var
        TgPage001: Label 'Page';
        GuStdServices: Codeunit "StandardServices/T";
        GrSetup: Record "TempVision Setup Vol.1/T";
        GrTimeAcc: Record "Time Account/T";
        GrTimeAcc1: Record "Time Account/T";
        GrDate: Record Date;
        GrTimePlan: Record "Time Planning/T";
        GrTimeClock: Record "Time Clocking/T";
        GrTimeEntry: Record "Time Entry/T";
        GrDepartment: Record "Org-Form/T";
        GrDivision: Record "Org-Form/T";
        GrActivity: Record "Org-Form/T";
        GrCompany: Record "Org-Form/T";
        GrPayGroup: Record "Org-Form/T";
        GrGroup1: Record "Org-Form/T";
        GrGroup2: Record "Org-Form/T";
        GrGroup3: Record "Org-Form/T";
        GrTimeObj: Record "Time Object/T";
        GrVarRec: Record "Variable Structure Report/T" temporary;
        GcEmplNo: Code[20];
        GcUserID: Code[60];
        GiRecCount: Integer;
        GiRecCountBasis: Integer;
        GtTitle1: Text[30];
        GtTitle2: Text[30];
        GiI: Integer;
        GbProcessed: Boolean;
        GdFrDate: Date;
        GdToDate: Date;
        GdDate: Date;
        GbFirstRecord: Boolean;
        GbWoInserted: Boolean;
        GbWoDeleted: Boolean;
        GbWoDeletedKompl: Boolean;
        GiWeekday: Integer;
        GtWeekday: Text[30];
        GtOrgFormDescr: Text[80];
        GcOrgFormNo: Code[20];
        GtOrgForm: Text[80];
        TgField001: Label 'Departm:';
        TgField002: Label 'Division:';
        TgField003: Label 'Activity:';
        TgField004: Label 'Company:';
        TgField005: Label 'Pay Group:';
        TgField006: Label 'Group 1:';
        TgField007: Label 'Group 2:';
        TgField008: Label 'Group 3:';
        TgField009: Label 'Time Obj.:';
        GtmDescription: array[15] of Text[30];
        GnmTATot: array[45] of Decimal;
        GtmTATot: array[45] of Text[10];
        GnmTAHrs: array[45] of Decimal;
        GtmTAHrs: array[45] of Text[10];
        GtmTotalDescr: array[45] of Text[30];
        GnmTotalTATot: array[45] of Decimal;
        GtmTotalTATot: array[45] of Text[10];
        GtmStatDescr: array[45] of Text[30];
        GnmStatTATot: array[45] of Decimal;
        GtmStatTATot: array[45] of Text[10];
        GnRemVacLimited: Decimal;
        GbWoCol6: Boolean;
        GoVariant: Option "Variante 1","Variante 2";
        GoOutput: Option "Original/Ist","Vorgabe/Original","Vorgabe/Ist";
        GtSumValue: Text[30];
        GbInclAllModDea: Boolean;
        GbInclProcDea: Boolean;
        GbExclRepDea: Boolean;
        GbInclInOut: Boolean;
        GbOutputVF: Boolean;
        GiX: Integer;
        GiY: Integer;
        GiZ: Integer;
        GnAbs: Decimal;
        GbColor: Boolean;
        GbWoRemVacLimited: Boolean;
        GrDayObj: Record "Day Object/T";
        GiFrMonth: Integer;
        GiFrMonth1: Integer;
        GiToMonth: Integer;
        GiFrYear: Integer;
        GiFrYear1: Integer;
        GiToYear: Integer;
        GiCountMonths: Integer;
        GbValueIsDayObject: Boolean;
        GbValueIsTimeAccount: Boolean;
        GtmValue: array[31, 12] of Text[10];
        GtmHEXColor: array[31, 12] of Text[7];
        GtmKeyDayObjects: array[50, 4] of Text[10];
        GtmKeyTimeAccounts: array[50, 4] of Text[10];
        GtmKey: array[100, 4] of Text[10];
        GbExisting: Boolean;
        GtYear: Text[30];
        GiTemp: Integer;
        GjTemp: Integer;
        GiLastKey: Integer;
        GiMonthOld: Integer;
        GbNewEmpl: Boolean;
        GiPage: Integer;
        TgError001: Label 'Bis-Datum darf nicht kleiner als Von-Datum sein.';
        TgError002: Label 'Der gewählte Zeitraum darf nicht größer als 12 Monate sein.';
        AnnualReportCaptionLbl: Label 'Shift Scheduling Annual Overview';
        CurrReport_PAGENOCaptionLbl: Label 'Page';
        Name_CaptionLbl: Label 'Name:';
        ID_No_CaptionLbl: Label 'ID-No.:';
        Empl_No_CaptionLbl: Label 'Empl.-No.:';
        V31CaptionLbl: Label '31';
        V30CaptionLbl: Label '30';
        V29CaptionLbl: Label '29';
        V28CaptionLbl: Label '28';
        V27CaptionLbl: Label '27';
        V26CaptionLbl: Label '26';
        V25CaptionLbl: Label '25';
        V24CaptionLbl: Label '24';
        V23CaptionLbl: Label '23';
        V22CaptionLbl: Label '22';
        V21CaptionLbl: Label '21';
        V20CaptionLbl: Label '20';
        V19CaptionLbl: Label '19';
        V18CaptionLbl: Label '18';
        V17CaptionLbl: Label '17';
        V16CaptionLbl: Label '16';
        V15CaptionLbl: Label '15';
        V14CaptionLbl: Label '14';
        V13CaptionLbl: Label '13';
        V12CaptionLbl: Label '12';
        V11CaptionLbl: Label '11';
        V10CaptionLbl: Label '10';
        V9CaptionLbl: Label '9';
        V8CaptionLbl: Label '8';
        V7CaptionLbl: Label '7';
        V6CaptionLbl: Label '6';
        V5CaptionLbl: Label '5';
        V4CaptionLbl: Label '4';
        V3CaptionLbl: Label '3';
        V2CaptionLbl: Label '2';
        V1CaptionLbl: Label '1';
        V1Caption_Control1113500041Lbl: Label '1';
        V2Caption_Control1113500118Lbl: Label '2';
        V3Caption_Control1113500119Lbl: Label '3';
        V5Caption_Control1113500120Lbl: Label '5';
        V4Caption_Control1113500121Lbl: Label '4';
        V9Caption_Control1113500122Lbl: Label '9';
        V8Caption_Control1113500123Lbl: Label '8';
        V7Caption_Control1113500124Lbl: Label '7';
        V6Caption_Control1113500125Lbl: Label '6';
        V17Caption_Control1113500126Lbl: Label '17';
        V16Caption_Control1113500127Lbl: Label '16';
        V15Caption_Control1113500128Lbl: Label '15';
        V14Caption_Control1113500129Lbl: Label '14';
        V13Caption_Control1113500130Lbl: Label '13';
        V12Caption_Control1113500131Lbl: Label '12';
        V11Caption_Control1113500132Lbl: Label '11';
        V10Caption_Control1113500133Lbl: Label '10';
        V25Caption_Control1113500134Lbl: Label '25';
        V24Caption_Control1113500135Lbl: Label '24';
        V23Caption_Control1113500136Lbl: Label '23';
        V22Caption_Control1113500137Lbl: Label '22';
        V21Caption_Control1113500138Lbl: Label '21';
        V20Caption_Control1113500139Lbl: Label '20';
        V19Caption_Control1113500140Lbl: Label '19';
        V18Caption_Control1113500141Lbl: Label '18';
        V26Caption_Control1113500142Lbl: Label '26';
        V28Caption_Control1113500143Lbl: Label '28';
        V27Caption_Control1113500144Lbl: Label '27';
        V29Caption_Control1113500145Lbl: Label '29';
        V30Caption_Control1113500148Lbl: Label '30';
        V31Caption_Control1113500149Lbl: Label '31';
        ID_No_Caption_Control1113500000Lbl: Label 'ID-No.:';
        Empl_No_Caption_Control1113500001Lbl: Label 'Empl.-No.:';
        Name_Caption_Control1113500038Lbl: Label 'Name:';
        Objekt_5056409CaptionLbl: Label 'Object 5056328';

    [Scope('Internal')]
    procedure Def(PcPersNr: Code[20])
    begin
        GcEmplNo := PcPersNr;
    end;

    [Scope('Internal')]
    procedure Fill(): Boolean
    var
        LiI: Integer;
        LbFlag: Boolean;
        LnVal: Decimal;
        LbAbsDay1: Boolean;
    begin
        GdDate := GdFrDate;
        GiMonthOld := 0;
        GbFirstRecord := true;

        repeat
            if GiMonthOld <> Date2DMY(GdDate, 2) then begin

                GiRecCount := GiRecCount + 1;
                GiZ := GiZ + 1;
                GrVarRec.Init;
                GrVarRec."Code 1" := PadStr((GcUserID + '....................'), 20) + Format(GiRecCount);
                GrVarRec.Insert;
                GrVarRec."Code 3" := GcUserID;
                GrVarRec."Code 4" := Format(GiRecCount);
                GrVarRec."Code 2" := "Employee/T"."No.";
                GrVarRec."Integer 10" := GiZ;
                GrVarRec."Date 1" := GdDate;
                GrVarRec."Integer 1" := Date2DMY(GuStdServices.TvGoMonth(GdDate, 0, false, true), 1);
                if GbNewEmpl = true then begin
                    GbNewEmpl := false;
                    GrVarRec."Boolean 1" := true;
                    GiPage := GiPage + 1;
                end;
                GrVarRec."Shorttext 2" := 'Seite: ' + Format(GiPage);
                GrVarRec.Modify;
                GiRecCountBasis := GiRecCount;

                GiMonthOld := Date2DMY(GdDate, 2);
                case Date2DMY(GdDate, 2) of
                    1:
                        begin
                            GrVarRec."Shorttext 1" := 'Jan';
                        end;
                    2:
                        begin
                            GrVarRec."Shorttext 1" := 'Feb';
                        end;
                    3:
                        begin
                            GrVarRec."Shorttext 1" := 'Mrz';
                        end;
                    4:
                        begin
                            GrVarRec."Shorttext 1" := 'Apr';
                        end;
                    5:
                        begin
                            GrVarRec."Shorttext 1" := 'Mai';
                        end;
                    6:
                        begin
                            GrVarRec."Shorttext 1" := 'Jun';
                        end;
                    7:
                        begin
                            GrVarRec."Shorttext 1" := 'Jul';
                        end;
                    8:
                        begin
                            GrVarRec."Shorttext 1" := 'Aug';
                        end;
                    9:
                        begin
                            GrVarRec."Shorttext 1" := 'Sep';
                        end;
                    10:
                        begin
                            GrVarRec."Shorttext 1" := 'Okt';
                        end;
                    11:
                        begin
                            GrVarRec."Shorttext 1" := 'Nov';
                        end;
                    12:
                        begin
                            GrVarRec."Shorttext 1" := 'Dez';
                        end;
                    else begin
                        //do nothing
                    end;
                end;

            end;
            GrVarRec.Modify;

            GrTimePlan.Reset;
            GrTimePlan.SetRange(GrTimePlan."Employee No.", "Employee/T"."No.");
            GrTimePlan.SetRange(GrTimePlan."Current Date", GdDate);
            if GrTimePlan.Find('-') then begin
                repeat
                    GbValueIsDayObject := false;
                    GbValueIsTimeAccount := false;

                    GtmHEXColor[Date2DMY(GdDate, 1), GiZ] := '';
                    if (GrTimePlan."Day Object No. - Processed" <> '') and (GrDayObj.Get(GrTimePlan."Day Object No. - Processed")) then begin
                        GtmValue[Date2DMY(GdDate, 1), GiZ] := GrDayObj.Symbol;
                        if GbColor then begin
                            GtmHEXColor[Date2DMY(GdDate, 1), GiZ] := GuStdServices.Dec2Hex(GrDayObj."Color Value Duty Scheduling", true, 75);
                        end;
                        GrVarRec."Code 5" := GrDayObj."No.";
                        GbValueIsDayObject := true;
                    end else begin
                        if (GrTimePlan."Day Object No. - Planned" <> '') and (GrDayObj.Get(GrTimePlan."Day Object No. - Planned")) then begin
                            GtmValue[Date2DMY(GdDate, 1), GiZ] := GrDayObj.Symbol;
                            if GbColor then begin
                                GtmHEXColor[Date2DMY(GdDate, 1), GiZ] := GuStdServices.Dec2Hex(GrDayObj."Color Value Duty Scheduling", true, 75);
                            end;
                            GrVarRec."Code 5" := GrDayObj."No.";
                            GbValueIsDayObject := true;
                        end;
                    end;

                    LbAbsDay1 := false;
                    if (GrTimePlan."TA No. Absent Day 1" <> '') and (GrTimeAcc.Get(GrTimePlan."TA No. Absent Day 1")) then begin
                        GtmValue[Date2DMY(GdDate, 1), GiZ] := GrTimeAcc.Character + '-';
                        if GbColor then begin
                            GtmHEXColor[Date2DMY(GdDate, 1), GiZ] := GuStdServices.Dec2Hex(GrTimeAcc."Color Value Duty Scheduling", true, 75);
                        end;
                        GrVarRec."Code 6" := GrTimeAcc."No.";
                        LbAbsDay1 := true;
                        GbValueIsDayObject := false;
                        GbValueIsTimeAccount := true;
                    end;
                    if (GrTimePlan."TA No. Absent Day 2" <> '') and (GrTimeAcc.Get(GrTimePlan."TA No. Absent Day 2")) then begin
                        if LbAbsDay1 = true then begin
                            GtmValue[Date2DMY(GdDate, 1), GiZ] := CopyStr(GtmValue[Date2DMY(GdDate, 1), GiZ], 1,
                                                                   StrLen(GtmValue[Date2DMY(GdDate, 1), GiZ]) - 1) +
                                                                   GrTimeAcc.Character;
                        end else begin
                            GtmValue[Date2DMY(GdDate, 1), GiZ] := '-' + GrTimeAcc.Character;
                        end;
                        GrVarRec."Code 6" := GrTimeAcc."No.";
                        if GbColor then begin
                            GtmHEXColor[Date2DMY(GdDate, 1), GiZ] := GuStdServices.Dec2Hex(GrTimeAcc."Color Value Duty Scheduling", true, 75);
                        end;
                        GbValueIsDayObject := false;
                        GbValueIsTimeAccount := true;
                    end;

                    GrVarRec.Modify;

                    GbExisting := false;
                    if GbValueIsDayObject then begin
                        for GiTemp := 1 to 50 do begin
                            if (GtmKeyDayObjects[GiTemp, 1] = '') and (GbExisting = false) then begin
                                GtmKeyDayObjects[GiTemp, 1] := GrDayObj."No.";
                                GtmKeyDayObjects[GiTemp, 2] := GtmValue[Date2DMY(GdDate, 1), GiZ];
                                GtmKeyDayObjects[GiTemp, 3] := GrDayObj."Description 2";
                                if GbColor then begin
                                    GtmKeyDayObjects[GiTemp, 4] := GtmHEXColor[Date2DMY(GdDate, 1), GiZ];
                                end;
                                GbExisting := true;
                            end else
                                if GtmKeyDayObjects[GiTemp, 1] = GrDayObj."No." then begin
                                    GbExisting := true;
                                end;
                        end;

                    end else
                        if GbValueIsTimeAccount then begin
                            for GiTemp := 1 to 50 do begin
                                if (GtmKeyTimeAccounts[GiTemp, 1] = '') and (GbExisting = false) then begin
                                    GtmKeyTimeAccounts[GiTemp, 1] := GrTimeAcc."No.";
                                    GtmKeyTimeAccounts[GiTemp, 2] := GtmValue[Date2DMY(GdDate, 1), GiZ];
                                    GtmKeyTimeAccounts[GiTemp, 3] := GrTimeAcc."Description 2";
                                    if GbColor then begin
                                        GtmKeyTimeAccounts[GiTemp, 4] := GtmHEXColor[Date2DMY(GdDate, 1), GiZ];
                                    end;
                                    GbExisting := true;
                                end else
                                    if GtmKeyTimeAccounts[GiTemp, 1] = GrTimeAcc."No." then begin
                                        GbExisting := true;
                                    end;
                            end;
                        end;

                until GrTimePlan.Next = 0;
            end;

            GdDate := GdDate + 1;
        until (GdDate > GdToDate) or (GiRecCount = 250000);

        GiLastKey := 1;
        for GiTemp := 1 to 50 do begin
            if GtmKeyDayObjects[GiTemp, 1] <> '' then begin
                GtmKey[GiTemp, 1] := GtmKeyDayObjects[GiTemp, 1];
                GtmKey[GiTemp, 2] := GtmKeyDayObjects[GiTemp, 2];
                GtmKey[GiTemp, 3] := GtmKeyDayObjects[GiTemp, 3];
                GtmKey[GiTemp, 4] := GtmKeyDayObjects[GiTemp, 4];
            end else begin
                GiLastKey := GiTemp - 1;
                GiTemp := 50;
            end;
        end;

        for GiTemp := 1 to 50 do begin
            if GtmKeyTimeAccounts[GiTemp, 1] <> '' then begin
                GtmKey[GiLastKey + GiTemp, 1] := GtmKeyTimeAccounts[GiTemp, 1];
                GtmKey[GiLastKey + GiTemp, 2] := GtmKeyTimeAccounts[GiTemp, 2];
                GtmKey[GiLastKey + GiTemp, 3] := GtmKeyTimeAccounts[GiTemp, 3];
                GtmKey[GiLastKey + GiTemp, 4] := GtmKeyTimeAccounts[GiTemp, 4];
            end else begin
                GiLastKey := GiLastKey + GiTemp;
                GiTemp := 50;
            end;
        end;

        exit(true);
    end;

    [Scope('Internal')]
    procedure OutputWeekday()
    begin
        GrDate.Reset;
        GrDate.SetRange(GrDate."Period Start", GdDate);
        if GrDate.Find('-') then begin
            GiWeekday := GrDate."Period No.";
            GtWeekday := Format(GrDate."Period Name", 2);
        end else begin
            GiWeekday := 0;
        end;
    end;
}

