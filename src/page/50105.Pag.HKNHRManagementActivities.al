page 50105 "HKN HR Management Activities"
{
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 000 2021-11-29  stw     154          Created
    //                         183          Redesigned for HR Management

    Caption = 'Aktivitäten';
    PageType = CardPart;
    SourceTable = "Resource Cue";

    layout
    {
        area(content)
        {
            cuegroup(JobTimeRecording)
            {
                Caption = 'Job Time Recording';
                field(TimeSheetCount; TimeSheetCount)
                {
                    Caption = 'Arbeitszeittabellen


ENU=Time Sheet List';

                    trigger OnDrillDown()
                    begin
                        // Start KVS001.LUDU
                        PAGE.Run(PAGE::"Time Sheet List PSA", TimeSheetHeader);
                        // Stop KVS001.LUDU
                    end;
                }

                actions
                {
                    action("Time Sheet List")
                    {
                        Caption = 'Time Sheet List';
                        RunObject = Page "Time Sheet List PSA";
                    }
                    action("Create Time Sheets")
                    {
                        Caption = 'Create Time Sheets';
                        RunObject = Report "Create Time Sheets";
                    }
                    action("Post Time Sheets")
                    {
                        Caption = 'Post Time Sheets';
                        RunObject = Codeunit "Time Sheet Line-Post";
                    }
                    action("ZDE Card")
                    {
                        Caption = 'ZDE Card';
                        Image = TileYellow;
                        RunObject = Page "ZDE-Card";
                    }
                    action("ZDE Time Recording")
                    {
                        Caption = 'ZDE Time Recording';
                        Image = TilePeople;
                        RunObject = Page "ZDE Time Recording";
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
                        PAGE.Run(PAGE::"CRK List");
                        // Stop KVS001.LUDU
                    end;
                }
                field(TEAccToApprove; TEAccToApprove)
                {
                    Caption = 'TE-Professional Examination';

                    trigger OnDrillDown()
                    begin
                        // Start KVS001.LUDU
                        PAGE.Run(PAGE::"CRK Account List");
                        // Stop KVS001.LUDU
                    end;
                }
                field(TEPostedAccount; TEPostedAccount)
                {
                    Caption = 'TE-Posted Account';

                    trigger OnDrillDown()
                    begin
                        // Start KVS001.LUDU
                        PAGE.Run(PAGE::"CRK Posted Account List");
                        // Stop KVS001.LUDU
                    end;
                }

                actions
                {
                    action("<Action5025852>")
                    {
                        AccessByPermission = TableData "CRK Account" = R;
                        Caption = 'Travel Recording';
                        Image = TileCurrency;
                        RunObject = Page "CRK List";
                    }
                    action("TE New Account")
                    {
                        Caption = 'TE New Account';
                        Image = Travel;
                        RunObject = Page "CRK Entry Account Card";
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
                    StyleExpr = TRUE;

                    trigger OnDrillDown()
                    begin
                        // Start KVS001.LUDU
                        PAGE.Run(PAGE::"Incoming HR Data Error List");
                        // Stop KVS001.LUDU
                    end;
                }

                actions
                {
                    action("HR Cockpit")
                    {
                        Caption = 'HR Cockpit';
                        RunObject = Page "HR Cockpit";
                    }
                    action("Eingehende HR-Daten Übersicht")
                    {
                        Caption = 'Eingehende HR-Daten Übersicht';
                        RunObject = Page "Incoming HR Cockpit Data List";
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
                        PAGE.Run(PAGE::"Employee List/T", EmployeeT);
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
                        RunObject = Page "Open Entries/T";
                    }
                    action(Employees)
                    {
                        Caption = 'Employees';
                        RunObject = Page "Employee List/T";
                    }
                    action("Time Processing")
                    {
                        Caption = 'Time Processing';
                        RunObject = Page "Time Processing/T JS";
                    }
                    action("Employee Planning")
                    {
                        Caption = 'Employee Planning';
                        RunObject = Page "Employee Planning/T JS";
                    }
                    action(Periodenbewertung)
                    {
                        Caption = 'Periodenbewertung';
                        RunObject = Page "Period Evaluate/T";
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
                        PAGE.Run(PAGE::"Incoming SAP G/L Data List");
                        // Stop KVS001.LUDU
                    end;
                }
                field(GLImportErrorCount; GLImportErrorCount)
                {
                    Caption = 'Incoming G/L Data Errors';

                    trigger OnDrillDown()
                    begin
                        // Start KVS001.LUDU
                        PAGE.Run(PAGE::"SAP Inc. G/L Data Error Log");
                        // Stop KVS001.LUDU
                    end;
                }

                actions
                {
                    action("Incoming SAP G/L Data")
                    {
                        Caption = 'Incoming SAP G/L Data';
                        RunObject = Page "Incoming SAP G/L Data List";
                    }
                }
            }
        }
    }

    actions
    {
    }

    trigger OnAfterGetRecord()
    begin
        if UserHasReadPermission then begin
            CalcFields("Res. Capacity t. Week", "Res. Capacity l. Week");

            if "Res. Capacity t. Week" > 0 then begin
                PercThisWeek := "Time Qty. this Week" / "Res. Capacity t. Week";
            end;

            if "Res. Capacity l. Week" > 0 then begin
                PercLastWeek := "Time Qty. last Week" / "Res. Capacity l. Week";
            end;
        end;

        SetCounter;
    end;

    trigger OnOpenPage()
    var
        ResCapacityEntryLoc: Record "Res. Capacity Entry";
        JobTimeLedgerEntryLoc: Record "Job-Time Ledger Entry";
    begin
        Reset;
        if not Get then begin
            Init;
            Insert;
        end;

        SetFilter("Date Filter this Week", '%1..%2', CalcDate('<-WD1>'), Today);
        SetFilter("Date Filter last Week", '%1..%2', CalcDate('<-WD1-1W>'), CalcDate('<-WD7>'));
        if UserSetup.Get(UserId) then;
        SetFilter("Resource Filter", '%1', UserSetup."Resource No.");

        PercThisWeek := 0;
        PercLastWeek := 0;

        UserHasReadPermission := ResCapacityEntryLoc.ReadPermission and JobTimeLedgerEntryLoc.ReadPermission;
    end;

    var
        UserSetup: Record "User Setup";
        PercThisWeek: Decimal;
        PercLastWeek: Decimal;
        C_PSA001: Label 'Please choose a month.';
        [InDataSet]
        UserHasReadPermission: Boolean;
        TimeSheetCount: Integer;
        HRCockpit: Record "HR Cockpit";
        TECollection: Integer;
        TEPostedAccount: Integer;
        NewHRCockpitCount: Integer;
        ModifyHRCockpitCount: Integer;
        ImportHRDataErrorCount: Integer;
        EmployeeCount: Integer;
        GLImportCount: Integer;
        GLImportErrorCount: Integer;
        TEAccToApprove: Integer;
        EmployeeT: Record "Employee/T";
        TimeSheetHeader: Record "Time Sheet Header";

    local procedure selectMonth(var startDateVar: Date; var endDateVar: Date): Boolean
    var
        dateLoc: Record Date;
        currDateLoc: Date;
        selectedLoc: Integer;
        iLoc: Integer;
        numberOfMonthsLoc: Integer;
        monthStrLoc: Text;
    begin
        numberOfMonthsLoc := 6;

        dateLoc.SetRange("Period Type", dateLoc."Period Type"::Month);
        dateLoc.Get(dateLoc."Period Type"::Month, CalcDate('<-CM>', Today));

        for iLoc := 1 to numberOfMonthsLoc do begin
            monthStrLoc := monthStrLoc + dateLoc."Period Name" + ' ' + Format(Date2DMY(dateLoc."Period Start", 3));
            if iLoc <> numberOfMonthsLoc then begin
                monthStrLoc := monthStrLoc + ',';
            end;
            dateLoc.Next(-1);
        end;

        selectedLoc := StrMenu(monthStrLoc, 1, C_PSA001);
        if selectedLoc = 0 then begin
            exit(false);
        end;
        dateLoc.Next(numberOfMonthsLoc - selectedLoc + 1);

        startDateVar := dateLoc."Period Start";
        endDateVar := DMY2Date(Date2DMY(dateLoc."Period End", 1), Date2DMY(dateLoc."Period End", 2), Date2DMY(dateLoc."Period End", 3));

        exit(true);
    end;

    local procedure SetCounter()
    var
        TECueDevicesLoc: Record "CRK Cue";
        IncHRDataErrorLogLoc: Record "Incoming HR Data Error Log";
        SAPGLDataBufferLoc: Record "SAP G/L Data Buffer";
        SAPIncGLDataErrorLogLoc: Record "SAP Inc. G/L Data Error Log";
        TVSetupV1Loc: Record "TempVision Setup Vol.1/T";
    begin
        TVSetupV1Loc.Get('1');
        TimeSheetHeader.SetFilter("Starting Date", '>=%1', CalcDate('<-7D>', TVSetupV1Loc."GE/Begin of Current Period"));
        TimeSheetHeader.SetFilter("Ending Date", '<=%1', CalcDate('<+7D>', TVSetupV1Loc."GE/End of Current Period"));
        TimeSheetCount := TimeSheetHeader.Count;
        TECollection := TECueDevicesLoc.CountTEAccount;
        TEPostedAccount := TECueDevicesLoc.CountTEAccountPosted;
        HRCockpit.SetRange(Type, HRCockpit.Type::New);
        NewHRCockpitCount := HRCockpit.Count;
        HRCockpit.SetRange(Type, HRCockpit.Type::Update);
        ModifyHRCockpitCount := HRCockpit.Count;
        ImportHRDataErrorCount := IncHRDataErrorLogLoc.Count;
        EmployeeT.SetRange("All Modules Inactive", false);
        EmployeeCount := EmployeeT.Count;
        GLImportCount := SAPGLDataBufferLoc.Count;
        GLImportErrorCount := SAPIncGLDataErrorLogLoc.Count;
        TEAccToApprove := TECueDevicesLoc.CountTEAccountFinishEntry;
    end;

    local procedure OpenHRCockpit(TypePar: Option New,Update)
    var
        HRCockpitLoc: Page "HR Cockpit";
    begin
        if TypePar = TypePar::New then begin
            HRCockpit.SetRange(Type, HRCockpit.Type::New);
        end else begin
            HRCockpit.SetRange(Type, HRCockpit.Type::Update);
        end;
        HRCockpitLoc.SetTableView(HRCockpit);
        HRCockpitLoc.Run;
    end;
}

