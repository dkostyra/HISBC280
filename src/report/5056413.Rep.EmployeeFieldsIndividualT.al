report 5056413 "Employee Fields Individual/T"
{
    DefaultLayout = RDLC;
    RDLCLayout = './src/layout/EmployeeFieldsIndividualT.rdlc';
    ApplicationArea = All;
    Caption = 'Employee Fields Individual';
    UsageCategory = ReportsAndAnalysis;

    dataset
    {
        dataitem("Employee/T"; "Employee/T")
        {
            PrintOnlyIfDetail = true;
            RequestFilterFields = "No.", Name, "Department No.", "Division No.", "Activity No.", "Company No.", "Pay Group No.", "Group No. 1", "Group No. 2", "Group No. 3", "All Modules Inactive", "Time Processing Inactive", "Access Data Active";
            column(FORMAT_TODAY_0_4_; Format(Today, 0, 4))
            {
            }
            column(CurrReport_PAGENO; CurrReport.PageNo)
            {
            }
            column(UPPERCASE_USERID_; UpperCase(UserId))
            {
            }
            column(Employee_T__GETFILTERS; "Employee/T".GetFilters)
            {
            }
            column(EmployeeT_No; "Employee/T"."No.")
            {
            }
            column(EmployeeT_IdNo; "Employee/T"."ID No.")
            {
            }
            column(EmployeeT_Name; "Employee/T".Name)
            {
            }
            column(TgLblReportTitle; TgLblReportTitle)
            {
            }
            column(TgLblObjectNo; TgLblObjectNo)
            {
            }
            column(TgLblPage; TgLblPage)
            {
            }
            column(TgLblEmplNo; TgLblEmplNo)
            {
            }
            column(TgLblEmplIdNo; TgLblEmplIdNo)
            {
            }
            column(TgLblEmplName; TgLblEmplName)
            {
            }
            column(TgLblEmplFieldLineEmplNo; TgLblEmplFieldLineEmplNo)
            {
            }
            column(TgLblEmplFieldLineEmplFieldNo; TgLblEmplFieldLineEmplFieldNo)
            {
            }
            column(TgLblEmplFieldLineLineNo; TgLblEmplFieldLineLineNo)
            {
            }
            column(TgLblEmplFieldLineDecimalValue; TgLblEmplFieldLineDecimalValue)
            {
            }
            column(TgLblEmplFieldLinePeriodBegin; TgLblEmplFieldLinePeriodBegin)
            {
            }
            column(TgLblEmplFieldLinePeriodEnd; TgLblEmplFieldLinePeriodEnd)
            {
            }
            column(TgLblEmplFieldLineSoftTerminalMessage; TgLblEmplFieldLineSoftTerminalMessage)
            {
            }
            column(GtRowColorEmployee; GtRowColorEmployee)
            {
            }
            column(GtRowColorEmplFieldLine; GtRowColorEmplFieldLine)
            {
            }
            dataitem("Employee Field Line/T"; "Employee Field Line/T")
            {
                DataItemLink = "Employee No." = FIELD("No.");
                RequestFilterFields = "Empl. Field No.", "Decimal Value (Hrs/Day/Curr)", "Period Begin", "Period End", "Soft-Terminal Message";
                column(EmplFieldLineT_EmplNo; "Employee Field Line/T"."Employee No.")
                {
                }
                column(EmplFieldLineT_EmplFieldNo; "Employee Field Line/T"."Empl. Field No.")
                {
                }
                column(EmplFieldLineT_LineNo; "Employee Field Line/T"."Line No.")
                {
                }
                column(EmplFieldLineT_DecimalValue; "Employee Field Line/T"."Decimal Value (Hrs/Day/Curr)")
                {
                }
                column(EmplFieldLineT_PeriodBegin; "Employee Field Line/T"."Period Begin")
                {
                }
                column(EmplFieldLineT_PeriodEnd; "Employee Field Line/T"."Period End")
                {
                }
                column(EmplFieldLineT_SoftTerminalMessage; "Employee Field Line/T"."Soft-Terminal Message")
                {
                }

                trigger OnAfterGetRecord()
                begin
                    GiRowCounterEmplFieldLine := GiRowCounterEmplFieldLine + 1;
                    if (GiRowCounterEmplFieldLine mod 2 = 1) then begin
                        GtRowColorEmplFieldLine := '#FFFFFF';
                    end else begin
                        GtRowColorEmplFieldLine := '#f2f2f2';
                    end;
                end;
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
                    if ("Employee/T"."Employment Date" <> 0D) and ("Employee/T"."Employment Date" > Today) then
                        CurrReport.Skip;
                    if ("Employee/T"."Leaving Date" <> 0D) and ("Employee/T"."Leaving Date" < Today) then
                        CurrReport.Skip;
                end;

                GiRowCounterEmplFieldLine := 0;
                GtRowColorEmployee := '#d9d9d9';
                GtRowColorEmplFieldLine := '#FFFFFF';
            end;
        }
    }

    requestpage
    {
        Caption = 'Employee Fields Individual';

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
            "Employee Field Line/T".SetFilter("Employee Field Line/T"."Empl. Field No.", '<>COMPANY' +
                                                                                        '&<>HISTORY' +
                                                                                        '&<>PLAN' +
                                                                                        '&<>QUALIFY' +
                                                                                        '&<>TERMINALS' +
                                                                                        '&<>WORKFLOW' +
                                                                                        '&<>WORKFLOWLINE' +
                                                                                        '&<>TIMECORRECTIONLINE' +
                                                                                        '&<>DEPARTMENT');
        end;
    }

    labels
    {
    }

    var
        GuStdServices: Codeunit "StandardServices/T";
        GrEmplFieldLines: Record "Employee Field Line/T";
        GbInclAllModDea: Boolean;
        GbInclProcDea: Boolean;
        GbExclRepDea: Boolean;
        GbInclInOut: Boolean;
        TgJa: Label 'Yes';
        TgNein: Label 'No';
        TgLblReportTitle: Label 'Employee Fields Individual';
        TgLblObjectNo: Label 'Object 5056413';
        TgLblPage: Label 'Page';
        TgLblEmplNo: Label 'No.';
        TgLblEmplIdNo: Label 'ID No.';
        TgLblEmplName: Label 'Name';
        TgLblEmplFieldLineEmplNo: Label 'Empl. No.';
        TgLblEmplFieldLineEmplFieldNo: Label 'Empl.Field No.';
        TgLblEmplFieldLineLineNo: Label 'Line No.';
        TgLblEmplFieldLineDecimalValue: Label 'Decimal Value (Hrs./Day/Currency)';
        TgLblEmplFieldLinePeriodBegin: Label 'Period Begin';
        TgLblEmplFieldLinePeriodEnd: Label 'Period End';
        TgLblEmplFieldLineSoftTerminalMessage: Label 'Soft-Terminal Message';
        "***Row Color Management BEGIN***": Boolean;
        GtRowColorEmployee: Text[7];
        GiRowCounterEmplFieldLine: Integer;
        GtRowColorEmplFieldLine: Text[7];
        "***Row Color Management END***": Integer;
}

