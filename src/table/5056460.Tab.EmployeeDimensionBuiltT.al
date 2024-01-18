table 5056460 "HISEmployee Dimension Built/T"
{
    Caption = 'Employee Dimension Built';
    Description = 'GrEmplDimBuilt';

    fields
    {
        field(1; "No."; Code[20])
        {
            Caption = 'No.';
            NotBlank = true;
        }
        field(2; "ID No."; Code[20])
        {
            Caption = 'ID No.';
        }
        field(3; "Search Item"; Code[30])
        {
            Caption = 'Search Item';
        }
        field(4; Name; Text[50])
        {
            Caption = 'Name';
        }
        field(5; "Last Name"; Text[30])
        {
            Caption = 'Last Name';
        }
        field(6; "First Name"; Text[30])
        {
            Caption = 'First Name';
        }
        field(7; Street; Text[50])
        {
            Caption = 'Street';
        }
        field(8; "Post Code"; Code[20])
        {
            Caption = 'Post Code';
            TableRelation = IF (CountryRegionCode = FILTER (<> '')) "Post Code".Code WHERE ("Country/Region Code" = FIELD (CountryRegionCode))
            ELSE
            IF (CountryRegionCode = FILTER (= '')) "Post Code".Code;
            ValidateTableRelation = false;
        }
        field(9; City; Text[30])
        {
            Caption = 'City';
        }
        field(10; "Company Phone No."; Text[30])
        {
            Caption = 'Company Phone No.';
        }
        field(11; "Private Phone No."; Text[30])
        {
            Caption = 'Private Phone No.';
        }
        field(12; Fax; Text[30])
        {
            Caption = 'Fax';
        }
        field(13; "E-Mail"; Text[80])
        {
            Caption = 'E-Mail';
        }
        field(14; Homepage; Text[80])
        {
            Caption = 'Homepage';
        }
        field(15; Sex; Option)
        {
            Caption = 'Sex';
            OptionCaption = ' ,female,male,diverse';
            OptionMembers = " ",female,male,diverse;
        }
        field(16; "No. Series"; Code[10])
        {
            Caption = 'No. Series';
            Editable = false;
            TableRelation = "No. Series";
        }
        field(30; "Date of Birth"; Date)
        {
            Caption = 'Date of Birth';
        }
        field(31; "Employment Date"; Date)
        {
            Caption = 'Employment Date';
        }
        field(32; "Leaving Date"; Date)
        {
            Caption = 'Leaving Date';
        }
        field(33; "Begin of Plan Continuation"; Date)
        {
            Caption = 'Begin of Plan Continuation';
        }
        field(34; "Begin Special Day Continuation"; Date)
        {
            Caption = 'Begin Special Day Continuation';
        }
        field(35; "Fixed-term Contract until"; Date)
        {
            Caption = 'Fixed-term Contract until';
        }
        field(36; "Medical Checkup"; Date)
        {
            Caption = 'Medical Checkup';
        }
        field(37; "Begin Time of Probation"; Date)
        {
            Caption = 'Begin Time of Probation';
        }
        field(38; "End Time of Probation"; Date)
        {
            Caption = 'End Time of Probation';
        }
        field(39; "Begin Work Permit"; Date)
        {
            Caption = 'Begin Work Permit';
        }
        field(40; "End Work Permit"; Date)
        {
            Caption = 'End Work Permit';
        }
        field(41; "Begin Integration"; Date)
        {
            Caption = 'Begin Integration';
        }
        field(42; "End Integration"; Date)
        {
            Caption = 'End Integration';
        }
        field(43; "Begin altern. Vac. Year"; Date)
        {
            Caption = 'Begin altern. Vac. Year';
        }
        field(44; "End altern. Vac. Year"; Date)
        {
            Caption = 'End altern. Vac. Year';
        }
        field(67; "Time Object No."; Code[10])
        {
            Caption = 'Time Object No.';
            TableRelation = "Time Object/T"."No.";
        }
        field(68; "Time Object Description"; Text[10])
        {
            CalcFormula = Lookup ("Time Object/T"."Description 2" WHERE ("No." = FIELD ("Time Object No.")));
            Caption = 'Time Object Description';
            Editable = false;
            FieldClass = FlowField;
        }
        field(80; "Std. Vac. Entitlem. Days"; Decimal)
        {
            Caption = 'Std. Vac. Entitlem. Days';
        }
        field(81; "Handic. Vac. Entitlem. Days"; Decimal)
        {
            Caption = 'Handic. Vac. Entitlem. Days';
        }
        field(82; "Vacation Payed Days"; Decimal)
        {
            Caption = 'Vacation Payed Days';
        }
        field(83; "Spec. Vac.3 Entitlem. Days"; Decimal)
        {
            Caption = 'Spec. Vac.3 Entitlem. Days';
        }
        field(84; "Std.Vac.Days Car.Fwd.Prev.Y."; Decimal)
        {
            Caption = 'Std.Vac.Days Car.Fwd.Prev.Y.';
        }
        field(85; "Handic. Vac.1 Days Car. Fwd."; Decimal)
        {
            Caption = 'Handic. Vac.1 Days Car. Fwd.';
        }
        field(86; "Vacation Expired Days"; Decimal)
        {
            Caption = 'Vacation Expired Days';
        }
        field(87; "Vacation Add. Limited Days"; Decimal)
        {
            Caption = 'Vacation Add. Limited Days';
        }
        field(88; "Standard Vac. Days taken"; Decimal)
        {
            CalcFormula = Sum ("Time Entry/T"."Time Account Value" WHERE ("Employee No." = FIELD ("No."),
                                                                         "TA Class (Vacation Reduction)" = CONST ("Reduction Agreed Vacation"),
                                                                         "Current Date" = FIELD ("Vacation Taken - Filter")));
            Caption = 'Standard Vac. Days taken';
            Editable = false;
            FieldClass = FlowField;
        }
        field(89; "Handic. Vac. 1 Days taken"; Decimal)
        {
            CalcFormula = Sum ("Time Entry/T"."Time Account Value" WHERE ("Employee No." = FIELD ("No."),
                                                                         "TA Class (Vacation Reduction)" = CONST ("Reduction Special Vacation 1"),
                                                                         "Current Date" = FIELD ("Vacation Taken - Filter")));
            Caption = 'Handic. Vac. 1 Days taken';
            Editable = false;
            FieldClass = FlowField;
        }
        field(90; "Special Vac. 2 Days taken"; Decimal)
        {
            CalcFormula = Sum ("Time Entry/T"."Time Account Value" WHERE ("Employee No." = FIELD ("No."),
                                                                         "TA Class (Vacation Reduction)" = CONST ("Reduction Special Vacation 2"),
                                                                         "Current Date" = FIELD ("Vacation Taken - Filter")));
            Caption = 'Special Vac. 2 Days taken';
            Editable = false;
            FieldClass = FlowField;
        }
        field(91; "Special Vac. 3 Days taken"; Decimal)
        {
            CalcFormula = Sum ("Time Entry/T"."Time Account Value" WHERE ("Employee No." = FIELD ("No."),
                                                                         "TA Class (Vacation Reduction)" = CONST ("Reduction Special Vacation 3"),
                                                                         "Current Date" = FIELD ("Vacation Taken - Filter")));
            Caption = 'Special Vac. 3 Days taken';
            Editable = false;
            FieldClass = FlowField;
        }
        field(92; "Rem. Vac. Days taken"; Decimal)
        {
            Caption = 'Rem. Vac. Days taken';
        }
        field(93; "Standard Vac. Days planned"; Decimal)
        {
            CalcFormula = Sum ("Time Entry/T"."Time Account Value" WHERE ("Employee No." = FIELD ("No."),
                                                                         "TA Class (Vacation Reduction)" = CONST ("Reduction Agreed Vacation"),
                                                                         "Current Date" = FIELD ("Vacation Planned - Filter")));
            Caption = 'Standard Vac. Days planned';
            Editable = false;
            FieldClass = FlowField;
        }
        field(94; "Handic. Vac. 1 Days planned"; Decimal)
        {
            CalcFormula = Sum ("Time Entry/T"."Time Account Value" WHERE ("Employee No." = FIELD ("No."),
                                                                         "TA Class (Vacation Reduction)" = CONST ("Reduction Special Vacation 1"),
                                                                         "Current Date" = FIELD ("Vacation Planned - Filter")));
            Caption = 'Handic. Vac. 1 Days planned';
            Editable = false;
            FieldClass = FlowField;
        }
        field(95; "Special Vac. 2 Days planned"; Decimal)
        {
            CalcFormula = Sum ("Time Entry/T"."Time Account Value" WHERE ("Employee No." = FIELD ("No."),
                                                                         "TA Class (Vacation Reduction)" = CONST ("Reduction Special Vacation 2"),
                                                                         "Current Date" = FIELD ("Vacation Planned - Filter")));
            Caption = 'Special Vac. 2 Days planned';
            Editable = false;
            FieldClass = FlowField;
        }
        field(96; "Special Vac. 3 Days planned"; Decimal)
        {
            CalcFormula = Sum ("Time Entry/T"."Time Account Value" WHERE ("Employee No." = FIELD ("No."),
                                                                         "TA Class (Vacation Reduction)" = CONST ("Reduction Special Vacation 3"),
                                                                         "Current Date" = FIELD ("Vacation Planned - Filter")));
            Caption = 'Special Vac. 3 Days planned';
            Editable = false;
            FieldClass = FlowField;
        }
        field(97; "Rem. Vac. Days planned"; Decimal)
        {
            Caption = 'Rem. Vac. Days planned';
        }
        field(98; "Standard Vac. Entitlement Hrs."; Decimal)
        {
            Caption = 'Standard Vac. Entitlement Hrs.';
        }
        field(99; "Handic. Vac.1 Entitlement Hrs."; Decimal)
        {
            Caption = 'Handic. Vac.1 Entitlement Hrs.';
        }
        field(100; "Special Vac.2 Entitlement (H)"; Decimal)
        {
            Caption = 'Special Vac.2 Entitlement (H)';
        }
        field(101; "Std. Vac.Car.Fwd.Prev.Y.(H)"; Decimal)
        {
            Caption = 'Std. Vac.Car.Fwd.Prev.Y.(H)';
        }
        field(102; "Handic. Vac.1 Hours Car. Fwd."; Decimal)
        {
            Caption = 'Handic. Vac.1 Hours Car. Fwd.';
        }
        field(103; "Spec. Vac.2 Hours Car. Fwd."; Decimal)
        {
            Caption = 'Spec. Vac.2 Hours Car. Fwd.';
        }
        field(104; "Standard Vac. Hours taken"; Decimal)
        {
            CalcFormula = Sum ("Time Entry/T"."Time Account Value" WHERE ("Employee No." = FIELD ("No."),
                                                                         "TA Class (Vacation Reduction)" = CONST ("Reduction Vacation in Hours"),
                                                                         "Current Date" = FIELD ("Vacation Taken - Filter")));
            Caption = 'Standard Vac. Hours taken';
            Editable = false;
            FieldClass = FlowField;
        }
        field(105; "Rem. Vac. Hours taken"; Decimal)
        {
            Caption = 'Rem. Vac. Hours taken';
        }
        field(106; "Standard Vac. Hours plan."; Decimal)
        {
            CalcFormula = Sum ("Time Entry/T"."Time Account Value" WHERE ("Employee No." = FIELD ("No."),
                                                                         "TA Class (Vacation Reduction)" = CONST ("Reduction Vacation in Hours"),
                                                                         "Current Date" = FIELD ("Vacation Planned - Filter")));
            Caption = 'Standard Vac. Hours plan.';
            Editable = false;
            FieldClass = FlowField;
        }
        field(107; "Rem. Vac. Hrs. Planned"; Decimal)
        {
            Caption = 'Rem. Vac. Hrs. Planned';
        }
        field(108; "Adaptation Vacation Hours"; Decimal)
        {
            CalcFormula = Sum ("Time Entry/T"."Time Account Value" WHERE ("Employee No." = FIELD ("No."),
                                                                         "TA Class (Vacation Reduction)" = CONST ("Adaptation Vacation in Hours"),
                                                                         "Current Date" = FIELD ("Vacation Planned - Filter")));
            Caption = 'Adaptation Vacation Hours';
            Editable = false;
            FieldClass = FlowField;
        }
        field(109; "Plan Cont. manual Active"; Boolean)
        {
            Caption = 'Plan Cont. manual Active';
        }
        field(110; "Rem. Handic. Vac. Days taken"; Decimal)
        {
            Caption = 'Rem. Handic. Vac. Days taken';
        }
        field(111; "Rem. Handic. Vac. Days planned"; Decimal)
        {
            Caption = 'Rem. Handic. Vac. Days planned';
        }
        field(123; "Date of Last Change"; Date)
        {
            Caption = 'Date of Last Change';
            Editable = false;
        }
        field(124; "Time of Last Change"; Time)
        {
            Caption = 'Time of Last Change';
            Editable = false;
        }
        field(125; "User No. of Last Change"; Code[50])
        {
            Caption = 'User No. of Last Change';
            Editable = false;
            TableRelation = "User Line Vol.1/T"."User No.";
        }
        field(126; "Date of Last Processing"; Date)
        {
            Caption = 'Date of Last Processing';
        }
        field(130; "All Modules Inactive"; Boolean)
        {
            Caption = 'All Modules Inactive';
        }
        field(131; "Employee Planning Inactive"; Boolean)
        {
            Caption = 'Employee Planning Inactive';
        }
        field(133; "Time Processing Inactive"; Boolean)
        {
            Caption = 'Time Processing Inactive';
        }
        field(134; "Values Car. Fwd. Inactive"; Boolean)
        {
            Caption = 'Values Car. Fwd. Inactive';
        }
        field(135; "Payroll/Absent Int. Inactive"; Boolean)
        {
            Caption = 'Payroll/Absent Int. Inactive';
        }
        field(136; "Reports Inactive"; Boolean)
        {
            Caption = 'Reports Inactive';
        }
        field(140; "Soft Terminal Password"; Text[20])
        {
            Caption = 'Soft Terminal Password';
        }
        field(157; "Month of Birth"; Integer)
        {
            Caption = 'Month of Birth';
        }
        field(158; "Day of Birth"; Integer)
        {
            Caption = 'Day of Birth';
        }
        field(159; "Process Filter"; Integer)
        {
            Caption = 'Process Filter';
            FieldClass = FlowFilter;
            TableRelation = "TempVision Remark Line/T"."No." WHERE ("Table Name" = CONST ("Log/T"));
        }
        field(165; "Vacation Taken - Filter"; Date)
        {
            Caption = 'Vacation Taken - Filter';
            FieldClass = FlowFilter;
        }
        field(166; "Vacation Planned - Filter"; Date)
        {
            Caption = 'Vacation Planned - Filter';
            FieldClass = FlowFilter;
        }
        field(212; PrivateMobilePhoneNo; Text[30])
        {
            Caption = 'PrivateMobilePhoneNo';
        }
        field(213; "c/o"; Text[50])
        {
            Caption = 'c/o';
        }
        field(214; Profession; Text[30])
        {
            Caption = 'Profession';
        }
        field(293; "Unique-ID Badge"; Code[20])
        {
            Caption = 'Unique-ID Badge';
        }
        field(295; "Contract Percent"; Text[10])
        {
            Caption = 'Contract Percent';
        }
        field(301; "Alternative ID No."; Code[20])
        {
            Caption = 'Alternative ID No.';
        }
        field(304; "Licence-Check"; Boolean)
        {
            Caption = 'Licence-Check';
        }
        field(321; "Access Group No."; Code[10])
        {
            Caption = 'Access Group No.';
            TableRelation = "Org-Form/T"."Org-Form Code" WHERE ("Org-Form Type" = CONST ("Access Group"));
        }
        field(322; "Access Group Description"; Text[10])
        {
            CalcFormula = Lookup ("Org-Form/T"."Description 2" WHERE ("Org-Form Code" = FIELD ("Access Group No."),
                                                                     "Org-Form Type" = CONST ("Access Group")));
            Caption = 'Access Group Descr.';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5010; ShortSign; Code[20])
        {
            Caption = 'ShortSign';
        }
        field(5011; Initials; Text[30])
        {
            Caption = 'Initials';
        }
        field(5050; County; Text[30])
        {
            Caption = 'County';
        }
        field(5051; CountryRegionCode; Code[10])
        {
            Caption = 'CountryRegionCode';
            TableRelation = "Country/Region".Code;
        }
        field(5052; CountryRegionName; Text[50])
        {
            CalcFormula = Lookup ("Country/Region".Name WHERE (Code = FIELD (CountryRegionCode)));
            Caption = 'CountryRegionName';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5055; LanguageCode; Code[10])
        {
            Caption = 'LanguageCode';
            TableRelation = Language;
        }
        field(5056; NationalityCode; Code[10])
        {
            Caption = 'NationalityCode';
            TableRelation = "Country/Region".Code;
        }
        field(5060; CompanyPhoneNoExtension; Text[30])
        {
            Caption = 'CompanyPhoneNoExtension';
        }
        field(5061; CompanyMobilePhoneNo; Text[30])
        {
            Caption = 'CompanyMobilePhoneNo';
        }
        field(5065; OfficeRoom; Text[20])
        {
            Caption = 'OfficeRoom';
        }
        field(5070; CountryOfBirthCode; Code[10])
        {
            Caption = 'CountryOfBirthCode';
            TableRelation = "Country/Region".Code;
        }
        field(5071; CountryOfBirthName; Text[50])
        {
            CalcFormula = Lookup ("Country/Region".Name WHERE (Code = FIELD (CountryOfBirthCode)));
            Caption = 'CountryOfBirthName';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5075; PlaceOfBirth; Text[30])
        {
            Caption = 'PlaceOfBirth';
        }
        field(5076; NameOfBirth; Text[30])
        {
            Caption = 'NameOfBirth';
        }
        field(5080; StreetAlternative; Text[50])
        {
            Caption = 'StreetAlternative';
        }
        field(5081; PostCodeAlternative; Code[20])
        {
            Caption = 'PostCodeAlternative';
            TableRelation = "Post Code".Code;
            ValidateTableRelation = false;
        }
        field(5082; CityAlternative; Text[30])
        {
            Caption = 'CityAlternative';
        }
        field(5090; SocialSecurityNumber; Text[30])
        {
            Caption = 'SocialSecurityNumber';
        }
        field(5102; BeginRetirementExpected; Date)
        {
            Caption = 'BeginRetirementExpected';
        }
        field(5104; Age; Integer)
        {
            Caption = 'Age';
            Editable = false;
        }
        field(5105; Seniority; Integer)
        {
            Caption = 'Seniority';
            Editable = false;
        }
        field(5106; SeniorityDate; Date)
        {
            Caption = 'SeniorityDate';
        }
        field(5110; CommitteeElectionAccepted; Boolean)
        {
            Caption = 'CommitteeElectionAccepted';
        }
        field(5120; ProcessResponsibleEmplNo; Code[20])
        {
            Caption = 'ProcessResponsibleEmplNo';
            TableRelation = "Employee/T"."No.";
        }
        field(5122; ProcessResponsibleEmplName; Text[50])
        {
            CalcFormula = Lookup ("Employee/T".Name WHERE ("No." = FIELD (ProcessResponsibleEmplNo)));
            Caption = 'ProcessResponsibleEmplName';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5129; ResidencePermit; Boolean)
        {
            Caption = 'ResidencePermit';
        }
        field(5130; BeginResidencePermit; Date)
        {
            Caption = 'BeginResidencePermit';
        }
        field(5131; EndResidencePermit; Date)
        {
            Caption = 'EndResidencePermit';
        }
        field(5132; ResidencePermitExposed; Date)
        {
            Caption = 'ResidencePermitExposed';
        }
        field(5135; WorkPermit; Boolean)
        {
            Caption = 'WorkPermit';
        }
        field(5136; WorkPermitExposed; Date)
        {
            Caption = 'WorkPermitExposed';
        }
        field(5138; ResourceActivateStatusBlocked; Date)
        {
            Caption = 'ResourceActivateStatusBlocked';
        }
        field(5140; ContactPersEmergeEmplNo1; Code[20])
        {
            Caption = 'ContactPersEmergeEmplNo1';
            TableRelation = "Employee/T"."No.";
        }
        field(5142; ContactPersEmergeEmplName1; Text[50])
        {
            CalcFormula = Lookup ("Employee/T".Name WHERE ("No." = FIELD (ContactPersEmergeEmplNo1)));
            Caption = 'ContactPersEmergeEmplName1';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5150; ContactPersEmergeEmplNo2; Code[20])
        {
            Caption = 'ContactPersEmergeEmplNo2';
            TableRelation = "Employee/T"."No.";
        }
        field(5152; ContactPersEmergeEmplName2; Text[50])
        {
            CalcFormula = Lookup ("Employee/T".Name WHERE ("No." = FIELD (ContactPersEmergeEmplNo2)));
            Caption = 'ContactPersEmergeEmplName2';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5160; RelationshipType; Option)
        {
            Caption = 'RelationshipType';
            OptionCaption = ' ,Marriage Partner,Brothers and Sisters,Child,Mother,Father,Others ';
            OptionMembers = " ","Marriage Partner","Brothers and Sisters",Child,Mother,Father,"Others ";
        }
        field(5200; DenominationNo; Code[20])
        {
            Caption = 'DenominationNo';
            TableRelation = "Property/TM"."No." WHERE (PropertyType = CONST (Denomination));
        }
        field(5201; DenominationLineNo; Integer)
        {
            Caption = 'DenominationLineNo';
            TableRelation = "Property/TM"."Line No." WHERE ("No." = FIELD (DenominationNo));
        }
        field(5203; DenominationDescription; Text[250])
        {
            CalcFormula = Lookup ("Property/TM".PropertyDescription WHERE ("No." = FIELD (DenominationNo),
                                                                          "Line No." = FIELD (DenominationLineNo)));
            Caption = 'DenominationDescription';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5211; PrivateEMail; Text[50])
        {
            Caption = 'PrivateEMail';
        }
        field(5213; PrivateHomepage; Text[50])
        {
            Caption = 'PrivateHomepage';
        }
        field(5220; FamilyStatus; Option)
        {
            Caption = 'FamilyStatus';
            OptionCaption = ' ,unmarried,married,living apart,divorced,widowed,living partnership,finished living partnership,widowed partnership,family status unknown';
            OptionMembers = " ",unmarried,married,"living apart",divorced,widowed,"living partnership","finished living partnership","widowed partnership","Family Status unknown";
        }
        field(5221; NumberOfChildren; Integer)
        {
            Caption = 'NumberOfChildren';
        }
        field(5230; PayScaleAgreement; Code[20])
        {
            Caption = 'PayScaleAgreement';
        }
        field(5232; SalaryGroup; Code[20])
        {
            Caption = 'SalaryGroup';
        }
        field(5234; CareerGroup; Code[20])
        {
            Caption = 'CareerGroup';
        }
        field(5236; NumberOfContracts; Integer)
        {
            Caption = 'NumberOfContracts';
            Editable = false;
        }
        field(5238; EmploymentStatus; Option)
        {
            Caption = 'EmploymentStatus';
            OptionCaption = ' ,salaried,commercial';
            OptionMembers = " ",salaried,commercial;
        }
        field(5240; Executive; Boolean)
        {
            Caption = 'Executive';
        }
        field(5242; FunctionalSupervisor; Boolean)
        {
            Caption = 'FunctionalSupervisor';
        }
        field(5244; EmployeeResponsible; Boolean)
        {
            Caption = 'EmployeeResponsible';
        }
        field(5246; PersonalSignatureInactive; Boolean)
        {
            Caption = 'PersonalSignatureInactive';
        }
        field(6000; "Dimension Code 1"; Code[20])
        {
            Caption = 'Dimension Code 1';
            TableRelation = "DimensionCode/TM"."No.";
        }
        field(6001; "Dimension Value 1"; Code[20])
        {
            Caption = 'Dimension Value 1';
            TableRelation = "DimensionValue/TM".DimensionValue WHERE (DimensionCode = FIELD ("Dimension Value 1"));
        }
        field(6010; "Dimension Code 2"; Code[20])
        {
            Caption = 'Dimension Code 2';
            TableRelation = "DimensionCode/TM"."No.";
        }
        field(6011; "Dimension Value 2"; Code[20])
        {
            Caption = 'Dimension Value 2';
            TableRelation = "DimensionValue/TM".DimensionValue WHERE (DimensionCode = FIELD ("Dimension Value 2"));
        }
        field(6020; "Dimension Code 3"; Code[20])
        {
            Caption = 'Dimension Code 3';
            TableRelation = "DimensionCode/TM"."No.";
        }
        field(6021; "Dimension Value 3"; Code[20])
        {
            Caption = 'Dimension Value 3';
            TableRelation = "DimensionValue/TM".DimensionValue WHERE (DimensionCode = FIELD ("Dimension Value 3"));
        }
        field(6030; "Dimension Code 4"; Code[20])
        {
            Caption = 'Dimension Code 4';
            TableRelation = "DimensionCode/TM"."No.";
        }
        field(6031; "Dimension Value 4"; Code[20])
        {
            Caption = 'Dimension Value 4';
            TableRelation = "DimensionValue/TM".DimensionValue WHERE (DimensionCode = FIELD ("Dimension Value 4"));
        }
        field(6040; "Dimension Code 5"; Code[20])
        {
            Caption = 'Dimension Code 5';
            TableRelation = "DimensionCode/TM"."No.";
        }
        field(6041; "Dimension Value 5"; Code[20])
        {
            Caption = 'Dimension Value 5';
            TableRelation = "DimensionValue/TM".DimensionValue WHERE (DimensionCode = FIELD ("Dimension Value 5"));
        }
        field(6050; "Dimension Code 6"; Code[20])
        {
            Caption = 'Dimension Code 6';
            TableRelation = "DimensionCode/TM"."No.";
        }
        field(6051; "Dimension Value 6"; Code[20])
        {
            Caption = 'Dimension Value 6';
            TableRelation = "DimensionValue/TM".DimensionValue WHERE (DimensionCode = FIELD ("Dimension Value 6"));
        }
        field(6060; "Dimension Code 7"; Code[20])
        {
            Caption = 'Dimension Code 7';
            TableRelation = "DimensionCode/TM"."No.";
        }
        field(6061; "Dimension Value 7"; Code[20])
        {
            Caption = 'Dimension Value 7';
            TableRelation = "DimensionValue/TM".DimensionValue WHERE (DimensionCode = FIELD ("Dimension Value 7"));
        }
        field(6070; "Dimension Code 8"; Code[20])
        {
            Caption = 'Dimension Code 8';
            TableRelation = "DimensionCode/TM"."No.";
        }
        field(6071; "Dimension Value 8"; Code[20])
        {
            Caption = 'Dimension Value 8';
            TableRelation = "DimensionValue/TM".DimensionValue WHERE (DimensionCode = FIELD ("Dimension Value 8"));
        }
        field(6080; "Dimension Code 9"; Code[20])
        {
            Caption = 'Dimension Code 9';
            TableRelation = "DimensionCode/TM"."No.";
        }
        field(6081; "Dimension Value 9"; Code[20])
        {
            Caption = 'Dimension Value 9';
            TableRelation = "DimensionValue/TM".DimensionValue WHERE (DimensionCode = FIELD ("Dimension Value 9"));
        }
        field(6090; "Dimension Code 10"; Code[20])
        {
            Caption = 'Dimension Code 10';
            TableRelation = "DimensionCode/TM"."No.";
        }
        field(6091; "Dimension Value 10"; Code[20])
        {
            Caption = 'Dimension Value 10';
            TableRelation = "DimensionValue/TM".DimensionValue WHERE (DimensionCode = FIELD ("Dimension Value 10"));
        }
        field(6100; "Dimension Code 11"; Code[20])
        {
            Caption = 'Dimension Code 11';
            TableRelation = "DimensionCode/TM"."No.";
        }
        field(6101; "Dimension Value 11"; Code[20])
        {
            Caption = 'Dimension Value 11';
            TableRelation = "DimensionValue/TM".DimensionValue WHERE (DimensionCode = FIELD ("Dimension Value 11"));
        }
        field(6110; "Dimension Code 12"; Code[20])
        {
            Caption = 'Dimension Code 12';
            TableRelation = "DimensionCode/TM"."No.";
        }
        field(6111; "Dimension Value 12"; Code[20])
        {
            Caption = 'Dimension Value 12';
            TableRelation = "DimensionValue/TM".DimensionValue WHERE (DimensionCode = FIELD ("Dimension Value 12"));
        }
        field(6120; "Dimension Code 13"; Code[20])
        {
            Caption = 'Dimension Code 13';
            TableRelation = "DimensionCode/TM"."No.";
        }
        field(6121; "Dimension Value 13"; Code[20])
        {
            Caption = 'Dimension Value 13';
            TableRelation = "DimensionValue/TM".DimensionValue WHERE (DimensionCode = FIELD ("Dimension Value 13"));
        }
        field(6130; "Dimension Code 14"; Code[20])
        {
            Caption = 'Dimension Code 14';
            TableRelation = "DimensionCode/TM"."No.";
        }
        field(6131; "Dimension Value 14"; Code[20])
        {
            Caption = 'Dimension Value 14';
            TableRelation = "DimensionValue/TM".DimensionValue WHERE (DimensionCode = FIELD ("Dimension Value 14"));
        }
        field(6140; "Dimension Code 15"; Code[20])
        {
            Caption = 'Dimension Code 15';
            TableRelation = "DimensionCode/TM"."No.";
        }
        field(6141; "Dimension Value 15"; Code[20])
        {
            Caption = 'Dimension Value 15';
            TableRelation = "DimensionValue/TM".DimensionValue WHERE (DimensionCode = FIELD ("Dimension Value 15"));
        }
        field(6150; "Dimension Code 16"; Code[20])
        {
            Caption = 'Dimension Code 16';
            TableRelation = "DimensionCode/TM"."No.";
        }
        field(6151; "Dimension Value 16"; Code[20])
        {
            Caption = 'Dimension Value 16';
            TableRelation = "DimensionValue/TM".DimensionValue WHERE (DimensionCode = FIELD ("Dimension Value 16"));
        }
        field(6160; "Dimension Code 17"; Code[20])
        {
            Caption = 'Dimension Code 17';
            TableRelation = "DimensionCode/TM"."No.";
        }
        field(6161; "Dimension Value 17"; Code[20])
        {
            Caption = 'Dimension Value 17';
            TableRelation = "DimensionValue/TM".DimensionValue WHERE (DimensionCode = FIELD ("Dimension Value 17"));
        }
        field(6170; "Dimension Code 18"; Code[20])
        {
            Caption = 'Dimension Code 18';
            TableRelation = "DimensionCode/TM"."No.";
        }
        field(6171; "Dimension Value 18"; Code[20])
        {
            Caption = 'Dimension Value 18';
            TableRelation = "DimensionValue/TM".DimensionValue WHERE (DimensionCode = FIELD ("Dimension Value 18"));
        }
        field(6180; "Dimension Code 19"; Code[20])
        {
            Caption = 'Dimension Code 19';
            TableRelation = "DimensionCode/TM"."No.";
        }
        field(6181; "Dimension Value 19"; Code[20])
        {
            Caption = 'Dimension Value 19';
            TableRelation = "DimensionValue/TM".DimensionValue WHERE (DimensionCode = FIELD ("Dimension Value 19"));
        }
        field(6190; "Dimension Code 20"; Code[20])
        {
            Caption = 'Dimension Code 20';
            TableRelation = "DimensionCode/TM"."No.";
        }
        field(6191; "Dimension Value 20"; Code[20])
        {
            Caption = 'Dimension Value 20';
            TableRelation = "DimensionValue/TM".DimensionValue WHERE (DimensionCode = FIELD ("Dimension Value 20"));
        }
        field(8000; ReadyForRelocation; Boolean)
        {
            Caption = 'ReadyForRelocation';
        }
        field(8001; FavoredLocation; Text[30])
        {
            Caption = 'FavoredLocation';
        }
        field(8020; RiscOfLoss; Option)
        {
            Caption = 'RiscOfLoss';
            OptionCaption = ' ,very low,low,high,very high';
            OptionMembers = " ","very low",low,high,"very high";
        }
        field(8021; ConsequencesOfLoss; Option)
        {
            Caption = 'ConsequencesOfLoss';
            OptionCaption = ' ,very low,low,high,very high';
            OptionMembers = " ","very low",low,high,"very high";
        }
        field(8040; HoursPerWeek; Decimal)
        {
            Caption = 'HoursPerWeek';
        }
        field(8060; TeamSize; Decimal)
        {
            Caption = 'TeamSize';
        }
        field(8061; NumberOfSubordinatesDisci; Decimal)
        {
            Caption = 'NumberOfSubordinatesDisci';
        }
        field(8062; NumberOfSubordinatesFunc; Decimal)
        {
            Caption = 'NumberOfSubordinatesFunc';
        }
        field(9000; ProcessingStatus; Option)
        {
            Caption = 'ProcessingStatus';
            OptionCaption = ' ,Employee,Customer,Sub Contractor,Leased Labourer,Applicant,Applicant archived,Favourites,Systeminfo,Contact Person,Service Provider,Trainee,Apprentice,Student,Individual';
            OptionMembers = " ",Employee,Customer,"Sub Contractor","Leased Labourer",Applicant,"Applicant archived",Favourites,Systeminfo,"Contact Person","Service Provider",Trainee,Apprentice,Student,Individual;
        }
        field(9005; EmployeeStatus; Option)
        {
            CalcFormula = Lookup ("EmployeeControl/TM".StatusHistEmployeeStatus WHERE ("Employee No." = FIELD ("No."),
                                                                                      ProcessingType = CONST ("Employee Property"),
                                                                                      PropertyType = CONST ("Status History"),
                                                                                      DimensionRefStatusSync = CONST (true)));
            Caption = 'EmployeeStatus';
            Editable = false;
            FieldClass = FlowField;
            OptionCaption = ' ,active,inactive,terminated';
            OptionMembers = " ",active,inactive,terminated;
        }
        field(9015; Signature; BLOB)
        {
            Caption = 'Signature';
            Compressed = false;
            SubType = Bitmap;
        }
    }

    keys
    {
        key(Key1; "No.")
        {
            Clustered = true;
        }
        key(Key2; "ID No.")
        {
        }
        key(Key3; Name)
        {
        }
        key(Key4; "Soft Terminal Password")
        {
        }
        key(Key5; "Time Object No.", "No.")
        {
        }
        key(Key6; "Time Object No.", Name, "No.")
        {
        }
        key(Key7; "Month of Birth", "Day of Birth")
        {
        }
        key(Key8; "Search Item")
        {
        }
    }

    fieldgroups
    {
    }

    trigger OnModify()
    var
        LdBegActYear: Date;
        LdEndActYear: Date;
    begin
    end;

    var
        GuStdServices: Codeunit "StandardServices/T";
        GrSetup: Record "TempVision Setup Vol.1/T";
        GrSetup2: Record "TempVision Setup Vol.2/T";
        GrUserLine: Record "User Line Vol.1/T";
        GrUserLine2: Record "User Line Vol.2/T";
}

