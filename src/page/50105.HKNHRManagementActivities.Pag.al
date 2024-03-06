#pragma implicitwith disable
page 50105 "HKN HR Management Activities"
{
    ApplicationArea = All;
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 000 2021-11-29  stw     154          Created
    //                         183          Redesigned for HR Management

    Caption = 'Aktivitäten';
    PageType = CardPart;
    SourceTable = "KVSPSAResource Cue";

    layout
    {
        area(Content)
        {
            cuegroup(JobTimeRecording)
            {
                Caption = 'Job Time Recording';
                // ToDo : DrillDown TimeSheetCount
                // field(TimeSheetCount; TimeSheetCount)
                // {
                //     Caption = 'Arbeitszeittabellen';

                //     trigger OnDrillDown()
                //     begin
                //         // Start KVS001.LUDU
                //         PAGE.Run(PAGE::"KVSPSATime Sheet List PSA", TimeSheetHeader);
                //         // Stop KVS001.LUDU
                //     end;
                // }

                actions
                {
                    action("Time Sheet List")
                    {
                        Caption = 'Time Sheet List';
                        RunObject = page "KVSPSATime Sheet List PSA";
                    }
                    action("Create Time Sheets")
                    {
                        Caption = 'Create Time Sheets';
                        RunObject = report "Create Time Sheets";
                    }
                    action("Post Time Sheets")
                    {
                        Caption = 'Post Time Sheets';
                        RunObject = codeunit "KVSPSATime Sheet Line-Post";
                    }
                    action("ZDE Card")
                    {
                        Caption = 'ZDE Card';
                        Image = TileYellow;
                        RunObject = page "KVSPSAZDE-Card";
                    }
                    action("ZDE Time Recording")
                    {
                        Caption = 'ZDE Time Recording';
                        Image = TilePeople;
                        RunObject = page "KVSPSAZDE Time Recording";
                    }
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
                        // Start KVS001.LUDU
                        Page.Run(Page::"CRK List");
                        // Stop KVS001.LUDU
                    end;
                }
                field(TEAccToApprove; TEAccToApprove)
                {
                    Caption = 'TE-Professional Examination';

                    trigger OnDrillDown()
                    begin
                        // Start KVS001.LUDU
                        Page.Run(Page::"CRK Account List");
                        // Stop KVS001.LUDU
                    end;
                }
                field(TEPostedAccount; TEPostedAccount)
                {
                    Caption = 'TE-Posted Account';

                    trigger OnDrillDown()
                    begin
                        // Start KVS001.LUDU
                        Page.Run(Page::"CRK Posted Account List");
                        // Stop KVS001.LUDU
                    end;
                }

                actions
                {
                    action("<Action5025852>")
                    {
                        AccessByPermission = tabledata "CRK Account" = R;
                        Caption = 'Travel Recording';
                        Image = TileCurrency;
                        RunObject = page "CRK List";
                    }
                    action("TE New Account")
                    {
                        Caption = 'TE New Account';
                        Image = Travel;
                        RunObject = page "CRK Entry Account Card";
                        RunPageMode = Create;
                    }
                }
            }
            cuegroup("Employee additions / changes")
            {
                Caption = 'Employee additions / changes';
                field(NewHRCockpitCount; NewHRCockpitCount)
                {
                    Caption = 'HR Cockpit - New';

                    trigger OnDrillDown()
                    begin
                        // Start KVS001.LUDU
                        OpenHRCockpit(0);
                        // Stop KVS001.LUDU
                    end;
                }
                field(ModifyHRCockpitCount; ModifyHRCockpitCount)
                {
                    Caption = 'HR Cockpit - Update';

                    trigger OnDrillDown()
                    begin
                        // Start KVS001.LUDU
                        OpenHRCockpit(1);
                        // Stop KVS001.LUDU
                    end;
                }
                field(ImportHRDataErrorCount; ImportHRDataErrorCount)
                {
                    Caption = 'Incoming HR Data Error Log';
                    Style = Unfavorable;
                    StyleExpr = true;

                    trigger OnDrillDown()
                    begin
                        // Start KVS001.LUDU
                        Page.Run(Page::"HISIncoming HR Data Error List");
                        // Stop KVS001.LUDU
                    end;
                }

                actions
                {
                    action("HR Cockpit")
                    {
                        Caption = 'HR Cockpit';
                        RunObject = page "KVSPSAHR Cockpit";
                    }
                    action("Eingehende HR-Daten Übersicht")
                    {
                        Caption = 'Eingehende HR-Daten Übersicht';
                        RunObject = page "Incoming HR Cockpit Data List";
                    }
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
                        // Start KVS001.LUDU
                        Page.Run(Page::EmployeeListTVX, EmployeeT);
                        // Stop KVS001.LUDU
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

                actions
                {
                    action("Open Entries")
                    {
                        Caption = 'Open Entries';
                        RunObject = page OpenEntriesTVX;
                    }
                    action(Employees)
                    {
                        Caption = 'Employees';
                        RunObject = page EmployeeListTVX;
                    }
                    action("Time Processing")
                    {
                        Caption = 'Time Processing';
                        RunObject = page TimeProcessingTVX;
                    }
                    action("Employee Planning")
                    {
                        Caption = 'Employee Planning';
                        RunObject = page EmployeePlanningTVX;
                    }
                    action(Periodenbewertung)
                    {
                        Caption = 'Periodenbewertung';
                        RunObject = page PeriodEvaluateTVX;
                    }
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
                        // Start KVS001.LUDU
                        Page.Run(Page::"HISIncoming SAP G/L Data List");
                        // Stop KVS001.LUDU
                    end;
                }
                field(GLImportErrorCount; GLImportErrorCount)
                {
                    Caption = 'Incoming G/L Data Errors';

                    trigger OnDrillDown()
                    begin
                        // Start KVS001.LUDU
                        Page.Run(Page::"HISSAP Inc. G/L Data Error Log");
                        // Stop KVS001.LUDU
                    end;
                }

                actions
                {
                    action("Incoming SAP G/L Data")
                    {
                        Caption = 'Incoming SAP G/L Data';
                        RunObject = page "HISIncoming SAP G/L Data List";
                    }
                }
            }
        }
    }

    trigger OnAfterGetRecord()
    begin
        if UserHasReadPermission then begin
            Rec.CalcFields("Res. Capacity t. Week", "Res. Capacity l. Week");

            if Rec."Res. Capacity t. Week" > 0 then
                PercThisWeek := Rec."Time Qty. this Week" / Rec."Res. Capacity t. Week";

            if Rec."Res. Capacity l. Week" > 0 then
                PercLastWeek := Rec."Time Qty. last Week" / Rec."Res. Capacity l. Week";
        end;

        SetCounter();
    end;

    trigger OnOpenPage()
    var
        JobTimeLedgerEntryLoc: Record KVSPSAJobTimeLedgerEntry;
        ResCapacityEntryLoc: Record "Res. Capacity Entry";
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

        PercThisWeek := 0;
        PercLastWeek := 0;

        UserHasReadPermission := ResCapacityEntryLoc.ReadPermission and JobTimeLedgerEntryLoc.ReadPermission;
    end;

    var
        EmployeeT: Record EmployeeTVX;
        HRCockpit: Record "KVSPSAHR Cockpit";
        TimeSheetHeader: Record "Time Sheet Header";
        UserSetup: Record "User Setup";
        UserHasReadPermission: Boolean;
        PercLastWeek: Decimal;
        PercThisWeek: Decimal;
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
        C_PSA001: Label 'Please choose a month.';

    local procedure selectMonth(var startDateVar: Date; var endDateVar: Date): Boolean
    var
        dateLoc: Record Date;
        iLoc: Integer;
        numberOfMonthsLoc: Integer;
        selectedLoc: Integer;
        monthStrLoc: Text;
    begin
        numberOfMonthsLoc := 6;

        dateLoc.SetRange("Period Type", dateLoc."Period Type"::Month);
        dateLoc.Get(dateLoc."Period Type"::Month, CalcDate('<-CM>', Today));

        for iLoc := 1 to numberOfMonthsLoc do begin
            monthStrLoc := monthStrLoc + dateLoc."Period Name" + ' ' + Format(Date2DMY(dateLoc."Period Start", 3));
            if iLoc <> numberOfMonthsLoc then
                monthStrLoc := monthStrLoc + ',';
            dateLoc.Next(-1);
        end;

        selectedLoc := StrMenu(monthStrLoc, 1, C_PSA001);
        if selectedLoc = 0 then
            exit(false);
        dateLoc.Next(numberOfMonthsLoc - selectedLoc + 1);

        startDateVar := dateLoc."Period Start";
        endDateVar := DMY2Date(Date2DMY(dateLoc."Period End", 1), Date2DMY(dateLoc."Period End", 2), Date2DMY(dateLoc."Period End", 3));

        exit(true);
    end;

    local procedure SetCounter()
    var
        TECueDevicesLoc: Record "CRK Cue";
        IncHRDataErrorLogLoc: Record "HISIncoming HR Data Error Log";
        SAPGLDataBufferLoc: Record "HISSAP G/L Data Buffer";
        SAPIncGLDataErrorLogLoc: Record "HISSAP Inc. G/L Data Error Log";
        TVSetupV1Loc: Record TempVisionSetupVol1TVX;
    begin
        TVSetupV1Loc.Get('1');
        TimeSheetHeader.SetFilter("Starting Date", '>=%1', CalcDate('<-7D>', TVSetupV1Loc."GE/Begin of Current Period"));
        TimeSheetHeader.SetFilter("Ending Date", '<=%1', CalcDate('<+7D>', TVSetupV1Loc."GE/End of Current Period"));
        TimeSheetCount := TimeSheetHeader.Count;
        TECollection := TECueDevicesLoc.CountTEAccount();
        TEPostedAccount := TECueDevicesLoc.CountTEAccountPosted();
        HRCockpit.SetRange(Type, HRCockpit.Type::New);
        NewHRCockpitCount := HRCockpit.Count;
        HRCockpit.SetRange(Type, HRCockpit.Type::Update);
        ModifyHRCockpitCount := HRCockpit.Count;
        ImportHRDataErrorCount := IncHRDataErrorLogLoc.Count;
        EmployeeT.SetRange("All Modules Inactive", false);
        EmployeeCount := EmployeeT.Count;
        GLImportCount := SAPGLDataBufferLoc.Count;
        GLImportErrorCount := SAPIncGLDataErrorLogLoc.Count;
        TEAccToApprove := TECueDevicesLoc.CountTEAccountFinishEntry();
    end;

    local procedure OpenHRCockpit(TypePar: Option New,Update)
    var
        HRCockpitLoc: Page "KVSPSAHR Cockpit";
    begin
        if TypePar = TypePar::New then
            HRCockpit.SetRange(Type, HRCockpit.Type::New)
        else
            HRCockpit.SetRange(Type, HRCockpit.Type::Update);
        HRCockpitLoc.SetTableView(HRCockpit);
        HRCockpitLoc.Run();
    end;
}

#pragma implicitwith restore
