report 5056412 "Time Correct. Req. Overview/T"
{
    DefaultLayout = RDLC;
    RDLCLayout = './src/layout/TimeCorrectReqOverviewT.rdlc';
    ApplicationArea = All;
    Caption = 'Time Correction Request Overview';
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
            column(TimeCorrectionRequestOverviewCaption; TimeCorrectionRequestOverviewCaptionLbl)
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
            column(ZeitkorrekturCaption; ZeitkorrekturLbl)
            {
            }
            column(BuchungenCaption; BuchungenLbl)
            {
            }
            column(BuchungaltCaption; BuchungaltLbl)
            {
            }
            column(BuchungneuCaption; BuchungneuLbl)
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
                column(Clocking_Type; "Absent Time Application/T"."Clocking Type")
                {
                }
                column(Clocking_Function; "Absent Time Application/T"."Clocking Function")
                {
                }
                column(Old_Clocking; "Absent Time Application/T"."Old Clocking")
                {
                }
                column(Old_Clocking_Ref; "Absent Time Application/T"."Old Clocking Ref.")
                {
                }
                column(New_Clocking; "Absent Time Application/T"."New Clocking")
                {
                }
                column(New_Clocking_Ref; "Absent Time Application/T"."New Clocking Ref.")
                {
                }

                trigger OnAfterGetRecord()
                var
                    LbTA1: Boolean;
                    LbTA2: Boolean;
                begin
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
                end;

                trigger OnPreDataItem()
                begin
                    "Absent Time Application/T".SetRange("From Date", GdFrDate, GdToDate);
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
                                GrATAppl.SetRange("Status Appl. Management", 4);
                            end;
                    end;

                    case GoFilterClockingType of
                        GoFilterClockingType::" ":
                            begin
                                "Absent Time Application/T".SetRange("Clocking Type", 1, 9);
                            end;
                        GoFilterClockingType::Coming:
                            begin
                                "Absent Time Application/T".SetRange("Clocking Type", 1);
                            end;
                        GoFilterClockingType::Leaving:
                            begin
                                "Absent Time Application/T".SetRange("Clocking Type", 2);
                            end;
                        GoFilterClockingType::Errand:
                            begin
                                "Absent Time Application/T".SetRange("Clocking Type", 3);
                            end;
                        GoFilterClockingType::Department:
                            begin
                                "Absent Time Application/T".SetRange("Clocking Type", 4);
                            end;
                        GoFilterClockingType::"Break":
                            begin
                                "Absent Time Application/T".SetRange("Clocking Type", 5);
                            end;
                        GoFilterClockingType::Info:
                            begin
                                "Absent Time Application/T".SetRange("Clocking Type", 8);
                            end;
                        GoFilterClockingType::"Order Begin Serial":
                            begin
                                "Absent Time Application/T".SetRange("Clocking Type", 9);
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

                GrATAppl.Reset;
                GrATAppl.SetRange("Employee No.", "No.");
                GrATAppl.SetRange("From Date", GdFrDate, GdToDate);
                case GoFilterStatus of
                    GoFilterStatus::" ":
                        begin
                            GrATAppl.SetRange("Status Appl. Management", 1, 4);
                        end;
                    GoFilterStatus::Open:
                        begin
                            GrATAppl.SetRange("Status Appl. Management", 1);
                        end;
                    GoFilterStatus::Rejected:
                        begin
                            GrATAppl.SetRange("Status Appl. Management", 2);
                        end;
                    GoFilterStatus::Approved:
                        begin
                            GrATAppl.SetRange("Status Appl. Management", 3);
                        end;
                    GoFilterStatus::Cancelled:
                        begin
                            GrATAppl.SetRange("Status Appl. Management", 4);
                        end;
                end;

                case GoFilterClockingType of
                    GoFilterClockingType::" ":
                        begin
                            GrATAppl.SetRange("Clocking Type", 1, 9);
                        end;
                    GoFilterClockingType::Coming:
                        begin
                            GrATAppl.SetRange("Clocking Type", 1);
                        end;
                    GoFilterClockingType::Leaving:
                        begin
                            GrATAppl.SetRange("Clocking Type", 2);
                        end;
                    GoFilterClockingType::Errand:
                        begin
                            GrATAppl.SetRange("Clocking Type", 3);
                        end;
                    GoFilterClockingType::Department:
                        begin
                            GrATAppl.SetRange("Clocking Type", 4);
                        end;
                    GoFilterClockingType::"Break":
                        begin
                            GrATAppl.SetRange("Clocking Type", 5);
                        end;
                    GoFilterClockingType::Info:
                        begin
                            GrATAppl.SetRange("Clocking Type", 8);
                        end;
                    GoFilterClockingType::"Order Begin Serial":
                        begin
                            GrATAppl.SetRange("Clocking Type", 9);
                        end;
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
                    field(GoFilterStatus; GoFilterStatus)
                    {
                        ApplicationArea = All;
                        Caption = 'Filter Status';
                        OptionCaption = ' ,Open,Rejected,Approved,Cancelled';
                    }
                    field(GoFilterClockingType; GoFilterClockingType)
                    {
                        ApplicationArea = All;
                        Caption = 'Filter Clocking Type';
                        OptionCaption = ' ,Coming,Leaving,Errand,Department,Break,Access,Inquiry,Info,Order Begin Serial';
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

    var
        GrSetup: Record "TempVision Setup Vol.1/T";
        GrATAppl: Record "Absent Time Application/T";
        GrTimeAccountGroupLine: Record "Time Account Group Line/T";
        GuStdServices: Codeunit "StandardServices/T";
        GbInclAllModDea: Boolean;
        GbInclProcDea: Boolean;
        GbExclRepDea: Boolean;
        Nr_CaptionLbl: Label 'No.';
        NameCaptionLbl: Label 'Name';
        BuchungenLbl: Label 'Bookings';
        VorgesetzterCaptionLbl: Label 'Superior';
        DatumCaptionLbl: Label 'Date';
        GrundCaptionLbl: Label 'Reason';
        KommentarCaptionLbl: Label 'Comment';
        BemerkungCaptionLbl: Label 'Comment';
        StatusCaptionLbl: Label 'Status';
        CurrReport_PAGENOCaptionLbl: Label 'Page';
        TimeCorrectionRequestOverviewCaptionLbl: Label 'Time Correction Request Overview';
        Objekt_5056410CaptionLbl: Label 'Object 5056412';
        GenehmigtCaptionLbl: Label 'Approved';
        JaCaptionLbl: Label 'Yes';
        NeinCaptionLbl: Label 'No';
        GcFilterSuperior: Code[20];
        GdFrDate: Date;
        GdToDate: Date;
        GoFilterStatus: Option " ",Open,Rejected,Approved,Cancelled;
        ZeitkorrekturLbl: Label 'Time Correction';
        BuchungaltLbl: Label 'Clocking old';
        BuchungneuLbl: Label 'Clocking new';
        GoFilterClockingType: Option " ",Coming,Leaving,Errand,Department,"Break",Access,Inquiry,Info,"Order Begin Serial";
}

