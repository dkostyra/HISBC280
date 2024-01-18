report 5056414 "HISJubilee List/T"
{
    DefaultLayout = RDLC;
    RDLCLayout = './src/layout/JubileeListT.rdlc';
    ApplicationArea = All;
    Caption = 'Jubilee List';
    UsageCategory = ReportsAndAnalysis;

    dataset
    {
        dataitem("Employee/T"; "Employee/T")
        {
            RequestFilterFields = "No.", "ID No.", Name, "Employment Date";
            column(FORMAT_TODAY_0_4_; Format(Today, 0, 4))
            {
            }
            column(CurrReport_PAGENO; CurrReport.PageNo)
            {
            }
            column(UppercaseUserId; UpperCase(UserId))
            {
            }
            column(EmployeeT_Getfilters; "Employee/T".GetFilters)
            {
            }
            column(GiParameter; GiParameter)
            {
            }
            column(EmployeeT_No; "No.")
            {
            }
            column(EmployeeT_IDNo; "ID No.")
            {
            }
            column(EmployeeT_Name; Name)
            {
            }
            column(EmployeeT_EmploymentDate; "Employment Date")
            {
            }
            column(GiJubilee; GiJubilee)
            {
            }
            column(TgJubileeList; TgJubileeList)
            {
            }
            column(TgPage; TgPage)
            {
            }
            column(EmployeeT_No_Caption; FieldCaption("No."))
            {
            }
            column(EmployeeT_IDNo_Caption; FieldCaption("ID No."))
            {
            }
            column(EmployeeT_Name_Caption; FieldCaption(Name))
            {
            }
            column(EmployeeT_EmploymentDAte_Caption; FieldCaption("Date of Birth"))
            {
            }
            column(TgJubilee; TgJubilee)
            {
            }
            column(TgIdNo; TgIdNo)
            {
            }
            column(TgName; TgName)
            {
            }
            column(TgEmploymentDate; TgEmploymentDate)
            {
            }
            column(TgNo; TgNo)
            {
            }
            column(GtRowColor; GtRowColor)
            {
            }
            column(GbOutputInColors; GbOutputInColors)
            {
            }

            trigger OnAfterGetRecord()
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
                    if "Employee/T"."Employment Date" <> 0D then begin
                        GdEmployementDateCurrentYear := DMY2Date(Date2DMY("Employee/T"."Employment Date", 1), Date2DMY("Employee/T"."Employment Date", 2), Date2DMY(Today, 3));
                        if GdEmployementDateCurrentYear < "Employee/T"."Employment Date" then begin
                            CurrReport.Skip;
                        end;
                    end;
                    if ("Employee/T"."Leaving Date" <> 0D) and ("Employee/T"."Employment Date" <> 0D) then begin
                        GdLeavingDateCurrentYear := DMY2Date(Date2DMY("Employee/T"."Leaving Date", 1), Date2DMY("Employee/T"."Leaving Date", 2), Date2DMY(Today, 3));
                        if GdEmployementDateCurrentYear > "Employee/T"."Leaving Date" then begin
                            CurrReport.Skip;
                        end;
                    end;
                end;
                if "Employee/T"."Employment Date" = 0D then
                    CurrReport.Skip;

                GiJubilee := 0;

                if "Employee/T"."Employment Date" <> 0D then begin
                    ;
                    GiJubilee := Date2DMY(Today, 3) - Date2DMY("Employee/T"."Employment Date", 3);

                    GiMonth := Date2DMY("Employee/T"."Employment Date", 2);

                    if (GiMonth < GoFrMonth) or (GiMonth > GoToMonth) then begin
                        CurrReport.Skip;
                    end;
                end;

                GiRowCounter := GiRowCounter + 1;
                if (GiRowCounter mod 2 = 1) then begin
                    GtRowColor := '#FFFFFF';
                end else begin
                    GtRowColor := '#f2f2f2';
                end;
            end;

            trigger OnPreDataItem()
            begin
                GiParameter := GoParameter;
                GiRowCounter := 0;
                GtRowColor := '#FFFFFF';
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
                    }
                    field(GbExclRepDea; GbExclRepDea)
                    {
                        ApplicationArea = All;
                        Caption = 'Excl. Inactive Reports';
                    }
                    field(GbInclInOut; GbInclInOut)
                    {
                        ApplicationArea = All;
                        Caption = 'Incl. Emplm./Leaving Violation';
                    }
                    field(GoParameter; GoParameter)
                    {
                        ApplicationArea = All;
                        Caption = 'Parameter';
                        OptionCaption = 'With Employee No.,Wthout Employee No.';
                    }
                    field(GoFrMonth; GoFrMonth)
                    {
                        ApplicationArea = All;
                        Caption = 'From Month';
                        OptionCaption = ' ,January,February,March,April,May,June,July,August,September,October,November,December';
                    }
                    field(GoToMonth; GoToMonth)
                    {
                        ApplicationArea = All;
                        Caption = 'To Month';
                        OptionCaption = ' ,January,February,March,April,May,June,July,August,September,October,November,December';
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
            GoFrMonth := 1;
            GoToMonth := 12;

            GbOutputInColors := true;
        end;
    }

    labels
    {
    }

    var
        GuStdServices: Codeunit "StandardServices/T";
        GoParameter: Option "Mit Personal-Nr.","ohne Personal-Nr.";
        GoFrMonth: Option " ",Januar,Februar,"März",April,Mai,Juni,Juli,August,September,Oktober,November,Dezember;
        GoToMonth: Option " ",Januar,Februar,"März",April,Mai,Juni,Juli,August,September,Oktober,November,Dezember;
        GiJubilee: Integer;
        GiEmploymentDate: Integer;
        GdDate: Date;
        GiMonth: Integer;
        GbInclAllModDea: Boolean;
        GbInclProcDea: Boolean;
        GbExclRepDea: Boolean;
        GbInclInOut: Boolean;
        GdEmploymentDateActYear: Date;
        GiParameter: Integer;
        GdEmployementDateCurrentYear: Date;
        GdLeavingDateCurrentYear: Date;
        TgJubileeList: Label 'Jubilee List';
        TgPage: Label 'Page';
        TgJubilee: Label 'Jubilee';
        TgIdNo: Label 'ID No.';
        TgName: Label 'Name';
        TgEmploymentDate: Label 'Employment Date';
        TgNo: Label 'No.';
        "***Row Color Management BEGIN***": Boolean;
        GbOutputInColors: Boolean;
        GiRowCounter: Integer;
        GtRowColor: Text[7];
        "***Row Color Management END***": Integer;
}

