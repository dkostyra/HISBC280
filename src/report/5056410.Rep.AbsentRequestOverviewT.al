report 5056410 "HISAbsent Request Overview/T"
{
    DefaultLayout = RDLC;
    RDLCLayout = './src/layout/AbsentRequestOverviewT.rdlc';
    ApplicationArea = All;
    Caption = 'Absent Request Overview';
    UsageCategory = ReportsAndAnalysis;

    dataset
    {
        dataitem("Employee/T"; "Employee/T")
        {
            DataItemTableView = SORTING("No.");
            PrintOnlyIfDetail = true;
            RequestFilterFields = "No.", "Department No.", "Division No.", "Activity No.", "Company No.", "Pay Group No.";
            column(FORMAT_TODAY_0_4_; Format(Today, 0, 4))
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
            column("USERID"; UserId)
            {
            }
            column(AbsentRequestrOverviewCaption; AbsentRequestOverviewCaptionLbl)
            {
            }
            column(Objekt_5056410CaptionLbl; Objekt_5056410CaptionLbl)
            {
            }
            column(Nr_Caption; Nr_CaptionLbl)
            {
            }
            column(NameCaption; NameCaptionLbl)
            {
            }
            column(VertreterCaption; VertreterCaptionLbl)
            {
            }
            column(VorgesetzterCaption; VorgesetzterCaptionLbl)
            {
            }
            column(DatumCaption; DatumCaptionLbl)
            {
            }
            column(GrundCaption; GrundCaptionLbl)
            {
            }
            column(KommentarCaption; KommentarCaptionLbl)
            {
            }
            column(BemerkungCaption; BemerkungCaptionLbl)
            {
            }
            column(StatusCaption; StatusCaptionLbl)
            {
            }
            column(GenehmigtCaption; GenehmigtCaptionLbl)
            {
            }
            column(JaCaption; JaCaptionLbl)
            {
            }
            column(NeinCaption; NeinCaptionLbl)
            {
            }
            dataitem("Absent Time Application/T"; "Absent Time Application/T")
            {
                DataItemLink = "Employee No." = FIELD("No.");
                DataItemTableView = SORTING("Employee No.", "From Date", "To Date", "Line No.");
                column(Vorgangs_No; "Absent Time Application/T"."Process No.")
                {
                }
                column(Employee_No; "Absent Time Application/T"."Employee No.")
                {
                }
                column(Employee_Name; "Absent Time Application/T".Name)
                {
                }
                column(TA_No_Absent_Day_1; "Absent Time Application/T"."TA Descr. Absent Day 1")
                {
                }
                column(TA_No_Absent_Day_2; "Absent Time Application/T"."TA Descr. Absent Day 2")
                {
                }
                column(Form_Date; "From Date")
                {
                }
                column(To_Date; "To Date")
                {
                }
                column(From_Date_To_Date; 'Von ' + Format("From Date") + ' bis ' + Format("To Date"))
                {
                }
                column(Status_Appl_Management; "Status Appl. Management")
                {
                }
                column(Comment; Comment)
                {
                }
                column(Stand_In_Name_1; "Absent Time Application/T"."Stand-In Name 1")
                {
                }
                column(Stand_In_Confirmation_y_1; "Absent Time Application/T"."Stand-In Confirmation y 1")
                {
                }
                column(Stand_In_Confirmation_n_1; "Absent Time Application/T"."Stand-In Confirmation n 1")
                {
                }
                column(Comment_on_Stand_In_1; "Absent Time Application/T"."Comment on Stand-In 1")
                {
                }
                column(Stand_In_Date_1; "Absent Time Application/T"."Stand-In Date 1")
                {
                }
                column(Stand_In_Name_2; "Absent Time Application/T"."Stand-In Name 2")
                {
                }
                column(Stand_In_Confirmation_y_2; "Absent Time Application/T"."Stand-In Confirmation y 2")
                {
                }
                column(Stand_In_Confirmation_n_2; "Absent Time Application/T"."Stand-In Confirmation n 2")
                {
                }
                column(Comment_on_Stand_In_2; "Absent Time Application/T"."Comment on Stand-In 2")
                {
                }
                column(Stand_In_Date_2; "Absent Time Application/T"."Stand-In Date 2")
                {
                }
                column(Stand_In_Name_3; "Absent Time Application/T"."Stand-In Name 3")
                {
                }
                column(Stand_In_Confirmation_y_3; "Absent Time Application/T"."Stand-In Confirmation y 3")
                {
                }
                column(Stand_In_Confirmation_n_3; "Absent Time Application/T"."Stand-In Confirmation n 3")
                {
                }
                column(Comment_on_Stand_In_3; "Absent Time Application/T"."Comment on Stand-In 3")
                {
                }
                column(Stand_In_Date_3; "Absent Time Application/T"."Stand-In Date 3")
                {
                }
                column(Stand_In_Name_4; "Absent Time Application/T"."Stand-In Name 4")
                {
                }
                column(Stand_In_Confirmation_y_4; "Absent Time Application/T"."Stand-In Confirmation y 4")
                {
                }
                column(Stand_In_Confirmation_n_4; "Absent Time Application/T"."Stand-In Confirmation n 4")
                {
                }
                column(Comment_on_Stand_In_4; "Absent Time Application/T"."Comment on Stand-In 4")
                {
                }
                column(Stand_In_Date_4; "Absent Time Application/T"."Stand-In Date 4")
                {
                }
                column(Stand_In_Name_5; "Absent Time Application/T"."Stand-In Name 5")
                {
                }
                column(Stand_In_Confirmation_y_5; "Absent Time Application/T"."Stand-In Confirmation y 5")
                {
                }
                column(Stand_In_Confirmation_n_5; "Absent Time Application/T"."Stand-In Confirmation n 5")
                {
                }
                column(Comment_on_Stand_In_5; "Absent Time Application/T"."Comment on Stand-In 5")
                {
                }
                column(Stand_In_Date_5; "Absent Time Application/T"."Stand-In Date 5")
                {
                }
                column(Stand_In_Name_6; "Absent Time Application/T"."Stand-In Name 6")
                {
                }
                column(Stand_In_Confirmation_y_6; "Absent Time Application/T"."Stand-In Confirmation y 6")
                {
                }
                column(Stand_In_Confirmation_n_6; "Absent Time Application/T"."Stand-In Confirmation n 6")
                {
                }
                column(Comment_on_Stand_In_6; "Absent Time Application/T"."Comment on Stand-In 6")
                {
                }
                column(Stand_In_Date_6; "Absent Time Application/T"."Stand-In Date 6")
                {
                }
                column(Superior_Name_1; "Absent Time Application/T"."Superior Name 1")
                {
                }
                column(Superior_In_Confirmation_y_1; "Absent Time Application/T"."Superior Confirmation y 1")
                {
                }
                column(Superior_In_Confirmation_n_1; "Absent Time Application/T"."Superior Confirmation n 1")
                {
                }
                column(Comment_on_Superior_In_1; "Absent Time Application/T"."Comment on Superior 1")
                {
                }
                column(Superior_Date_1; "Absent Time Application/T"."Superior Date 1")
                {
                }
                column(Superior_Name_2; "Absent Time Application/T"."Superior Name 2")
                {
                }
                column(Superior_In_Confirmation_y_2; "Absent Time Application/T"."Superior Confirmation y 2")
                {
                }
                column(Superior_In_Confirmation_n_2; "Absent Time Application/T"."Superior Confirmation n 2")
                {
                }
                column(Comment_on_Superior_In_2; "Absent Time Application/T"."Comment on Superior 2")
                {
                }
                column(Superior_Date_2; "Absent Time Application/T"."Superior Date 2")
                {
                }
                column(Superior_Name_3; "Absent Time Application/T"."Superior Name 3")
                {
                }
                column(Superior_In_Confirmation_y_3; "Absent Time Application/T"."Superior Confirmation y 3")
                {
                }
                column(Superior_In_Confirmation_n_3; "Absent Time Application/T"."Superior Confirmation n 3")
                {
                }
                column(Comment_on_Superior_In_3; "Absent Time Application/T"."Comment on Superior 3")
                {
                }
                column(Superior_Date_3; "Absent Time Application/T"."Superior Date 3")
                {
                }
                column(Superior_Name_4; "Absent Time Application/T"."Superior Name 4")
                {
                }
                column(Superior_In_Confirmation_y_4; "Absent Time Application/T"."Superior Confirmation y 4")
                {
                }
                column(Superior_In_Confirmation_n_4; "Absent Time Application/T"."Superior Confirmation n 4")
                {
                }
                column(Comment_on_Superior_In_4; "Absent Time Application/T"."Comment on Superior 4")
                {
                }
                column(Superior_Date_4; "Absent Time Application/T"."Superior Date 4")
                {
                }
                column(Superior_Name_5; "Absent Time Application/T"."Superior Name 5")
                {
                }
                column(Superior_In_Confirmation_y_5; "Absent Time Application/T"."Superior Confirmation y 5")
                {
                }
                column(Superior_In_Confirmation_n_5; "Absent Time Application/T"."Superior Confirmation n 5")
                {
                }
                column(Comment_on_Superior_In_5; "Absent Time Application/T"."Comment on Superior 5")
                {
                }
                column(Superior_Date_5; "Absent Time Application/T"."Superior Date 5")
                {
                }
                column(Superior_Name_6; "Absent Time Application/T"."Superior Name 6")
                {
                }
                column(Superior_In_Confirmation_y_6; "Absent Time Application/T"."Superior Confirmation y 6")
                {
                }
                column(Superior_In_Confirmation_n_6; "Absent Time Application/T"."Superior Confirmation n 6")
                {
                }
                column(Comment_on_Superior_In_6; "Absent Time Application/T"."Comment on Superior 6")
                {
                }
                column(Superior_Date_6; "Absent Time Application/T"."Superior Date 6")
                {
                }

                trigger OnAfterGetRecord()
                var
                    LbTA1: Boolean;
                    LbTA2: Boolean;
                begin
                    if GcFilterStandIn <> '' then begin
                        if ("Absent Time Application/T"."Stand-In No. 1" <> GcFilterStandIn) and
                           ("Absent Time Application/T"."Stand-In No. 2" <> GcFilterStandIn) and
                           ("Absent Time Application/T"."Stand-In No. 3" <> GcFilterStandIn) and
                           ("Absent Time Application/T"."Stand-In No. 4" <> GcFilterStandIn) and
                           ("Absent Time Application/T"."Stand-In No. 5" <> GcFilterStandIn) and
                           ("Absent Time Application/T"."Stand-In No. 6" <> GcFilterStandIn) then begin
                            CurrReport.Skip;
                        end;
                    end;
                    if GcFilterSuperior <> '' then begin
                        if ("Absent Time Application/T"."Superior No. 1" <> GcFilterSuperior) and
                           ("Absent Time Application/T"."Superior No. 2" <> GcFilterSuperior) and
                           ("Absent Time Application/T"."Superior No. 3" <> GcFilterSuperior) and
                           ("Absent Time Application/T"."Superior No. 4" <> GcFilterSuperior) and
                           ("Absent Time Application/T"."Superior No. 5" <> GcFilterSuperior) and
                           ("Absent Time Application/T"."Superior No. 6" <> GcFilterSuperior) then begin
                            CurrReport.Skip;
                        end;
                    end;

                    if GcTAGr <> '' then begin
                        LbTA1 := false;
                        LbTA2 := false;
                        GrTimeAccountGroupLine.Reset;
                        GrTimeAccountGroupLine.SetRange("Time Account Group No.", GcTAGr);
                        GrTimeAccountGroupLine.SetRange("Time Account No.", "Absent Time Application/T"."TA No. Absent Day 1");
                        if GrTimeAccountGroupLine.Find('-') then
                            LbTA1 := true;
                        GrTimeAccountGroupLine.Reset;
                        GrTimeAccountGroupLine.SetRange("Time Account Group No.", GcTAGr);
                        GrTimeAccountGroupLine.SetRange("Time Account No.", "Absent Time Application/T"."TA No. Absent Day 2");
                        if GrTimeAccountGroupLine.Find('-') then
                            LbTA2 := true;
                        if (LbTA1 = false) and (LbTA2 = false) then
                            CurrReport.Skip;
                    end;
                end;

                trigger OnPreDataItem()
                begin
                    "Absent Time Application/T".SetRange("From Date", GdFrDate, GdToDate);
                    "Absent Time Application/T".SetRange("Clocking Type", "Absent Time Application/T"."Clocking Type"::" ");
                    case GoFilterStatus of
                        GoFilterStatus::" ":
                            begin
                                "Absent Time Application/T".SetRange("Status Appl. Management", 1, 4);
                            end;
                        GoFilterStatus::Open:
                            begin
                                "Absent Time Application/T".SetRange("Status Appl. Management", 1);
                            end;
                        GoFilterStatus::Rejected:
                            begin
                                "Absent Time Application/T".SetRange("Status Appl. Management", 2);
                            end;
                        GoFilterStatus::Approved:
                            begin
                                "Absent Time Application/T".SetRange("Status Appl. Management", 3);
                            end;
                        GoFilterStatus::Cancelled:
                            begin
                                GrAbsentTimeApplikation.SetRange("Status Appl. Management", 4);
                            end;
                    end;
                end;
            }

            trigger OnAfterGetRecord()
            var
                LbTA1: Boolean;
                LbTA2: Boolean;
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

                GrAbsentTimeApplikation.Reset;
                GrAbsentTimeApplikation.SetRange("Employee No.", "No.");
                GrAbsentTimeApplikation.SetRange("From Date", GdFrDate, GdToDate);
                GrAbsentTimeApplikation.SetRange("Clocking Type", GrAbsentTimeApplikation."Clocking Type"::" ");
                case GoFilterStatus of
                    GoFilterStatus::" ":
                        begin
                            GrAbsentTimeApplikation.SetRange("Status Appl. Management", 1, 4);
                        end;
                    GoFilterStatus::Open:
                        begin
                            GrAbsentTimeApplikation.SetRange("Status Appl. Management", 1);
                        end;
                    GoFilterStatus::Rejected:
                        begin
                            GrAbsentTimeApplikation.SetRange("Status Appl. Management", 2);
                        end;
                    GoFilterStatus::Approved:
                        begin
                            GrAbsentTimeApplikation.SetRange("Status Appl. Management", 3);
                        end;
                    GoFilterStatus::Cancelled:
                        begin
                            GrAbsentTimeApplikation.SetRange("Status Appl. Management", 4);
                        end;
                end;

                LbTA1 := false;
                LbTA2 := false;
                if GcTAGr <> '' then begin
                    GrAbsentTimeApplikation.SetFilter("TA No. Absent Day 1", GtFilterTAGr);
                    if GrAbsentTimeApplikation.Find('-') then
                        LbTA1 := true;
                    GrAbsentTimeApplikation.SetFilter("TA No. Absent Day 2", GtFilterTAGr);
                    if GrAbsentTimeApplikation.Find('-') then
                        LbTA2 := true;
                    if (LbTA1 = false) and (LbTA2 = false) then
                        CurrReport.Skip;
                end else begin
                    if not GrAbsentTimeApplikation.Find('-') then
                        CurrReport.Skip;
                end;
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
                    Caption = 'Option';
                    field(GbInclAllModDea; GbInclAllModDea)
                    {
                        ApplicationArea = All;
                        Caption = 'Incl. All Inactive Modules';
                    }
                    field(GbInclProcDea; GbInclProcDea)
                    {
                        ApplicationArea = All;
                        Caption = 'Incl. Inactive Processing';
                        OptionCaption = 'Incl. Inactive Processing';
                    }
                    field(GbExclRepDea; GbExclRepDea)
                    {
                        ApplicationArea = All;
                        Caption = 'Excl. Inactive Reports';
                    }
                    field(GdFrDate; GdFrDate)
                    {
                        ApplicationArea = All;
                        Caption = 'From Date';

                        trigger OnValidate()
                        begin
                            GdToDate := GuStdServices.TvGoMonth(GdFrDate, 1, false, false) - 1;
                        end;
                    }
                    field(GdToDate; GdToDate)
                    {
                        ApplicationArea = All;
                        Caption = 'To Date';
                    }
                    field(GcTAGr; GcTAGr)
                    {
                        ApplicationArea = All;
                        Caption = 'Time Account Group';
                        TableRelation = "Time Account Group/T";
                    }
                    field(GoFilterStatus; GoFilterStatus)
                    {
                        ApplicationArea = All;
                        Caption = 'Filter Status';
                        OptionCaption = ' ,Open,Rejected,Approved,Cancelled';
                    }
                    field(GcFilterStandIn; GcFilterStandIn)
                    {
                        ApplicationArea = All;
                        Caption = 'Stand-In Filter';
                        TableRelation = "Employee/T"."No.";
                    }
                    field(GcFilterSuperior; GcFilterSuperior)
                    {
                        ApplicationArea = All;
                        Caption = 'Superior Filter';
                        TableRelation = "Employee/T"."No.";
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
        begin
            GrSetup.Get('1');
            GdFrDate := GrSetup."GE/Begin of Current Period";
            GdToDate := GrSetup."GE/End of Current Period";
        end;
    }

    labels
    {
    }

    trigger OnPreReport()
    begin
        GtFilterTAGr := '';
        if GcTAGr <> '' then begin
            GrTimeAccountGroupLine.Reset;
            GrTimeAccountGroupLine.SetRange("Time Account Group No.", GcTAGr);
            if GrTimeAccountGroupLine.Find('-') then begin
                repeat
                    if GtFilterTAGr = '' then
                        GtFilterTAGr := GrTimeAccountGroupLine."Time Account No."
                    else
                        GtFilterTAGr := GtFilterTAGr + '|' + GrTimeAccountGroupLine."Time Account No.";
                until GrTimeAccountGroupLine.Next = 0;
            end;
        end;
    end;

    var
        GuStdServices: Codeunit "StandardServices/T";
        GrSetup: Record "TempVision Setup Vol.1/T";
        GrAbsentTimeApplikation: Record "Absent Time Application/T";
        GrTimeAccountGroupLine: Record "Time Account Group Line/T";
        GbInclAllModDea: Boolean;
        GbInclProcDea: Boolean;
        GbExclRepDea: Boolean;
        Nr_CaptionLbl: Label 'No.';
        NameCaptionLbl: Label 'Name';
        VertreterCaptionLbl: Label 'Stand-In';
        VorgesetzterCaptionLbl: Label 'Superior';
        DatumCaptionLbl: Label 'Date';
        GrundCaptionLbl: Label 'Reason 1 / 2';
        KommentarCaptionLbl: Label 'Comment';
        BemerkungCaptionLbl: Label 'Comment';
        StatusCaptionLbl: Label 'Status';
        CurrReport_PAGENOCaptionLbl: Label 'Page';
        AbsentRequestOverviewCaptionLbl: Label 'Workflow Overview';
        Objekt_5056410CaptionLbl: Label 'Object 5056410';
        GenehmigtCaptionLbl: Label 'Approved';
        JaCaptionLbl: Label 'Yes';
        NeinCaptionLbl: Label 'No';
        GcFilterStandIn: Code[20];
        GcFilterSuperior: Code[20];
        GdFrDate: Date;
        GdToDate: Date;
        GoFilterStatus: Option " ",Open,Rejected,Approved,Cancelled;
        GcTAGr: Code[10];
        GtFilterTAGr: Text[250];
}

