page 50101 "HISHR Job Time Activities"
{
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 000 2021-11-29  stw     81           Created

    Caption = 'Aktivitäten';
    PageType = CardPart;
    SourceTable = "Resource Cue";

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
                Caption = 'TE Account Entry';

                actions
                {
                    action("<Action5025852>")
                    {
                        AccessByPermission = TableData "CRK Account" = R;
                        Caption = 'Travel Recording';
                        Image = TileCurrency;
                        RunObject = Page "CRK List";
                    }
                }
            }
            cuegroup(Vacation)
            {
                Caption = 'Vacation';

                actions
                {
                    action("Page Soft-Terminal/T")
                    {
                        Caption = 'Soft-Terminal Full-Client';
                        Image = TileCamera;
                        RunObject = Page "Soft-Terminal/T";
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
                            jobTimeControllLoc: Report "Job-Time Controll";
                            startDateLoc: Date;
                            endDateLoc: Date;
                        begin
                            if userSetupLoc.Get(UserId) then begin
                                if SelectMonth(startDateLoc, endDateLoc) then begin
                                    resourceLoc.SetFilter("No.", userSetupLoc."Resource No.");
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
                            activityConfirmationLoc: Report "Activity Confirmation";
                            jobTimeProjectsLoc: Page "Job Time Job-Selection";
                            startDateLoc: Date;
                            endDateLoc: Date;
                        begin
                            if userSetupLoc.Get(UserId) then begin
                                jobTimeProjectsLoc.LookupMode(true);
                                if jobTimeProjectsLoc.RunModal = ACTION::LookupOK then begin
                                    jobTimeProjectsLoc.GetRecord(jobLoc);
                                    jobLoc.SetFilter("No.", jobLoc."No.");
                                    if SelectMonth(startDateLoc, endDateLoc) then begin
                                        jobLoc.SetRange("Posting Date Filter", startDateLoc, endDateLoc);
                                        jobLoc.SetFilter("Resource Filter", userSetupLoc."Resource No.");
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
                field("Time Qty. last Week"; "Time Qty. last Week")
                {
                    DecimalPlaces = 0 : 2;

                    trigger OnDrillDown()
                    begin
                        // START PSA007.stw
                        DrillDownFields(FieldNo("Time Qty. last Week"));
                        // STOP PSA007.stw
                    end;
                }
                field(PercLastWeek; PercLastWeek)
                {
                    AutoFormatExpression = '<Precision,0:0><Standard Format,9>%';
                    AutoFormatType = 10;
                    Caption = 'Last Week';
                    Visible = UserHasReadPermission;
                }
                field("Time Qty. this Week"; "Time Qty. this Week")
                {
                    DecimalPlaces = 0 : 2;

                    trigger OnDrillDown()
                    begin
                        DrillDownFields(FieldNo("Time Qty. this Week"));
                    end;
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
            CalcFields("Res. Capacity t. Week", "Res. Capacity l. Week");

            if "Res. Capacity t. Week" > 0 then begin
                PercThisWeek := "Time Qty. this Week" / "Res. Capacity t. Week";
            end;

            if "Res. Capacity l. Week" > 0 then begin
                PercLastWeek := "Time Qty. last Week" / "Res. Capacity l. Week";
            end;
        end;
        // STOP PSA005.stw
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

    local procedure SelectMonth(var startDateVar: Date; var endDateVar: Date): Boolean
    var
        dateLoc: Record Date;
        selectedLoc: Integer;
        iLoc: Integer;
        numberOfMonthsLoc: Integer;
        monthStrLoc: Text;
    begin
        numberOfMonthsLoc := 6;

        dateLoc.Get(dateLoc."Period Type"::Month, CalcDate('<-CM>', Today));
        dateLoc.SetRange("Period Type", dateLoc."Period Type"::Month);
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
}

