page 50105 HISHKNHRManagementActivities
{
    ApplicationArea = All;
    Caption = 'Activities';
    PageType = CardPart;
    SourceTable = "KVSPSAResource Cue";
    UsageCategory = Lists;

    layout
    {
        area(Content)
        {
            cuegroup(JobTimeRecording)
            {
                Caption = 'Job Time Recording';
                field(TimeSheetCount; TimeSheetCount)
                {
                    Caption = 'Time Sheets';

                    trigger OnDrillDown()
                    begin
                        Page.Run(Page::"KVSPSATime Sheet List PSA", TimeSheetHeader);
                    end;
                }
            }
            cuegroup(Travel)
            {
                Caption = 'TE Account';
                field(TECollection; TECollection)
                {
                    Caption = 'TE-Collection';

                    trigger OnDrillDown()
                    begin
                        Page.Run(Page::"CRK List");
                    end;
                }
                field(TEAccToApprove; TEAccToApprove)
                {
                    Caption = 'TE-Professional Examination';

                    trigger OnDrillDown()
                    begin
                        Page.Run(Page::"CRK Account List");
                    end;
                }
                field(TEPostedAccount; TEPostedAccount)
                {
                    Caption = 'TE-Posted Account';

                    trigger OnDrillDown()
                    begin
                        Page.Run(Page::"CRK Posted Account List");
                    end;
                }
            }
            cuegroup("Employee additions / changes")
            {
                Caption = 'Employee additions / changes';
                field(NewHRCockpitCount; NewHRCockpitCount)
                {
                    Caption = 'HR Cockpit - New';

                    trigger OnDrillDown()
                    var
                        ParameterHRCockpit: Record "KVSPSAHR Cockpit";
                    begin
                        ParameterHRCockpit.Type := ParameterHRCockpit.Type::New;
                        OpenHRCockpit(ParameterHRCockpit);
                    end;
                }
                field(ModifyHRCockpitCount; ModifyHRCockpitCount)
                {
                    Caption = 'HR Cockpit - Update';

                    trigger OnDrillDown()
                    var
                        ParameterHRCockpit: Record "KVSPSAHR Cockpit";
                    begin
                        ParameterHRCockpit.Type := ParameterHRCockpit.Type::Update;
                        OpenHRCockpit(ParameterHRCockpit);
                    end;
                }
                field(ImportHRDataErrorCount; ImportHRDataErrorCount)
                {
                    Caption = 'Incoming HR Data Error Log';
                    Style = Unfavorable;
                    StyleExpr = true;

                    trigger OnDrillDown()
                    begin
                        Page.Run(Page::"HISIncoming HR Data Error List");
                    end;
                }
            }
            cuegroup("Emplyoee Time Management (TempVision)")
            {
                Caption = 'Emplyoee Time Management (TempVision)';
                label(Control50016)
                {
                    Caption = 'Open Entries';
                }
                field(EmployeeCount; EmployeeCount)
                {
                    Caption = 'Employees';

                    trigger OnDrillDown()
                    begin
                        Page.Run(Page::EmployeeListTVX, EmployeeT);
                    end;
                }
                label(Control50018)
                {
                    Caption = 'Time Processing';
                }
                label(Control50019)
                {
                    Caption = 'Employee Planning';
                }
            }
            cuegroup("Finance Management")
            {
                Caption = 'Finance Management';
                field(GLImportCount; GLImportCount)
                {
                    Caption = 'Imported Finance Data';

                    trigger OnDrillDown()
                    begin
                        Page.Run(Page::"HISIncoming SAP G/L Data List");
                    end;
                }
                field(GLImportErrorCount; GLImportErrorCount)
                {
                    Caption = 'Incoming G/L Data Errors';

                    trigger OnDrillDown()
                    begin
                        Page.Run(Page::"HISSAP Inc. G/L Data Error Log");
                    end;
                }
            }
        }
    }
    actions
    {
        area(Processing)
        {
            action("Time Sheet List")
            {
                Caption = 'Time Sheet List';
                Image = "8ball";
                RunObject = page "KVSPSATime Sheet List PSA";
            }
            action("Create Time Sheets")
            {
                Caption = 'Create Time Sheets';
                Image = "8ball";
                RunObject = report "Create Time Sheets";
            }
            action("Post Time Sheets")
            {
                Caption = 'Post Time Sheets';
                Image = PostedTimeSheet;
                RunObject = codeunit "KVSPSATime Sheet Line-Post";
            }
            action("ZDE Card")
            {
                Caption = 'ZDE Card';
                Image = "8ball";
                RunObject = page "KVSPSAZDE-Card";
            }
            action("ZDE Time Recording")
            {
                Caption = 'ZDE Time Recording';
                Image = "8ball";
                RunObject = page "KVSPSAZDE Time Recording";
            }
            action(TravelRecording)
            {
                AccessByPermission = tabledata "CRK Account" = R;
                Caption = 'Travel Recording';
                Image = "8ball";
                RunObject = page "CRK List";
            }
            action("TE New Account")
            {
                Caption = 'TE New Account';
                Image = "8ball";
                RunObject = page "CRK Entry Account Card";
                RunPageMode = Create;
            }
            action("HR Cockpit")
            {
                Caption = 'HR Cockpit';
                RunObject = page "KVSPSAHR Cockpit";
                Image = HRSetup;
            }
            action("Eingehende HR-Daten Übersicht")
            {
                Caption = 'Eingehende HR-Daten Übersicht';
                RunObject = page "Incoming HR Cockpit Data List";
                Image = ImportDatabase;
            }

            action("Incoming SAP G/L Data")
            {
                Caption = 'Incoming SAP G/L Data';
                RunObject = page "HISIncoming SAP G/L Data List";
                Image = ImportDatabase;
            }
            action("Open Entries")
            {
                Caption = 'Open Entries';
                RunObject = page OpenEntriesTVX;
                Image = EntriesList;
            }
            action(Employees)
            {
                Caption = 'Employees';
                RunObject = page EmployeeListTVX;
                Image = Employee;
            }
            action("Time Processing")
            {
                Caption = 'Time Processing';
                RunObject = page TimeProcessingTVX;
                Image = Timeline;
            }
            action("Employee Planning")
            {
                Caption = 'Employee Planning';
                RunObject = page EmployeePlanningTVX;
                Image = Planning;
            }
            action(Periodenbewertung)
            {
                Caption = 'Periodenbewertung';
                RunObject = page PeriodEvaluateTVX;
                Image = PeriodEntries;
            }
        }
    }

    trigger OnOpenPage()
    begin
        Rec.Reset();
        if not Rec.Get() then begin
            Rec.Init();
            Rec.Insert();
        end;

        Rec.SetFilter("Date Filter this Week", '%1..%2', CalcDate('<-WD1>'), Today);
        Rec.SetFilter("Date Filter last Week", '%1..%2', CalcDate('<-WD1-1W>'), CalcDate('<-WD7>'));
        if UserSetup.Get(UserId) then;
        Rec.SetFilter("Resource Filter", '%1', UserSetup."KVSPSAResource No.");
    end;

    trigger OnAfterGetRecord()
    begin
        SetCounter();
    end;

    var
        EmployeeT: Record EmployeeTVX;
        TimeSheetHeader: Record "Time Sheet Header";
        UserSetup: Record "User Setup";
        EmployeeCount: Integer;
        GLImportCount: Integer;
        GLImportErrorCount: Integer;
        ImportHRDataErrorCount: Integer;
        ModifyHRCockpitCount: Integer;
        NewHRCockpitCount: Integer;
        TEAccToApprove: Integer;
        TECollection: Integer;
        TEPostedAccount: Integer;
        TimeSheetCount: Integer;

    local procedure OpenHRCockpit(ParameterHRCockpit: Record "KVSPSAHR Cockpit")
    var
        PSAHRCockpit: Record "KVSPSAHR Cockpit";
    begin
        PSAHRCockpit.SetRange(Type, ParameterHRCockpit.Type);
        Page.Run(Page::"KVSPSAHR Cockpit", PSAHRCockpit);
    end;

    local procedure SetCounter()
    var
        TECueDevicesLoc: Record "CRK Cue";
        IncHRDataErrorLogLoc: Record "HISIncoming HR Data Error Log";
        SAPGLDataBufferLoc: Record "HISSAP G/L Data Buffer";
        SAPIncGLDataErrorLogLoc: Record "HISSAP Inc. G/L Data Error Log";
        PSAHRCockpit: Record "KVSPSAHR Cockpit";
        TVSetupV1Loc: Record TempVisionSetupVol1TVX;
    begin
        TVSetupV1Loc.Get('1');
        TimeSheetHeader.SetFilter("Starting Date", '>=%1', CalcDate('<-7D>', TVSetupV1Loc."GE/Begin of Current Period"));
        TimeSheetHeader.SetFilter("Ending Date", '<=%1', CalcDate('<+7D>', TVSetupV1Loc."GE/End of Current Period"));
        TimeSheetCount := TimeSheetHeader.Count;
        TECollection := TECueDevicesLoc.CountTEAccount();
        TEPostedAccount := TECueDevicesLoc.CountTEAccountPosted();
        PSAHRCockpit.SetRange(Type, PSAHRCockpit.Type::New);
        NewHRCockpitCount := PSAHRCockpit.Count;
        PSAHRCockpit.SetRange(Type, PSAHRCockpit.Type::Update);
        ModifyHRCockpitCount := PSAHRCockpit.Count;
        ImportHRDataErrorCount := IncHRDataErrorLogLoc.Count;
        EmployeeT.SetRange("All Modules Inactive", false);
        EmployeeCount := EmployeeT.Count;
        GLImportCount := SAPGLDataBufferLoc.Count;
        GLImportErrorCount := SAPIncGLDataErrorLogLoc.Count;
        TEAccToApprove := TECueDevicesLoc.CountTEAccountFinishEntry();
    end;
}
