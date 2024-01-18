report 5056408 "HISShift Scheduling Week/T"
{
    DefaultLayout = RDLC;
    RDLCLayout = './src/layout/ShiftSchedulingWeekT.rdlc';
    ApplicationArea = All;
    Caption = 'Shift Scheduling Week';
    UsageCategory = ReportsAndAnalysis;

    dataset
    {
        dataitem("Employee/T"; "Employee/T")
        {
            RequestFilterFields = "No.", "Department No.", "Division No.", "Activity No.", "Company No.", "Pay Group No.", "Group No. 1", "Group No. 2", "Group No. 3", "Time Object No.";
            column(FORMAT_TODAY_0_4_; Format(Today, 0, 4))
            {
            }
            column(COMPANYNAME; CompanyName)
            {
            }
            column(CurrReport_PAGENO; CurrReport.PageNo)
            {
            }
            column("USERID"; UserId)
            {
            }
            column(GETFILTERS__; GetFilters())
            {
            }
            column(STRSUBSTNO_GiWeekNo_GiFrYear_; StrSubstNo('%1 %2 / %3', TgText008, GiWeekNo, GiFrYear))
            {
            }
            column(Employee_T_Name; Name)
            {
            }
            column(Employee_T__No__; "No.")
            {
            }
            column(GtOrgFormBez; GtOrgFormBez)
            {
            }
            column(GcOrgFormNo; GcOrgFormNo)
            {
            }
            column(GtOrgForm; GtOrgForm)
            {
            }
            column(GtmDaySymbolHeader_1_; GtmDaySymbolHeader[1])
            {
            }
            column(GtmDaySymbolHeader_2_; GtmDaySymbolHeader[2])
            {
            }
            column(GtmDaySymbolHeader_3_; GtmDaySymbolHeader[3])
            {
            }
            column(GtmDaySymbolHeader_4_; GtmDaySymbolHeader[4])
            {
            }
            column(GtmDaySymbolHeader_5_; GtmDaySymbolHeader[5])
            {
            }
            column(GtmDaySymbolHeader_6_; GtmDaySymbolHeader[6])
            {
            }
            column(GtmDaySymbolHeader_7_; GtmDaySymbolHeader[7])
            {
            }
            column(GtmDaySymbol_7_; GtmDaySymbol[7])
            {
            }
            column(GtmDaySymbol_6_; GtmDaySymbol[6])
            {
            }
            column(GtmDaySymbol_5_; GtmDaySymbol[5])
            {
            }
            column(GtmDaySymbol_4_; GtmDaySymbol[4])
            {
            }
            column(GtmDaySymbol_3_; GtmDaySymbol[3])
            {
            }
            column(GtmDaySymbol_2_; GtmDaySymbol[2])
            {
            }
            column(GtmDaySymbol_1_; GtmDaySymbol[1])
            {
            }
            column(GtmColor_1_; GtmColor[1])
            {
            }
            column(GtmColor_2_; GtmColor[2])
            {
            }
            column(GtmColor_3_; GtmColor[3])
            {
            }
            column(GtmColor_4_; GtmColor[4])
            {
            }
            column(GtmColor_5_; GtmColor[5])
            {
            }
            column(GtmColor_6_; GtmColor[6])
            {
            }
            column(GtmColor_7_; GtmColor[7])
            {
            }
            column(SchichtplanungCaption; SchichtplanungCaptionLbl)
            {
            }
            column(CurrReport_PAGENOCaption; CurrReport_PAGENOCaptionLbl)
            {
            }
            column(NameCaption; NameCaptionLbl)
            {
            }
            column(Nr_Caption; Nr_CaptionLbl)
            {
            }
            column(GbColor; GbColor)
            {
            }
            column(Objekt_5056408CaptionLbl; Objekt_5056408CaptionLbl)
            {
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
                        GrDepartment.SetRange(GrDepartment."Org-Form Type", 0);
                        GrDepartment.SetRange(GrDepartment."Org-Form Code", "Employee/T"."Department No.");
                        if GrDepartment.Find('-') then
                            GtOrgFormBez := GrDepartment.Description;
                        if GcOrgFormNo = '' then begin
                            GtOrgFormBez := GrDepartment.Description;
                            GcOrgFormNo := "Employee/T"."Department No.";
                        end;
                        if GcOrgFormNo <> "Employee/T"."Department No." then begin
                            GcOrgFormNo := "Employee/T"."Department No.";
                            if not Fill then begin
                                CurrReport.Skip;
                            end;
                        end else begin
                            if not Fill then begin
                                CurrReport.Skip;
                            end;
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
                        GrDivision.SetRange(GrDivision."Org-Form Type", 1);
                        GrDivision.SetRange(GrDivision."Org-Form Code", "Employee/T"."Division No.");
                        if GrDivision.Find('-') then
                            GtOrgFormBez := GrDivision.Description;
                        if GcOrgFormNo = '' then begin
                            GtOrgFormBez := GrDivision.Description;
                            GcOrgFormNo := "Employee/T"."Division No.";
                        end;
                        if GcOrgFormNo <> "Employee/T"."Division No." then begin
                            GcOrgFormNo := "Employee/T"."Division No.";
                            if not Fill then begin
                                CurrReport.Skip;
                            end;
                        end else begin
                            if not Fill then begin
                                CurrReport.Skip;
                            end;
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
                        GrActivity.SetRange(GrActivity."Org-Form Type", 2);
                        GrActivity.SetRange(GrActivity."Org-Form Code", "Employee/T"."Activity No.");
                        if GrActivity.Find('-') then
                            GtOrgFormBez := GrActivity.Description;
                        if GcOrgFormNo = '' then begin
                            GcOrgFormNo := "Employee/T"."Activity No.";
                            GtOrgFormBez := GrActivity.Description;
                        end;
                        if GcOrgFormNo <> "Employee/T"."Activity No." then begin
                            GcOrgFormNo := "Employee/T"."Activity No.";
                            if not Fill then begin
                                CurrReport.Skip;
                            end;
                        end else begin
                            if not Fill then begin
                                CurrReport.Skip;
                            end;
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
                        GrComp.Reset;
                        GrComp.SetRange(GrComp."Org-Form Type", 3);
                        GrComp.SetRange(GrComp."Org-Form Code", "Employee/T"."Company No.");
                        if GrComp.Find('-') then
                            GtOrgFormBez := GrComp.Description;
                        if GcOrgFormNo = '' then begin
                            GtOrgFormBez := GrComp.Description;
                            GcOrgFormNo := "Employee/T"."Company No.";
                        end;
                        if GcOrgFormNo <> "Employee/T"."Company No." then begin
                            GcOrgFormNo := "Employee/T"."Company No.";
                            if not Fill then begin
                                CurrReport.Skip;
                            end;
                        end else begin
                            if not Fill then begin
                                CurrReport.Skip;
                            end;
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
                        GrPayGroup.SetRange(GrPayGroup."Org-Form Type", 4);
                        GrPayGroup.SetRange(GrPayGroup."Org-Form Code", "Employee/T"."Pay Group No.");
                        if GrPayGroup.Find('-') then
                            GtOrgFormBez := GrPayGroup.Description;
                        if GcOrgFormNo = '' then begin
                            GcOrgFormNo := "Employee/T"."Pay Group No.";
                            GtOrgFormBez := GrPayGroup.Description;
                        end;
                        if GcOrgFormNo <> "Employee/T"."Pay Group No." then begin
                            GcOrgFormNo := "Employee/T"."Pay Group No.";
                            if not Fill then begin
                                CurrReport.Skip;
                            end;
                        end else begin
                            if not Fill then begin
                                CurrReport.Skip;
                            end;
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
                        GrGroup1.SetRange(GrGroup1."Org-Form Type", 5);
                        GrGroup1.SetRange(GrGroup1."Org-Form Code", "Employee/T"."Group No. 1");
                        if GrGroup1.Find('-') then
                            GtOrgFormBez := GrGroup1.Description;
                        if GcOrgFormNo = '' then begin
                            GcOrgFormNo := "Employee/T"."Group No. 1";
                            GtOrgFormBez := GrGroup1.Description;
                        end;
                        if GcOrgFormNo <> "Employee/T"."Group No. 1" then begin
                            GcOrgFormNo := "Employee/T"."Group No. 1";
                            if not Fill then begin
                                CurrReport.Skip;
                            end;
                        end else begin
                            if not Fill then begin
                                CurrReport.Skip;
                            end;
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
                        GrGroup2.SetRange(GrGroup2."Org-Form Type", 6);
                        GrGroup2.SetRange(GrGroup2."Org-Form Code", "Employee/T"."Group No. 2");
                        if GrGroup2.Find('-') then
                            GtOrgFormBez := GrGroup2.Description;
                        if GcOrgFormNo = '' then begin
                            GcOrgFormNo := "Employee/T"."Group No. 2";
                            GtOrgFormBez := GrGroup2.Description;
                        end;
                        if GcOrgFormNo <> "Employee/T"."Group No. 2" then begin
                            GcOrgFormNo := "Employee/T"."Group No. 2";
                            if not Fill then begin
                                CurrReport.Skip;
                            end;
                        end else begin
                            if not Fill then begin
                                CurrReport.Skip;
                            end;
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
                        GrGroup3.SetRange(GrGroup3."Org-Form Type", 7);
                        GrGroup3.SetRange(GrGroup3."Org-Form Code", "Employee/T"."Group No. 3");
                        if GrGroup3.Find('-') then
                            GtOrgFormBez := GrGroup3.Description;
                        if GcOrgFormNo = '' then begin
                            GcOrgFormNo := "Employee/T"."Group No. 3";
                            GtOrgFormBez := GrGroup3.Description;
                        end;
                        if GcOrgFormNo <> "Employee/T"."Group No. 3" then begin
                            GcOrgFormNo := "Employee/T"."Group No. 3";
                            if not Fill then begin
                                CurrReport.Skip;
                            end;
                        end else begin
                            if not Fill then begin
                                CurrReport.Skip;
                            end;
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
                            GtOrgFormBez := GrTimeObj.Description;
                        if GcOrgFormNo = '' then begin
                            GcOrgFormNo := "Employee/T"."Time Object No.";
                            GtOrgFormBez := GrTimeObj.Description;
                        end;
                        if GcOrgFormNo <> "Employee/T"."Time Object No." then begin
                            GcOrgFormNo := "Employee/T"."Time Object No.";
                            if not Fill then begin
                                CurrReport.Skip;
                            end;
                        end else begin
                            if not Fill then begin
                                CurrReport.Skip;
                            end;
                        end;
                    end;
                end;
            end;

            trigger OnPreDataItem()
            begin
                GrDate.SetRange(GrDate."Period Start", GdFrDate);
                if GrDate.Find('-') then begin
                    GiWeekNo := Date2DWY(GdFrDate, 2);
                end else begin
                    GiWeekNo := 0;
                end;
                GiFrYear := Date2DMY(GdFrDate, 3);

                if GuStdServices.TvWeekDay(GdFrDate) = 7 then begin
                    GiWeekNo := GiWeekNo + 1;
                    GiFrYear := Date2DMY(GdFrDate + 1, 3);
                end;

                CR := 13;
                LF := 10;
            end;
        }
    }

    requestpage
    {

        layout
        {
            area(content)
            {
                group(Option)
                {
                    field(GdFrDate; GdFrDate)
                    {
                        ApplicationArea = All;
                        Caption = 'From Date';

                        trigger OnValidate()
                        begin
                            GdToDate := GdFrDate + 6;
                        end;
                    }
                    field(GdToDate; GdToDate)
                    {
                        ApplicationArea = All;
                        Caption = 'To Date';
                        Editable = false;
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

        trigger OnInit()
        begin
            if not GuStdServices.TvUserPermissionCheckReport(CurrReport.ObjectId(false)) then begin
                CurrReport.Quit;
            end;
        end;

        trigger OnOpenPage()
        var
            LdDate: Date;
        begin
            LdDate := Today;
            while (GuStdServices.TvWeekDay(LdDate) <> 1) do begin
                LdDate := LdDate - 1;
            end;
            GdFrDate := LdDate;
            GdToDate := GdFrDate + 6;

            GbColor := false;
        end;
    }

    labels
    {
    }

    var
        GuStdServices: Codeunit "StandardServices/T";
        GrDate: Record Date;
        GrTimePlan: Record "Time Planning/T";
        GrTimeAcc: Record "Time Account/T";
        GrDayObj: Record "Day Object/T";
        GrTargetObj: Record "Target Object/T";
        GrDepartment: Record "Org-Form/T";
        GrDivision: Record "Org-Form/T";
        GrActivity: Record "Org-Form/T";
        GrComp: Record "Org-Form/T";
        GrPayGroup: Record "Org-Form/T";
        GrGroup1: Record "Org-Form/T";
        GrGroup2: Record "Org-Form/T";
        GrGroup3: Record "Org-Form/T";
        GrTimeObj: Record "Time Object/T";
        GiI: Integer;
        GtmDaySymbol: array[7] of Text[250];
        GtmDaySymbolHeader: array[7] of Text[30];
        GdFrDate: Date;
        GdToDate: Date;
        TgField001: Label 'Departm:';
        TgField002: Label 'Division:';
        TgField003: Label 'Activity:';
        TgField004: Label 'Company:';
        TgField005: Label 'Pay Group:';
        TgField006: Label 'Group 1:';
        TgField007: Label 'Group 2:';
        TgField008: Label 'Group 3:';
        TgField009: Label 'Time Obj.:';
        TgText001: Label 'Mo';
        TgText002: Label 'Tu';
        TgText003: Label 'We';
        TgText004: Label 'Th';
        TgText005: Label 'Fr';
        TgText006: Label 'Sa';
        TgText007: Label 'Su';
        TgText008: Label 'CW';
        TgText010: Label 'Absent Day';
        TgText011: Label 'Absent Day 1. Half of Day';
        TgText012: Label 'Absent Day 2. Half of Day';
        TgText020: Label 'Comment: %1';
        SchichtplanungCaptionLbl: Label 'Shift Scheduling Week';
        CurrReport_PAGENOCaptionLbl: Label 'Page';
        NameCaptionLbl: Label 'Name';
        Nr_CaptionLbl: Label 'No.';
        GiWeekNo: Integer;
        GiFrYear: Integer;
        GtmColor: array[7] of Text[30];
        GbColor: Boolean;
        GbInclAllModDea: Boolean;
        GbInclProcDea: Boolean;
        GbExclRepDea: Boolean;
        GbInclInOut: Boolean;
        GtOrgFormBez: Text[80];
        GcOrgFormNo: Code[20];
        GcOrgFormNoOld: Code[20];
        GtOrgForm: Text[80];
        CR: Char;
        LF: Char;
        Objekt_5056408CaptionLbl: Label 'Object 5056328';

    [Scope('Internal')]
    procedure Fill(): Boolean
    var
        LdDate: Date;
        LiI: Integer;
        LtDescription: Text[250];
    begin
        LdDate := GdFrDate;
        LiI := 1;
        repeat
            ReadDaySymbol(LdDate, LtDescription);

            GtmDaySymbol[LiI] := LtDescription;
            GtmDaySymbolHeader[LiI] := ReadDaySymbolHeader(LdDate);
            GtmColor[LiI] := '';
            if GbColor then begin
                GtmColor[LiI] := ReadDayColor(LdDate);
            end;

            LdDate := LdDate + 1;
            LiI := LiI + 1;
        until LdDate > GdToDate;

        exit(true);
    end;

    [Scope('Internal')]
    procedure ReadDaySymbol(PdDate: Date; var PtDescription: Text[250])
    begin
        PtDescription := '';

        GrTimePlan.Reset;
        if GrTimePlan.Get("Employee/T"."No.", PdDate) then begin
            if (GrTimePlan."TA No. Absent Day 1" = '') and (GrTimePlan."TA No. Absent Day 2" = '') then begin
                if GrDayObj.Get(GrTimePlan."Day Object No. - Planned") then begin
                    PtDescription := GrDayObj.Description;
                    if GrTargetObj.Get(GrDayObj."Target Object No. 1") then begin
                        if (GrTargetObj."Target Begin Clocking" <> 0T) and (GrTargetObj."Target End Clocking" <> 0T) then begin
                            PtDescription := PtDescription + Format(CR) + Format(LF);
                            PtDescription := PtDescription + Format(GrTargetObj."Target Begin Clocking", 0, '<Hours24>:<Minutes,2>') + ' - ';
                            PtDescription := PtDescription + Format(GrTargetObj."Target End Clocking", 0, '<Hours24>:<Minutes,2>');
                        end;
                    end;
                    if GrTimePlan."TP/Remark" <> '' then begin
                        PtDescription := PtDescription + Format(CR) + Format(LF);
                        PtDescription := PtDescription + StrSubstNo(TgText020, GrTimePlan."TP/Remark");
                    end;
                end;
            end else begin
                if (GrTimePlan."TA No. Absent Day 1" <> '') and (GrTimePlan."TA No. Absent Day 2" <> '') then begin
                    GrTimePlan.CalcFields(GrTimePlan."TA Char. Absent Day 1");
                    GrTimePlan.CalcFields(GrTimePlan."TA Char. Absent Day 2");
                    PtDescription := TgText010;
                end;
                if (GrTimePlan."TA No. Absent Day 1" <> '') and (GrTimePlan."TA No. Absent Day 2" = '') then begin
                    GrTimePlan.CalcFields(GrTimePlan."TA Char. Absent Day 1");
                    PtDescription := TgText011;
                end;
                if (GrTimePlan."TA No. Absent Day 1" = '') and (GrTimePlan."TA No. Absent Day 2" <> '') then begin
                    GrTimePlan.CalcFields(GrTimePlan."TA Char. Absent Day 2");
                    PtDescription := TgText012;
                end;
            end;
        end;
    end;

    [Scope('Internal')]
    procedure ReadDaySymbolHeader(PdDate: Date) RtReturn: Text[30]
    begin
        RtReturn := '';

        case GuStdServices.TvWeekDay(PdDate) of
            1:
                begin
                    RtReturn := StrSubstNo('%1 %2.%3.', TgText001, Date2DMY(PdDate, 1), Date2DMY(PdDate, 2));
                end;
            2:
                begin
                    RtReturn := StrSubstNo('%1 %2.%3.', TgText002, Date2DMY(PdDate, 1), Date2DMY(PdDate, 2));
                end;
            3:
                begin
                    RtReturn := StrSubstNo('%1 %2.%3.', TgText003, Date2DMY(PdDate, 1), Date2DMY(PdDate, 2));
                end;
            4:
                begin
                    RtReturn := StrSubstNo('%1 %2.%3.', TgText004, Date2DMY(PdDate, 1), Date2DMY(PdDate, 2));
                end;
            5:
                begin
                    RtReturn := StrSubstNo('%1 %2.%3.', TgText005, Date2DMY(PdDate, 1), Date2DMY(PdDate, 2));
                end;
            6:
                begin
                    RtReturn := StrSubstNo('%1 %2.%3.', TgText006, Date2DMY(PdDate, 1), Date2DMY(PdDate, 2));
                end;
            7:
                begin
                    RtReturn := StrSubstNo('%1 %2.%3.', TgText007, Date2DMY(PdDate, 1), Date2DMY(PdDate, 2));
                end;
        end;

        exit(RtReturn);
    end;

    [Scope('Internal')]
    procedure ReadDayColor(PdDate: Date) RtColor: Text[30]
    var
        LcDayObjNo: Code[10];
        LcTaNo: Code[10];
    begin
        RtColor := '';
        GrTimePlan.Reset;
        if GrTimePlan.Get("Employee/T"."No.", PdDate) then begin
            LcDayObjNo := GrTimePlan."Day Object No. - Planned";
            if (GrTimePlan."TA No. Absent Day 1" <> '') or (GrTimePlan."TA No. Absent Day 2" <> '') then begin
                if GrTimePlan."TA No. Absent Day 1" <> '' then begin
                    LcTaNo := GrTimePlan."TA No. Absent Day 1";
                    if GrTimeAcc.Get(LcTaNo) then begin
                        RtColor := GuStdServices.Dec2Hex(255, true, 75);
                    end;
                end;
                if GrTimePlan."TA No. Absent Day 2" <> '' then begin
                    LcTaNo := GrTimePlan."TA No. Absent Day 2";
                    if GrTimeAcc.Get(LcTaNo) then begin
                        RtColor := GuStdServices.Dec2Hex(255, true, 75);
                    end;
                end;
            end else begin
                if GrDayObj.Get(LcDayObjNo) then begin
                    RtColor := GuStdServices.Dec2Hex(GrDayObj."Color Value Duty Scheduling", true, 75);
                end;
            end;
        end;

        exit(RtColor);
    end;
}

