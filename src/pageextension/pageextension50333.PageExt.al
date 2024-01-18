pageextension 50333 HISpageextension50333 extends "Time Defaults/T .NET"
{

    //Unsupported feature: Property Modification (Name) on ""Time Defaults/T .NET"(Page 5056252)".


    //Unsupported feature: Property Insertion (ApplicationArea) on ""Time Defaults/T .NET"(Page 5056252)".


    //Unsupported feature: Property Insertion (UsageCategory) on ""Time Defaults/T .NET"(Page 5056252)".

    layout
    {
        modify(SendMessage)
        {

            //Unsupported feature: Property Modification (Name) on "SendMessage(Control 1113500001)".


            //Unsupported feature: Property Modification (ControlAddIn) on "SendMessage(Control 1113500001)".

            ApplicationArea = All;
        }
        modify(SendMessage)
        {
            Visible = false;
        }

        //Unsupported feature: Property Deletion (CaptionML) on "SendMessage(Control 1113500001)".


        //Unsupported feature: Property Deletion (SourceExpr) on "SendMessage(Control 1113500001)".

    }
    var
        lLanguageHelper: DotNet LanguageHelper;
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
        TgField014: Label 'Employee';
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
        GuStdServices: Codeunit "StandardServices/T";
        GoPermissionType: Option "read/write",read,blocked;
        GbPermissionEnabled: Boolean;
        TgError999: Label 'Modifying not allowed for this user';


        //Unsupported feature: Code Insertion on "OnDeleteRecord".

        //trigger OnDeleteRecord(): Boolean
        //begin
        /*
        if GoPermissionType = GoPermissionType::read then begin
          Error(TgError999);
        end;
        */
        //end;


        //Unsupported feature: Code Insertion on "OnModifyRecord".

        //trigger OnModifyRecord(): Boolean
        //begin
        /*
        if GoPermissionType = GoPermissionType::read then begin
          Error(TgError999);
        end;
        */
        //end;


        //Unsupported feature: Code Modification on "OnOpenPage".

        //trigger OnOpenPage()
        //>>>> ORIGINAL CODE:
        //begin
        /*
        {XXX
        MESSAGE('Exit Time Defaults TV');

        HYPERLINK('tempvision://time_defaults_tv');
        CurrPage.CLOSE;
        ERROR('');
        }

        GtSendMessage  := 'TimeDefaults' + '|' + UserId + '|' + '' + '|' + CompanyName;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        GuStdServices.TvUserPermissionCheckPage(CurrPage.ObjectId(false),GoPermissionType);
        if GoPermissionType = GoPermissionType::read then begin
          CurrPage.Editable(false);
          GbPermissionEnabled := false;
        end else begin
          GbPermissionEnabled := true;
        end;
        */
        //end;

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
        lLanguageHelper.Add('lblUserFileData', TgField002);
        lLanguageHelper.Add('lblUserPrograms', TgField003);
        lLanguageHelper.Add('lblConsultantPrograms', TgField004);
        lLanguageHelper.Add('lblTables', TgField005);
        lLanguageHelper.Add('lblDepartments', TgField006);
        lLanguageHelper.Add('lblDivisions', TgField007);
        lLanguageHelper.Add('lblActivities', TgField008);
        lLanguageHelper.Add('lblCompanies', TgField009);
        lLanguageHelper.Add('lblPayGroups', TgField010);
        lLanguageHelper.Add('lblGroups1', TgField011);
        lLanguageHelper.Add('lblGroups2', TgField012);
        lLanguageHelper.Add('lblGroups3', TgField013);
        lLanguageHelper.Add('lblEmployees', TgField014);
        lLanguageHelper.Add('lblTargetObjects', TgField015);
        lLanguageHelper.Add('lblBreakObjects', TgField016);
        lLanguageHelper.Add('lblDayObjects', TgField017);
        lLanguageHelper.Add('lblAlternatives', TgField018);
        lLanguageHelper.Add('lblTimeObjects', TgField019);
        lLanguageHelper.Add('lblEmployeePlanning', TgField020);
        lLanguageHelper.Add('lblDutyScheduling', TgField021);
        lLanguageHelper.Add('lblSoftTerminal', TgField022);
        lLanguageHelper.Add('lblTarget', TgField023);
        lLanguageHelper.Add('lblActual', TgField024);
        lLanguageHelper.Add('lblTimeProcessing', TgField025);
        lLanguageHelper.Add('lblResult', TgField026);
        lLanguageHelper.Add('lblPayFDCIntegration', TgField027);
        lLanguageHelper.Add('lblReporting', TgField028);
        lLanguageHelper.Add('lblTimeGrids', TgField029);
        lLanguageHelper.Add('lblTimeAccounts', TgField030);
        lLanguageHelper.Add('lblTAGroups', TgField031);
        lLanguageHelper.Add('lblTimeTypes', TgField032);
        lLanguageHelper.Add('lblCalendar', TgField033);
        lLanguageHelper.Add('lblRoundGroups', TgField034);
        lLanguageHelper.Add('lblRoundObjects', TgField035);
        lLanguageHelper.Add('lblCASE', TgField036);
        lLanguageHelper.Add('lblOrgGroups', TgField037);
        lLanguageHelper.Add('lblAlgorithm', TgField038);
        lLanguageHelper.Add('lblSetup1', TgField039);
        lLanguageHelper.Add('lblSetup2', TgField040);
        lLanguageHelper.Add('lblSetup3', TgField041);
        lLanguageHelper.Add('lblUsers', TgField042);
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

