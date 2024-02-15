#pragma implicitwith disable
page 50098 "HISJob Time Activities HBP"
{
    // ---------------------------------------------------------------
    // KUMAVISION AG
    // Module : KUMAVISION project (PSA)
    // ---------------------------------------------------------------
    // Job Time Activities (Based on Resource Cue Table)
    // ---------------------------------------------------------------
    // Dev  Name
    // ---------------------------------------------------------------
    // mr   Michael Romano
    // pko  Philipp Kotthoff
    // stw  Stephan Weidmann
    // ---------------------------------------------------------------
    // No. Date        Dev  ToDo         Description
    // ---------------------------------------------------------------
    // 000 2014-03-11  pko  395          created
    // 001 2014-11-26  mr   622          New Stacks for TimePostingInfo
    // 002 2015-11-05  stw  QA           PSA Ids
    // 003 2015-12-23  stw  974          Drilldown = No on Stacks
    // 004 2016-06-07  stw  1236         Replace Job Time Record by ZDE Time Recording
    // 005 2016-11-02  stw  1331         AccessByPermissions
    // 006 2016-11-02  mr                003 deactivated, Drilldown is allowed again
    //                                   Start TimeControll-Reports incl RequestPage (for selecting Printer, or use Priview Only)
    // 007 2016-11-15  stw  1355         DrillDown by Code

    Caption = 'Aktivitäten';
    PageType = CardPart;
    SourceTable = "KVSPSAResource Cue";

    layout
    {
        area(content)
        {
            cuegroup(TimePosting)
            {
                Caption = 'Post times';

                actions
                {
                    action("ZDE Card")
                    {
                        Caption = 'ZDE Card';
                        Description = 'PSA004.stw New';
                        Image = TileYellow;
                        RunObject = Page "KVSPSAZDE-Card";
                    }
                    action("ZDE Time Recording")
                    {
                        Caption = 'ZDE Time Recording';
                        Description = 'PSA004.stw Changed';
                        Image = TilePeople;
                        RunObject = Page "KVSPSAZDE Time Recording";
                    }
                    action(TimeSheet)
                    {
                        Caption = 'Time Sheet';
                        Description = 'PSA004.stw Changed';
                        Image = TileGreen;
                        RunObject = Page "KVSPSATime Sheet List PSA";
                    }
                }
            }
            cuegroup(Reports)
            {
                Caption = 'Reports';

                actions
                {
                    action(JobTimeControll)
                    {
                        Caption = 'Job-Time Controll';
                        Image = TileReport;

                        trigger OnAction()
                        var
                            userSetupLoc: Record "User Setup";
                            resourceLoc: Record Resource;
                            jobTimeControllLoc: Report "KVSPSAJob-Time Controll";
                            startDateLoc: Date;
                            endDateLoc: Date;
                        begin
                            if userSetupLoc.Get(UserId) then begin
                                if selectMonth(startDateLoc, endDateLoc) then begin
                                    resourceLoc.SetFilter("No.", userSetupLoc."KVSPSAResource No.");
                                    resourceLoc.SetRange("Date Filter", startDateLoc, endDateLoc);
                                    // start psa006.mr
                                    //jobTimeControllLoc.USEREQUESTPAGE(FALSE);
                                    // stop psa006.mr
                                    jobTimeControllLoc.SetTableView(resourceLoc);
                                    jobTimeControllLoc.RunModal;
                                end;
                            end;
                        end;
                    }
                    action(ActivityConfirmation)
                    {
                        Caption = 'Activity Confirmation';
                        Image = TileReport;

                        trigger OnAction()
                        var
                            jobLoc: Record Job;
                            userSetupLoc: Record "User Setup";
                            activityConfirmationLoc: Report "KVSPSAActivity Confirmation";
                            jobTimeProjectsLoc: Page "KVSPSAJob Time Job-Selection";
                            startDateLoc: Date;
                            endDateLoc: Date;
                        begin
                            if userSetupLoc.Get(UserId) then begin
                                jobTimeProjectsLoc.LookupMode(true);
                                if jobTimeProjectsLoc.RunModal = ACTION::LookupOK then begin
                                    jobTimeProjectsLoc.GetRecord(jobLoc);
                                    jobLoc.SetFilter("No.", jobLoc."No.");
                                    if selectMonth(startDateLoc, endDateLoc) then begin
                                        jobLoc.SetRange("Posting Date Filter", startDateLoc, endDateLoc);
                                        jobLoc.SetFilter("Resource Filter", userSetupLoc."KVSPSAResource No.");
                                        activityConfirmationLoc.SetTableView(jobLoc);
                                        // start psa006.mr
                                        //activityConfirmationLoc.USEREQUESTPAGE(FALSE);
                                        // stop psa006.mr
                                        activityConfirmationLoc.RunModal;
                                    end;
                                end;
                            end;
                        end;
                    }
                }
            }
            cuegroup("Posted Times")
            {
                Caption = 'Posted Times';
                field("Time Qty. last Week"; Rec."Time Qty. last Week")
                {
                    DecimalPlaces = 0 : 2;

                    // trigger OnDrillDown()
                    // begin
                    //     // START PSA007.stw
                    //     DrillDownFields(FieldNo("Time Qty. last Week"));
                    //     // STOP PSA007.stw
                    // end;
                }
                field(PercLastWeek; PercLastWeek)
                {
                    AutoFormatExpression = '<Precision,0:0><Standard Format,9>%';
                    AutoFormatType = 10;
                    Caption = 'Last Week';
                    Visible = UserHasReadPermission;
                }
                field("Time Qty. this Week"; Rec."Time Qty. this Week")
                {
                    DecimalPlaces = 0 : 2;

                    // trigger OnDrillDown()
                    // begin
                    //     // START PSA007.stw
                    //     DrillDownFields(FieldNo("Time Qty. this Week"));
                    //     // STOP PSA007.stw
                    // end;
                }
                field(PercThisWeek; PercThisWeek)
                {
                    AutoFormatExpression = '<Precision,0:0><Standard Format,9>%';
                    AutoFormatType = 10;
                    Caption = 'This Week till Today';
                    Visible = UserHasReadPermission;
                }
            }
        }
    }

    actions
    {
    }

    trigger OnAfterGetRecord()
    begin
        // START PSA005.stw
        if UserHasReadPermission then begin
            Rec.CalcFields("Res. Capacity t. Week", "Res. Capacity l. Week");

            if Rec."Res. Capacity t. Week" > 0 then begin
                PercThisWeek := Rec."Time Qty. this Week" / Rec."Res. Capacity t. Week";
            end;

            if Rec."Res. Capacity l. Week" > 0 then begin
                PercLastWeek := Rec."Time Qty. last Week" / Rec."Res. Capacity l. Week";
            end;
        end;
        // STOP PSA005.stw
    end;

    trigger OnOpenPage()
    var
        ResCapacityEntryLoc: Record "Res. Capacity Entry";
        JobTimeLedgerEntryLoc: Record KVSPSAJobTimeLedgerEntry;
    begin
        Rec.Reset;
        if not Rec.Get then begin
            Rec.Init;
            Rec.Insert;
        end;

        Rec.SetFilter("Date Filter this Week", '%1..%2', CalcDate('<-WD1>'), Today);
        Rec.SetFilter("Date Filter last Week", '%1..%2', CalcDate('<-WD1-1W>'), CalcDate('<-WD7>'));
        if UserSetup.Get(UserId) then;
        Rec.SetFilter("Resource Filter", '%1', UserSetup."KVSPSAResource No.");

        PercThisWeek := 0;
        PercLastWeek := 0;

        // START PSA005.stw
        UserHasReadPermission := ResCapacityEntryLoc.ReadPermission and JobTimeLedgerEntryLoc.ReadPermission;
        // STOP PSA005.stw
    end;

    var
        UserSetup: Record "User Setup";
        PercThisWeek: Decimal;
        PercLastWeek: Decimal;
        C_PSA001: Label 'Please choose a month.';
        UserHasReadPermission: Boolean;

    local procedure selectMonth(var startDateVar: Date; var endDateVar: Date): Boolean
    var
        dateLoc: Record Date;
        currDateLoc: Date;
        firstDateInMonthLoc: Date;
        selectedLoc: Integer;
        iLoc: Integer;
        numberOfMonthsLoc: Integer;
        monthStrLoc: Text;
    begin
        numberOfMonthsLoc := 6;

        firstDateInMonthLoc := DMY2Date(1, Date2DMY(Today, 2), Date2DMY(Today, 3));
        dateLoc.SetRange("Period Type", dateLoc."Period Type"::Month);
        dateLoc.SetRange("Period Start", firstDateInMonthLoc);
        dateLoc.FindFirst;
        dateLoc.SetRange("Period Start");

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
        end else begin
            dateLoc.Next(numberOfMonthsLoc - selectedLoc + 1);
        end;

        startDateVar := dateLoc."Period Start";
        endDateVar := DMY2Date(Date2DMY(dateLoc."Period End", 1), Date2DMY(dateLoc."Period End", 2), Date2DMY(dateLoc."Period End", 3));

        exit(true);
    end;
}

#pragma implicitwith restore

