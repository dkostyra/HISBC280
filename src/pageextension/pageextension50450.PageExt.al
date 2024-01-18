pageextension 50450 HISpageextension50450 extends "Structure/TM .NET"
{

    //Unsupported feature: Property Modification (Name) on ""Structure/TM .NET"(Page 5056425)".


    //Unsupported feature: Property Insertion (ApplicationArea) on ""Structure/TM .NET"(Page 5056425)".


    //Unsupported feature: Property Insertion (UsageCategory) on ""Structure/TM .NET"(Page 5056425)".

    layout
    {
        modify(Control1113500000)
        {
            Visible = false;
        }
        modify(SendMessage)
        {
            Visible = false;
        }
        addfirst(content)
        {
            usercontrol(AddIn; "Tempras.TM.JS.Structure")
            {
                ApplicationArea = All;
            }
        }
    }

    var
        lLanguageHelper: DotNet LanguageHelper1;
        TgField001: Label 'DEMO';
        TgField002: Label 'User File Data';
        TgField003: Label 'User Programs';
        TgField004: Label 'Consultant Programs';
        TgField005: Label 'Tables';
        TgField006: Label 'Departments';
        TgField007: Label 'Divisions';
        TgField008: Label 'Activities';
        TgField009: Label 'Companies';
        TgField010: Label 'Pay Groups';
        TgField011: Label 'Group 1';
        TgField012: Label 'Group 2';
        TgField013: Label 'Group 3';
        TgField015: Label 'Target Objects';
        TgField016: Label 'Break Objects';
        TgField017: Label 'Day Objects';
        TgField018: Label 'Alternatives';
        TgField019: Label 'Time Objects';
        TgField020: Label 'Employee Planning';
        TgField021: Label 'Duty Scheduling';
        TgField022: Label 'Soft-Terminal';
        TgField023: Label 'T A R G E T';
        TgField024: Label 'A C T U A L';
        TgField025: Label 'Time Processing';
        TgField026: Label 'R E S U L T';
        TgField027: Label 'Payroll / FDC Integration';
        TgField028: Label 'Reporting';
        TgField029: Label 'Time Grids';
        TgField030: Label 'Time Accounts';
        TgField031: Label 'TA Groups';
        TgField032: Label 'Time Types';
        TgField033: Label 'Calendar';
        TgField034: Label 'Rounding Groups';
        TgField035: Label 'Rounding Objects';
        TgField036: Label 'CASE';
        TgField037: Label 'Org-Groups';
        TgField038: Label 'Algorithms';
        TgField039: Label 'Setup 1';
        TgField040: Label 'Setup 2';
        TgField041: Label 'Setup 3';
        TgField042: Label 'User';
        TgField043: Label 'Calendar';
        TgField044: Label 'Rounding Groups';
        TgField045: Label 'Rounding Objects';
        TgField046: Label 'CASE';
        TgField047: Label 'Org-Groups';
        TgField048: Label 'Algorithms';
        TgField049: Label 'Setup 1';
        TgField050: Label 'Setup 2';
        TgField051: Label 'Setup 3';
        TgField052: Label 'User';
        TgField053: Label 'Calendar';
        TgField054: Label 'Rounding Groups';
        TgField055: Label 'Rounding Objects';
        TgField056: Label 'CASE';
        TgField057: Label 'Org-Groups';
        TgField058: Label 'Algorithms';
        TgField059: Label 'Setup 1';
        TgField060: Label 'Setup 2';
        TgField061: Label 'Setup 3';
        TgField062: Label 'User';
        TgField063: Label 'Calendar';
        TgField064: Label 'Rounding Groups';
        TgField065: Label 'Rounding Objects';
        TgField066: Label 'CASE';
        TgField067: Label 'Org-Groups';
        TgField068: Label 'Algorithms';
        TgField069: Label 'Setup 1';
        TgField070: Label 'Setup 2';
        TgField071: Label 'Setup 3';
        TgField072: Label 'User';
        TgField073: Label 'Calendar';
        TgField074: Label 'Rounding Groups';
        TgField075: Label 'Rounding Objects';
        TgField076: Label 'CASE';
        TgField077: Label 'Org-Groups';
        TgField078: Label 'Algorithms';
        TgField079: Label 'Setup 1';
        TgField080: Label 'Setup 2';
        TgField081: Label 'Setup 3';
        TgField082: Label 'User';
        TgField083: Label 'User';
        TgField084: Label 'Rounding Groups';
        TgField085: Label 'Rounding Objects';
        TgField086: Label 'CASE';
        TgField087: Label 'Org-Groups';
        TgField088: Label 'Algorithms';
        TgField089: Label 'Setup 1';
        TgField090: Label 'Setup 3';
        TgField091: Label 'User';
        TgField092: Label 'User';
        TgField093: Label 'Setup 1';
        TgField094: Label 'Setup 2';
        TgField095: Label 'Setup 3';
        TgField096: Label 'User';
        TgField097: Label 'User';

    trigger ControlAddInReady()
    begin
        InitAddIn;
    end;

    trigger ControlAddInResize()
    begin
    end;

    trigger ButtonClick(index: Integer; data: Text)
    begin
        RunPage(index, data);
    end;

    procedure InitAddIn()
    begin
        //InitAddIn

        CurrPage.AddIn.Init();

        lLanguageHelper := lLanguageHelper.LanguageHelper();
        lLanguageHelper.Add('lblDemo', TgField001);
        lLanguageHelper.Add('lblEnterpriseStructure', TgField002);
        lLanguageHelper.Add('lblDepartments', TgField003);
        lLanguageHelper.Add('lblEmployee', TgField004);
        lLanguageHelper.Add('lblProperties', TgField005);
        lLanguageHelper.Add('lblJob', TgField006);
        lLanguageHelper.Add('lblPosition', TgField007);
        lLanguageHelper.Add('lblFunction', TgField008);
        lLanguageHelper.Add('lblTask', TgField009);
        lLanguageHelper.Add('lblActivity', TgField010);
        lLanguageHelper.Add('lblEquipment', TgField011);
        lLanguageHelper.Add('lblGeneralInfo', TgField012);
        lLanguageHelper.Add('lblAttachment', TgField013);
        lLanguageHelper.Add('lblInterview', TgField015);
        lLanguageHelper.Add('lblTraining', TgField016);
        lLanguageHelper.Add('lblContract', TgField017);
        lLanguageHelper.Add('lblProfession', TgField018);
        lLanguageHelper.Add('lblProfessionExperience', TgField019);
        lLanguageHelper.Add('lblTitle', TgField020);
        lLanguageHelper.Add('lblQualification', TgField021);
        lLanguageHelper.Add('lblBadge', TgField022);
        lLanguageHelper.Add('lblSpecialSkill', TgField023);
        lLanguageHelper.Add('lblMembership', TgField024);
        lLanguageHelper.Add('lblLanguage', TgField025);
        lLanguageHelper.Add('lblHistory', TgField026);
        lLanguageHelper.Add('lblWorkplan', TgField027);
        lLanguageHelper.Add('lblCompetences', TgField028);
        lLanguageHelper.Add('lblProfessionalCompetence', TgField029);
        lLanguageHelper.Add('lblMethodCompetence', TgField030);
        lLanguageHelper.Add('lblSocialCompetence', TgField031);
        lLanguageHelper.Add('lblGoals', TgField032);
        lLanguageHelper.Add('lblEnterpriseGoals', TgField033);
        lLanguageHelper.Add('lblPersonalGoals', TgField034);
        lLanguageHelper.Add('lblPotentials', TgField035);
        lLanguageHelper.Add('lblProfessionalSkills', TgField036);
        lLanguageHelper.Add('lblStrategicSkills', TgField037);
        lLanguageHelper.Add('lblRelationships', TgField038);
        lLanguageHelper.Add('lblSuperiors', TgField039);
        lLanguageHelper.Add('lblStandIn', TgField040);
        lLanguageHelper.Add('lblSubordinates', TgField041);
        lLanguageHelper.Add('lblSuccessors', TgField042);
        lLanguageHelper.Add('lblCustomers', TgField043);
        lLanguageHelper.Add('lblReporting', TgField044);
        lLanguageHelper.Add('lblCertificates', TgField045);
        lLanguageHelper.Add('lblInvitations', TgField046);
        lLanguageHelper.Add('lblRejections', TgField047);
        lLanguageHelper.Add('lblPerformanceAssessment', TgField048);
        lLanguageHelper.Add('lblPerformanceWorkflow', TgField049);
        lLanguageHelper.Add('lblCompetencesWorkflow', TgField050);
        lLanguageHelper.Add('lblGoalsWorkflow', TgField051);
        lLanguageHelper.Add('lblPotentialsWorkflow', TgField052);
        lLanguageHelper.Add('lblPerformanceResult', TgField053);
        lLanguageHelper.Add('lblTopPerformer', TgField054);
        lLanguageHelper.Add('lblHighPerformer', TgField055);
        lLanguageHelper.Add('lblAverage', TgField056);
        lLanguageHelper.Add('lblLowPerformer', TgField057);
        lLanguageHelper.Add('lblUnderPerformer', TgField058);
        lLanguageHelper.Add('lblConsequence', TgField059);
        lLanguageHelper.Add('lblTrainingRequired', TgField060);
        lLanguageHelper.Add('lblCreateScoreCard', TgField061);
        lLanguageHelper.Add('lblPotentialMatrix', TgField062);
        lLanguageHelper.Add('lbl360DegreeAssessment', TgField063);
        lLanguageHelper.Add('lblTalentSearch', TgField064);
        lLanguageHelper.Add('lblJobs', TgField065);
        lLanguageHelper.Add('lblJobDescriptions', TgField066);
        lLanguageHelper.Add('lblJobAdvertisements', TgField067);
        lLanguageHelper.Add('lblOnlineSpeculative', TgField068);
        lLanguageHelper.Add('lblJobApplications', TgField069);
        lLanguageHelper.Add('lblApplicationWorkflow', TgField070);
        lLanguageHelper.Add('lblRequirementsFulFilled', TgField071);
        lLanguageHelper.Add('lblNotFulFilled', TgField072);
        lLanguageHelper.Add('lblEntryHRDepartment', TgField073);
        lLanguageHelper.Add('lblJobApplicationInterviews', TgField074);
        lLanguageHelper.Add('lblAssessmentBy', TgField075);
        lLanguageHelper.Add('lblHRDepartment', TgField076);
        lLanguageHelper.Add('lblSpecializedDepartments', TgField077);
        lLanguageHelper.Add('lblEmployeeRepresentatives', TgField078);
        lLanguageHelper.Add('lblManagement', TgField079);
        lLanguageHelper.Add('lblApplicationResult', TgField080);
        lLanguageHelper.Add('lblEngage', TgField081);
        lLanguageHelper.Add('lblOnHold', TgField082);
        lLanguageHelper.Add('lblReject', TgField083);
        lLanguageHelper.Add('lblGSDimensionCodes', TgField084);
        lLanguageHelper.Add('lblGSDimensionValues', TgField085);
        lLanguageHelper.Add('lblGSDimensionGroups', TgField086);
        lLanguageHelper.Add('lblGSEmployees', TgField087);
        lLanguageHelper.Add('lblGSProperties', TgField088);
        lLanguageHelper.Add('lblGSPropertyGroups', TgField089);
        lLanguageHelper.Add('lblGSStructureElement', TgField090);
        lLanguageHelper.Add('lblGSStructureTree', TgField091);
        lLanguageHelper.Add('lblGSCGPGroups', TgField092);
        lLanguageHelper.Add('lblGSJobDescription', TgField093);
        lLanguageHelper.Add('lblGSJobAdvertisement', TgField094);
        lLanguageHelper.Add('lblGSApplicationManagement', TgField095);
        lLanguageHelper.Add('lblGSEmployeeGroups', TgField096);
        lLanguageHelper.Add('lblGSPerformanceAssessment', TgField097);

        CurrPage.AddIn.SetLanguage(lLanguageHelper.Get());
        CurrPage.AddIn.Create();
    end;

    procedure RunPage(index: Integer; data: Text)
    var
        LiPageID: Integer;
    begin
        //RunPage

        if Evaluate(LiPageID, data) then begin
            PAGE.Run(LiPageID);
        end;
    end;
}

