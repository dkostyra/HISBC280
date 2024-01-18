report 5056415 "HISWord/TM"
{
    RDLCLayout = './src/layout/WordTM.rdlc';
    WordLayout = './WordTM.docx';
    Caption = 'Word-Report';
    DefaultLayout = Word;
    WordMergeDataItem = "Employee/T";

    dataset
    {
        dataitem("Company Information"; "Company Information")
        {
            column(Name; Name)
            {
            }
            column(Address; Address)
            {
            }
            column(City; City)
            {
            }
            column(Post_Code; "Post Code")
            {
            }
            column(Picture; Picture)
            {
            }
        }
        dataitem("Employee/T"; "Employee/T")
        {
            RequestFilterFields = "No.";
            column(TODAY; Format(Today))
            {
            }
            column(Employee_T_No; "No.")
            {
            }
            column(Employee_T_ID_No; "ID No.")
            {
            }
            column(Employee_T_Name; Name)
            {
            }
            column(Employee_T_First_Name; "Employee/T"."First Name")
            {
            }
            column(Employee_T_Last_Name; "Employee/T"."Last Name")
            {
            }
            column(Employee_T_Street; Street)
            {
            }
            column(Employee_T_Post_Code; "Post Code")
            {
            }
            column(Employee_T_City; City)
            {
            }
            column(Employee_T_Private_Phone_No; "Private Phone No.")
            {
            }
            column(Employee_T_Company_Phone_No; "Company Phone No.")
            {
            }
            column(Employee_T_E_Mail; "Employee/T"."E-Mail")
            {
            }
            column(Employee_T_Date_Of_Birth; Format("Employee/T"."Date of Birth"))
            {
            }
            column(Employee_T_Leaving_Date; Format("Employee/T"."Leaving Date"))
            {
            }
            column(Employee_T_HoursPerWeek; "Employee/T".HoursPerWeek)
            {
            }
            column(Employee_T_Vacation; "Employee/T"."Std. Vac. Entitlem. Days")
            {
            }
            column(Employee_T_Employment_Date; Format("Employee/T"."Employment Date"))
            {
            }
            column(Employee_T_Fixed_Term_Contract; Format("Employee/T"."Fixed-term Contract until"))
            {
            }
            column(Employee_T_Medical_Checkup; Format("Employee/T"."Medical Checkup"))
            {
            }
            column(Employee_T_Begin_Time_of_Probation; Format("Employee/T"."Begin Time of Probation"))
            {
            }
            column(Employee_T_Begin_Work_Permit; Format("Employee/T"."Begin Work Permit"))
            {
            }
            column(Employee_T_End_Work_Permit; Format("Employee/T"."End Work Permit"))
            {
            }
            column(Employee_T_Department; "Employee/T"."Department No.")
            {
            }
            column(Employee_T_Division; "Employee/T"."Division No.")
            {
            }
            column(Employee_T_Activity; "Employee/T"."Activity No.")
            {
            }
            column(Employee_T_Company; "Employee/T"."Company No.")
            {
            }
            column(Employee_T_Pay_Group; "Employee/T"."Pay Group No.")
            {
            }
            column(Employee_T_Group_No1; "Employee/T"."Group No. 1")
            {
            }
            column(Employee_T_Group_No2; "Employee/T"."Group No. 2")
            {
            }
            column(Employee_T_Group_No3; "Employee/T"."Group No. 3")
            {
            }
            column(Employee_T_Vacation_Fwd; "Employee/T"."Std.Vac.Days Car.Fwd.Prev.Y.")
            {
            }
            column(Employee_T_Vacation_Rem_Taken; "Employee/T"."Rem. Vac. Days taken")
            {
            }
            column(Employee_T_Vacation_Rem_Planned; "Employee/T"."Rem. Vac. Days planned")
            {
            }
            column(Employee_T_Private_Mobile_Phone_No; "Employee/T".PrivateMobilePhoneNo)
            {
            }
            column(Employee_T_Picture; "Employee/T".Picture)
            {
            }
            column(Employee_T_Nationality; "Employee/T".NationalityCode)
            {
            }
            column(Employee_T_Name_of_Birth; Format("Employee/T".NameOfBirth))
            {
            }
            column(Employee_T_Begin_Retirement; Format("Employee/T".BeginRetirementExpected))
            {
            }
            column(Employee_T_Begin_Residence_Permit; Format("Employee/T".BeginResidencePermit))
            {
            }
            column(Employee_T_End_Residence_Permit; Format("Employee/T".EndResidencePermit))
            {
            }
            column(Employee_T_Curr_Job; "Employee/T".CurrentJobDescr)
            {
            }
            column(Employee_T_Curr_Position; "Employee/T".CurrentPositionDescr)
            {
            }
            column(Employee_T_Curr_Function; "Employee/T".CurrentFunctionDescr)
            {
            }
            column(Employee_T_Curr_Title; "Employee/T".CurrentTitleDescr)
            {
            }
            column(Employee_T_Curr_Contract; "Employee/T".CurrentContractDescr)
            {
            }
            column(Employee_T_Curr_Activity; "Employee/T".CurrentActivityDescr)
            {
            }
            column(Employee_T_Curr_DimValue_Department; "Employee/T".CurrentDimValueDept)
            {
            }
            column(Employee_T_Curr_DimValue_Department_Descr; "Employee/T".CurrentDimValueDescrDept)
            {
            }
            column(Employee_T_Curr_DimValue_Company; "Employee/T".CurrentDimValueCompany)
            {
            }
            column(Employee_T_Curr_DimValue_Company_Descr; "Employee/T".CurrentDimValueDescrCompany)
            {
            }
            column(Employee_T_Employee_Status; "Employee/T".EmployeeStatus)
            {
            }
            dataitem("EmployeeApplication/TM"; "EmployeeApplication/TM")
            {
                DataItemLink = "Employee No." = FIELD("No.");
                column(EmplAppl_TM_Description; "EmployeeApplication/TM".ApplicationProcessDescription)
                {
                }
                column(EmplAppl_TM_EntryDate; Format("EmployeeApplication/TM".EntryDate))
                {
                }
                column(EmplAppl_SignLeft; "EmployeeApplication/TM".CorrespondSignLeftEmplName)
                {
                }
                column(EmplAppl_SignRight; "EmployeeApplication/TM".CorrespondSignRightEmplName)
                {
                }

                trigger OnAfterGetRecord()
                begin
                    "EmployeeApplication/TM".Reset;
                    "EmployeeApplication/TM".SetRange("EmployeeApplication/TM"."Employee No.", "Employee/T"."No.");
                    if "EmployeeApplication/TM".Find('-') then begin
                        "EmployeeApplication/TM".CalcFields(CorrespondSignLeftEmplName);
                        "EmployeeApplication/TM".CalcFields(CorrespondSignRightEmplName);
                    end;
                end;
            }
            dataitem("EmployeeControl/TM"; "EmployeeControl/TM")
            {
                column(EmployeeControl_TM_EmployeeNo; "EmployeeControl/TM"."Employee No.")
                {
                }
                column(GtSalutationHeader; GtSalutationHeader)
                {
                }
                column(GtSalutationLetter; GtSalutationLetter)
                {
                }
                column(GtAuthorityLeft; GtAuthorityLeft)
                {
                }
                column(GtAuthorityRight; GtAuthorityRight)
                {
                }
                column(GtPositionLeft; GtPositionLeft)
                {
                }
                column(GtPositionRight; GtPositionRight)
                {
                }
                column(GnCompensationHour; GnCompensationHour)
                {
                }
                column(GnCompensationMonth; GnCompensationMonth)
                {
                }

                trigger OnAfterGetRecord()
                var
                    LbFound: Boolean;
                begin

                    //Anrede
                    "EmployeeControl/TM".Reset;
                    "EmployeeControl/TM".SetRange("EmployeeControl/TM"."Employee No.", "Employee/T"."No.");
                    "EmployeeControl/TM".SetRange("EmployeeControl/TM".PropertyType, "EmployeeControl/TM".PropertyType::"General Info");
                    "EmployeeControl/TM".SetRange("EmployeeControl/TM".GeneralInfoDefault, "EmployeeControl/TM".GeneralInfoDefault::Salutation);
                    if "EmployeeControl/TM".Find('-') then begin
                        "EmployeeControl/TM".CalcFields("EmployeeControl/TM".PropertyDescription);
                        "EmployeeControl/TM".CalcFields("EmployeeControl/TM".PropertyDescription2);
                        GtSalutationHeader := "EmployeeControl/TM".PropertyDescription;
                        GtSalutationLetter := "EmployeeControl/TM".PropertyDescription2;
                    end;

                    //Unterzeichner links Handlungsvollmacht
                    "EmployeeControl/TM".Reset;
                    "EmployeeControl/TM".SetRange("EmployeeControl/TM"."Employee No.", "EmployeeApplication/TM".CorrespondSignLeftEmplNo);
                    "EmployeeControl/TM".SetRange("EmployeeControl/TM".PropertyType, "EmployeeControl/TM".PropertyType::"General Info");
                    "EmployeeControl/TM".SetRange("EmployeeControl/TM".GeneralInfoDefault, "EmployeeControl/TM".GeneralInfoDefault::Authority);
                    "EmployeeControl/TM".SetRange("EmployeeControl/TM".OutputOfficialDocuments, true);
                    if "EmployeeControl/TM".Find('-') then begin
                        repeat
                            if ("EmployeeControl/TM".DimensionFromDate <> 0D) and ("EmployeeControl/TM".DimensionToDate = 0D) then begin
                                if "EmployeeControl/TM".DimensionFromDate <= Today then begin
                                    "EmployeeControl/TM".CalcFields("EmployeeControl/TM".PropertyDescription);
                                    GtAuthorityLeft := "EmployeeControl/TM".PropertyDescription;
                                end;
                            end;
                            if ("EmployeeControl/TM".DimensionFromDate <> 0D) and ("EmployeeControl/TM".DimensionToDate <> 0D) then begin
                                if ("EmployeeControl/TM".DimensionFromDate <= Today) and ("EmployeeControl/TM".DimensionToDate >= Today) then begin
                                    "EmployeeControl/TM".CalcFields("EmployeeControl/TM".PropertyDescription);
                                    GtAuthorityLeft := "EmployeeControl/TM".PropertyDescription;
                                end;
                            end;
                        until "EmployeeControl/TM".Next = 0;
                    end;

                    //Unterzeichner links Position
                    "EmployeeControl/TM".Reset;
                    "EmployeeControl/TM".SetRange("EmployeeControl/TM"."Employee No.", "EmployeeApplication/TM".CorrespondSignLeftEmplNo);
                    "EmployeeControl/TM".SetRange("EmployeeControl/TM".PropertyType, "EmployeeControl/TM".PropertyType::Position);
                    "EmployeeControl/TM".SetRange("EmployeeControl/TM".OutputOfficialDocuments, true);
                    if "EmployeeControl/TM".Find('-') then begin
                        repeat
                            if ("EmployeeControl/TM".DimensionFromDate <> 0D) and ("EmployeeControl/TM".DimensionToDate = 0D) then begin
                                if "EmployeeControl/TM".DimensionFromDate <= Today then begin
                                    "EmployeeControl/TM".CalcFields("EmployeeControl/TM".PropertyDescription);
                                    GtPositionLeft := "EmployeeControl/TM".PropertyDescription;
                                end;
                            end;
                            if ("EmployeeControl/TM".DimensionFromDate <> 0D) and ("EmployeeControl/TM".DimensionToDate <> 0D) then begin
                                if ("EmployeeControl/TM".DimensionFromDate <= Today) and ("EmployeeControl/TM".DimensionToDate >= Today) then begin
                                    "EmployeeControl/TM".CalcFields("EmployeeControl/TM".PropertyDescription);
                                    GtPositionLeft := "EmployeeControl/TM".PropertyDescription;
                                end;
                            end;
                        until "EmployeeControl/TM".Next = 0;
                    end;

                    //Unterzeichner rechts Handlungsvollmacht
                    "EmployeeControl/TM".Reset;
                    "EmployeeControl/TM".SetRange("EmployeeControl/TM"."Employee No.", "EmployeeApplication/TM".CorrespondSignRightEmplNo);
                    "EmployeeControl/TM".SetRange("EmployeeControl/TM".PropertyType, "EmployeeControl/TM".PropertyType::"General Info");
                    "EmployeeControl/TM".SetRange("EmployeeControl/TM".GeneralInfoDefault, "EmployeeControl/TM".GeneralInfoDefault::Authority);
                    "EmployeeControl/TM".SetRange("EmployeeControl/TM".OutputOfficialDocuments, true);
                    if "EmployeeControl/TM".Find('-') then begin
                        repeat
                            if ("EmployeeControl/TM".DimensionFromDate <> 0D) and ("EmployeeControl/TM".DimensionToDate = 0D) then begin
                                if "EmployeeControl/TM".DimensionFromDate <= Today then begin
                                    "EmployeeControl/TM".CalcFields("EmployeeControl/TM".PropertyDescription);
                                    GtAuthorityRight := "EmployeeControl/TM".PropertyDescription;
                                end;
                            end;
                            if ("EmployeeControl/TM".DimensionFromDate <> 0D) and ("EmployeeControl/TM".DimensionToDate <> 0D) then begin
                                if ("EmployeeControl/TM".DimensionFromDate <= Today) and ("EmployeeControl/TM".DimensionToDate >= Today) then begin
                                    "EmployeeControl/TM".CalcFields("EmployeeControl/TM".PropertyDescription);
                                    GtAuthorityRight := "EmployeeControl/TM".PropertyDescription;
                                end;
                            end;
                        until "EmployeeControl/TM".Next = 0;
                    end;

                    //Unterzeichner rechts Position
                    "EmployeeControl/TM".Reset;
                    "EmployeeControl/TM".SetRange("EmployeeControl/TM"."Employee No.", "EmployeeApplication/TM".CorrespondSignRightEmplNo);
                    "EmployeeControl/TM".SetRange("EmployeeControl/TM".PropertyType, "EmployeeControl/TM".PropertyType::Position);
                    "EmployeeControl/TM".SetRange("EmployeeControl/TM".OutputOfficialDocuments, true);
                    if "EmployeeControl/TM".Find('-') then begin
                        repeat
                            if ("EmployeeControl/TM".DimensionFromDate <> 0D) and ("EmployeeControl/TM".DimensionToDate = 0D) then begin
                                if "EmployeeControl/TM".DimensionFromDate <= Today then begin
                                    "EmployeeControl/TM".CalcFields("EmployeeControl/TM".PropertyDescription);
                                    GtPositionRight := "EmployeeControl/TM".PropertyDescription;
                                end;
                            end;
                            if ("EmployeeControl/TM".DimensionFromDate <> 0D) and ("EmployeeControl/TM".DimensionToDate <> 0D) then begin
                                if ("EmployeeControl/TM".DimensionFromDate <= Today) and ("EmployeeControl/TM".DimensionToDate >= Today) then begin
                                    "EmployeeControl/TM".CalcFields("EmployeeControl/TM".PropertyDescription);
                                    GtPositionRight := "EmployeeControl/TM".PropertyDescription;
                                end;
                            end;
                        until "EmployeeControl/TM".Next = 0;
                    end;

                    //Budget/Vergütung
                    "EmployeeControl/TM".Reset;
                    "EmployeeControl/TM".SetRange("EmployeeControl/TM"."Employee No.", "Employee/T"."No.");
                    "EmployeeControl/TM".SetRange("EmployeeControl/TM".PropertyType, "EmployeeControl/TM".PropertyType::"Budget/Compensation");
                    if "EmployeeControl/TM".Find('-') then begin
                        repeat
                            if ("EmployeeControl/TM".DimensionFromDate <> 0D) and ("EmployeeControl/TM".DimensionToDate = 0D) then begin
                                if "EmployeeControl/TM".DimensionFromDate <= Today then begin
                                    GnCompensationHour := "EmployeeControl/TM".CompensationHourlyWage;
                                    GnCompensationMonth := "EmployeeControl/TM".CompensationTotalSalaryMonthly;
                                end;
                            end;
                            if ("EmployeeControl/TM".DimensionFromDate <> 0D) and ("EmployeeControl/TM".DimensionToDate <> 0D) then begin
                                if ("EmployeeControl/TM".DimensionFromDate <= Today) and ("EmployeeControl/TM".DimensionToDate >= Today) then begin
                                    GnCompensationHour := "EmployeeControl/TM".CompensationHourlyWage;
                                    GnCompensationMonth := "EmployeeControl/TM".CompensationTotalSalaryMonthly;
                                end;
                            end;
                        until "EmployeeControl/TM".Next = 0;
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
    }

    labels
    {
    }

    var
        GuStdServices: Codeunit "StandardServices/T";
        GbInclAllModDea: Boolean;
        GbInclProcDea: Boolean;
        GbExclRepDea: Boolean;
        GtSalutationHeader: Text[80];
        GtSalutationLetter: Text[80];
        GtAuthorityLeft: Text[80];
        GtAuthorityRight: Text[80];
        GtPositionLeft: Text[80];
        GtPositionRight: Text[80];
        GnCompensationHour: Decimal;
        GnCompensationMonth: Decimal;
}

