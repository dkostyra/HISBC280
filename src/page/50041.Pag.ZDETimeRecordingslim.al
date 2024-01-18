page 50041 "HISZDE Time Recording slim"
{
    // ---------------------------------------------------------------
    // HÖRMANN INFORMATIONSSYSTEME GmbH
    // ---------------------------------------------------------------
    // No. Update  Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 000 ?       ?           DAKO    ?            ?

    Caption = 'ZDE Time Recording';
    DeleteAllowed = false;
    InsertAllowed = false;
    PageType = Worksheet;
    PromotedActionCategories = 'New,Process,Report,Templates';
    SourceTable = Date;
    SourceTableView = SORTING ("Period Type", "Period Start")
                      WHERE ("Period Type" = CONST (Date));

    layout
    {
        area(content)
        {
            field(ResNo; ResNo)
            {
                Caption = 'Resource';
                Editable = ResNoEditable;
                NotBlank = true;
                TableRelation = Resource WHERE (Type = FILTER (<> Machine));

                trigger OnValidate()
                begin
                    // START PSA002.stw
                    DeleteEmptyZDECard(LastResNo);
                    // STOP PSA002.stw
                    SetResNo;
                    // START PSA002.stw
                    LastResNo := ResNo;
                    // STOP PSA002.stw
                    // START PSA003.stw
                    CreateZDEifNotExists;
                    CurrPage.Update(false);
                    // STOP PSA003.stw
                end;
            }
            field("Period Start"; "Period Start")
            {
                Caption = 'Date';
            }
            part(OpenHeader; "ZDE-Header Subform slim")
            {
                Caption = 'ZDE-Card';
                SubPageLink = Date = FIELD ("Period Start");
                SubPageView = SORTING ("No.", Date);
                UpdatePropagation = Both;
                Visible = IsOpenZDE;
            }
            part(ZDELines; "ZDE-Lines Subform")
            {
                Caption = 'Lines';
                Provider = OpenHeader;
                SubPageLink = "ZDE No." = FIELD ("No."),
                              Date = FIELD (Date);
                SubPageView = SORTING ("ZDE No.", Date, "Line No.");
                UpdatePropagation = Both;
                Visible = IsOpenZDE;
            }
            part(PostedHeader; "Post. ZDE-Header Subform")
            {
                Caption = 'Posted ZDE-Card';
                SubPageLink = Date = FIELD ("Period Start");
                SubPageView = SORTING ("No.", Date);
                Visible = IsPostedZDE;
            }
            part(PostZDELines; "Post. ZDE-Lines")
            {
                Caption = 'Lines';
                Provider = PostedHeader;
                SubPageLink = "ZDE No." = FIELD ("No."),
                              Date = FIELD (Date);
                SubPageView = SORTING ("ZDE No.", Date, "Line No.");
                UpdatePropagation = Both;
                Visible = IsPostedZDE;
            }
        }
        area(factboxes)
        {
            part(TimeStatistics; "Time Statistics")
            {
                SubPageLink = "Period Type" = FIELD ("Period Type"),
                              "Period Start" = FIELD ("Period Start");
                SubPageView = SORTING ("Period Type", "Period Start");
                Visible = false;
            }
            part(Control5025854; "ZDE-Line Info")
            {
                Provider = ZDELines;
                SubPageLink = "ZDE No." = FIELD ("ZDE No."),
                              Date = FIELD (Date),
                              "Line No." = FIELD ("Line No.");
                SubPageView = SORTING ("ZDE No.", Date, "Line No.");
                Visible = false;
            }
            part(Control5025853; "ZDE Color Legend")
            {
                Visible = false;
            }
        }
    }

    actions
    {
        area(navigation)
        {
            group(Infos)
            {
                Caption = 'Infos';
                Image = "Action";
                action("Unpost. Cards")
                {
                    Caption = 'Unpost. Cards';
                    Image = ListPage;
                    Promoted = true;
                    PromotedCategory = Process;

                    trigger OnAction()
                    var
                        ZDEHeaderLoc: Record "ZDE-Header";
                    begin
                        // START PSA004.stw
                        if ResNo = '' then begin
                            Message(C_PSA_EnterResFirstMsg);
                            exit;
                        end;
                        ZDEHeaderLoc.Reset;
                        ZDEHeaderLoc.SetRange("No.", ResNo);
                        PAGE.Run(PAGE::"ZDE-Cards List", ZDEHeaderLoc);
                        // STOP PSA004.stw
                    end;
                }
                action("&Post. Timecards")
                {
                    Caption = '&Post. Timecards';
                    Image = PostedTimeSheet;
                    Promoted = true;
                    PromotedCategory = Process;

                    trigger OnAction()
                    var
                        PostZDEHeaderLoc: Record "Post. ZDE-Header";
                    begin
                        if ResNo = '' then begin
                            Message(C_PSA_EnterResFirstMsg);
                            exit;
                        end;
                        PostZDEHeaderLoc.Reset;
                        PostZDEHeaderLoc.SetRange("No.", ResNo);
                        PAGE.Run(PAGE::"Post. ZDE-Card List", PostZDEHeaderLoc);
                    end;
                }
                action("Absence Registration")
                {
                    Caption = 'Absence Registration';
                    Description = 'KVS Show Always - Enabled TRUE';
                    Enabled = true;
                    Image = Absence;
                    Promoted = true;
                    PromotedCategory = Process;

                    trigger OnAction()
                    var
                        EmployeeAbsenceLoc: Record "Employee Absence";
                    begin
                        if ResNo = '' then begin
                            Message(C_PSA_EnterResFirstMsg);
                            exit;
                        end;

                        EmployeeAbsenceLoc.Reset;
                        EmployeeAbsenceLoc.SetCurrentKey("Resource No.", "From Date");
                        EmployeeAbsenceLoc.SetRange("Resource No.", ResNo);
                        // START PSA005.stw
                        EmployeeAbsenceLoc.SetRange("From Date", CalcDate('<-CY>', "Period Start"), CalcDate('<CY>', "Period Start"));
                        // STOP PSA005.stw
                        PAGE.RunModal(PAGE::"Absence Registration", EmployeeAbsenceLoc);
                    end;
                }
            }
        }
        area(processing)
        {
            action("Create Card")
            {
                Caption = 'Create Card';
                Image = New;
                Promoted = true;
                PromotedCategory = New;
                ShortCutKey = 'Ctrl+I';
                Visible = false;

                trigger OnAction()
                begin
                    CreateZDEifNotExists;
                    CurrPage.Update;
                end;
            }
            action(CreateLine)
            {
                Caption = 'New Line';
                Image = NewToDo;
                Promoted = true;
                PromotedIsBig = true;

                trigger OnAction()
                var
                    ZDELine: Record "ZDE-Line";
                    tmpZDELine: Record "ZDE-Line";
                    ZDELineCard: Page "ZDE-Lines slim new";
                    ZDEHeaderLoc: Record "ZDE-Header";
                begin
                    CurrPage.OpenHeader.PAGE.GetRecord(ZDEHeaderLoc);
                    tmpZDELine.Init;
                    tmpZDELine.Validate("ZDE No.", ZDEHeaderLoc."No.");
                    tmpZDELine.Validate(Date, ZDEHeaderLoc.Date);
                    tmpZDELine."Line No." := GetNextZDELineNo(ZDEHeaderLoc);
                    tmpZDELine.Validate("Res.-No.", ZDEHeaderLoc."Res.-No.");
                    tmpZDELine.Insert(true);
                    Commit;
                    tmpZDELine.SetRecFilter;
                    ZDELineCard.SetRecord(tmpZDELine);
                    ZDELineCard.LookupMode(true);
                    ZDELineCard.Editable(true);
                    ZDELineCard.SetTableView(tmpZDELine);
                    if ZDELineCard.RunModal = ACTION::LookupOK then begin
                        ZDELineCard.GetRecord(tmpZDELine);
                        //IF NOT tmpZDELine.INSERT(TRUE) THEN
                        //  tmpZDELine.MODIFY;
                        /*
                        ZDELine.INIT;
                        ZDELine.TRANSFERFIELDS(tmpZDELine,FALSE);
                        ZDELine."ZDE No." := tmpZDELine."ZDE No.";
                        ZDELine.Date := tmpZDELine.Date;
                        ZDELine."Line No." := tmpZDELine."Line No.";
                        */
                        if not tmpZDELine.Insert then
                            tmpZDELine.Modify;
                    end else begin
                        ZDELineCard.GetRecord(tmpZDELine);
                        tmpZDELine.Delete;
                    end;


                end;
            }
            action("Delete Card")
            {
                Caption = 'Delete Card';
                Enabled = IsOpenZDE;
                Image = Delete;
                Promoted = true;
                PromotedCategory = Process;
                ShortCutKey = 'Ctrl+D';

                trigger OnAction()
                var
                    ZDEHeaderLoc: Record "ZDE-Header";
                begin
                    CurrPage.OpenHeader.PAGE.GetRecord(ZDEHeaderLoc);
                    if Confirm(C_PSA_DeleteQst, false, ZDEHeaderLoc."No.", ZDEHeaderLoc.Date) then begin
                        ZDEHeaderLoc.Delete(true);
                    end;
                end;
            }
            action("Re&lease act. ZDE-Card")
            {
                Caption = 'Re&lease act. ZDE-Card';
                Enabled = IsOpenZDE;
                Image = ReleaseDoc;
                Promoted = true;
                PromotedCategory = New;
                PromotedIsBig = true;
                ShortCutKey = 'Ctrl+F9';

                trigger OnAction()
                begin
                    CurrPage.OpenHeader.PAGE.Release;
                    CurrPage.Update(false);
                end;
            }
            action("Re&open active ZDE-Card")
            {
                Caption = 'Re&open active ZDE-Card';
                Enabled = IsOpenZDe;
                Image = ReOpen;
                Promoted = true;
                PromotedCategory = Process;
                ShortCutKey = 'Ctrl+F8';

                trigger OnAction()
                begin
                    CurrPage.OpenHeader.PAGE.ReOpen;
                    CurrPage.Update(false);
                end;
            }
            action("&cancel Post. ZDE-Card Res.")
            {
                Caption = '&cancel Post. ZDE-Card Res.';
                Enabled = IsPostedZDE;
                Image = Cancel;
                Promoted = true;
                PromotedCategory = Process;

                trigger OnAction()
                begin
                    CurrPage.PostedHeader.PAGE.CancelCard;
                    CurrPage.Update(false);
                end;
            }
            separator(Action5025869)
            {
            }
            action("P&ost")
            {
                Caption = 'P&ost';
                Ellipsis = true;
                Enabled = IsOpenZDE;
                Image = PostOrder;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                ShortCutKey = 'F9';

                trigger OnAction()
                begin
                    CurrPage.OpenHeader.PAGE.PostCard;
                    CurrPage.Update(false);
                end;
            }
            group("Hörmann")
            {
                Caption = 'Hörmann';
                action(KVS_CopyFromLastZDE)
                {
                    Caption = 'Initialize from last ZDE-Card';
                    Enabled = IsOpenZDE;
                    Image = CopyWorksheet;
                    Promoted = true;

                    trigger OnAction()
                    var
                        TimeCheckMgtLoc: Codeunit "Time Check Mgt.";
                    begin
                        TimeCheckMgtLoc.CopyLastZDEtoZDE(ResNo, "Period Start");
                        CurrPage.Update(false);
                    end;
                }
            }
        }
    }

    trigger OnAfterGetCurrRecord()
    var
        PostZDEHeaderLoc: Record "Post. ZDE-Header";
        ZDEHeaderLoc: Record "ZDE-Header";
        ChosenDateLoc: Date;
    begin
        if ResNo = '' then begin
            Message(C_PSA_EnterResFirstMsg);
            exit;
        end;

        ChosenDateLoc := GetChosenDate;
        if (ChosenDateLoc <> 0D) and
           (ChosenDateLoc <> "Period Start")
        then begin
            Get("Period Type"::Date, ChosenDateLoc);
        end;

        IsPostedZDE := PostZDEHeaderLoc.Get(ResNo, "Period Start");
        IsOpenZDE := ZDEHeaderLoc.Get(ResNo, "Period Start");

        SetDate;
    end;

    trigger OnOpenPage()
    var
        UserSetupLoc: Record "User Setup";
    begin
        //start psa006.mr
        if not ModLicMgt.IsLicensed('904666') then
            Error(C_PSA_LicErr);
        //stop psa006.mr
        UserSetupLoc.Get(UserId);
        ResNo := UserSetupLoc."Resource No.";
        ResNoEditable := UserSetupLoc."Other Resources";
        // START PSA002.stw
        LastResNo := ResNo;
        // STOP PSA002.stw
        if not UserSetupLoc."Other Resources" and
           (ResNo = '')
        then begin
            UserSetupLoc.TestField("Resource No.");
        end;
        SetResNo;

        if GetFilter("Period Start") = '' then begin
            "Period Start" := Today;
            CreateZDEifNotExists;
        end;
    end;

    trigger OnQueryClosePage(CloseAction: Action): Boolean
    begin
        // START PSA002.stw
        DeleteEmptyZDECard(ResNo);
        // STOP PSA002.stw
        exit(true);
    end;

    var
        ModLicMgt: Codeunit "Module License Mgt.";
        ResNo: Code[20];
        LastResNo: Code[20];
        [InDataSet]
        ResNoEditable: Boolean;
        [InDataSet]
        IsPostedZDE: Boolean;
        C_PSA_EnterResFirstMsg: Label 'Please enter Resource No. first.';
        [InDataSet]
        IsOpenZDE: Boolean;
        C_PSA_DeleteQst: Label 'Delete %1 · %2?';
        C_PSA_LicErr: Label 'The module comfort time tracking has not been activated.';

    local procedure SetResNo()
    var
        ResLoc: Record Resource;
    begin
        if ResNo = '' then begin
            exit;
        end;
        ResLoc.Get(ResNo);
        if ResLoc.Type = ResLoc.Type::Machine then begin
            ResLoc.FieldError(Type);
        end;
        CurrPage.OpenHeader.PAGE.SetResNo(ResNo);
        CurrPage.PostedHeader.PAGE.SetResNo(ResNo);
        //CurrPage.DateChoicePrvMonth.PAGE.SetResNo(ResNo);
        //CurrPage.DateChoiceActMonth.PAGE.SetResNo(ResNo);
        //CurrPage.DateChoiceNxtMonth.PAGE.SetResNo(ResNo);
        CurrPage.TimeStatistics.PAGE.SetResNo(ResNo);
        CurrPage.Update(false);
        /*
        CurrPage.OpenHeader.PAGE.SetResNo(ResNo);
        CurrPage.PostedHeader.PAGE.SetResNo(ResNo);
        CurrPage.DateChoicePrvMonth.PAGE.SetResNo(ResNo);
        CurrPage.DateChoiceActMonth.PAGE.SetResNo(ResNo);
        CurrPage.DateChoiceNxtMonth.PAGE.SetResNo(ResNo);
        CurrPage.TimeStatistics.PAGE.SetResNo(ResNo);
        */
        // START PSA009.stw
        SetFilterOnLinePages;
        // STOP PSA009.stw

    end;

    local procedure GetChosenDate() ChosenDateRetVal: Date
    begin
        // Lesen des Datums Resetted es auch gleich; alos keine Wiederholung möglich!
        //ChosenDateRetVal := CurrPage.DateChoicePrvMonth.PAGE.GetDate;
        if ChosenDateRetVal <> 0D then begin
            exit;
        end;

        //ChosenDateRetVal := CurrPage.DateChoiceActMonth.PAGE.GetDate;
        if ChosenDateRetVal <> 0D then begin
            exit;
        end;

        //ChosenDateRetVal := CurrPage.DateChoiceNxtMonth.PAGE.GetDate;
        if ChosenDateRetVal <> 0D then begin
            exit;
        end;
    end;

    local procedure SetDate()
    begin
        //CurrPage.DateChoicePrvMonth.PAGE.SetDate("Period Start");
        //CurrPage.DateChoiceActMonth.PAGE.SetDate("Period Start");
        //CurrPage.DateChoiceNxtMonth.PAGE.SetDate("Period Start");
        // START PSA009.stw
        SetFilterOnLinePages;
        // STOP PSA009.stw

        CurrPage.Update(false);
    end;

    local procedure CreateZDEifNotExists()
    var
        PostZDEHeaderLoc: Record "Post. ZDE-Header";
        ZDEHeaderLoc: Record "ZDE-Header";
    begin
        if ResNo = '' then begin
            exit;
        end;

        if PostZDEHeaderLoc.Get(ResNo, "Period Start") then begin
            exit;
        end;

        if ZDEHeaderLoc.Get(ResNo, "Period Start") then begin
            exit;
        end;

        ZDEHeaderLoc.Init;
        ZDEHeaderLoc.Validate("No.", ResNo);
        ZDEHeaderLoc.Validate(Date, "Period Start");
        ZDEHeaderLoc.Insert(true);
    end;

    local procedure DeleteEmptyZDECard(ResNoPar: Code[20])
    var
        ZDEHeaderLoc: Record "ZDE-Header";
    begin
        // START PSA002.stw
        if not (false in
             [ZDEHeaderLoc.Get(ResNoPar, "Period Start"), ZDEHeaderLoc.Status = ZDEHeaderLoc.Status::open])
        then begin
            ZDEHeaderLoc.CalcFields("Lines Exists");
            if not ZDEHeaderLoc."Lines Exists" and
              // START PSA007.stw
              (ZDEHeaderLoc."From Time" = 0T) and
              (ZDEHeaderLoc."To Time" = 0T) and
              (ZDEHeaderLoc."Break Time" = 0) and
              (ZDEHeaderLoc."Reason Absence Code" = '')
            // STOP PSA007.stw
            then begin
                ZDEHeaderLoc.Delete(true);
            end;
        end;
        // STOP PSA002.stw
    end;

    local procedure SetFilterOnLinePages()
    var
        PostZDELineLoc: Record "Post. ZDE-Line";
        ZDELineLoc: Record "ZDE-Line";
    begin
        // STOP PSA009.stw
        ZDELineLoc.Reset;
        ZDELineLoc.FilterGroup(9);
        ZDELineLoc.SetRange("ZDE No.", ResNo);
        ZDELineLoc.SetRange(Date, "Period Start");
        ZDELineLoc.FilterGroup(0);
        CurrPage.ZDELines.PAGE.SetTableView(ZDELineLoc);

        PostZDELineLoc.Reset;
        PostZDELineLoc.FilterGroup(9);
        PostZDELineLoc.SetRange("ZDE No.", ResNo);
        PostZDELineLoc.SetRange(Date, "Period Start");
        PostZDELineLoc.FilterGroup(0);
        CurrPage.PostZDELines.PAGE.SetTableView(PostZDELineLoc);
        // STOP PSA009.stw
    end;

    local procedure _KVSF_()
    begin
    end;

    local procedure PrintTVCard()
    var
        EmployeeTLoc: Record "Employee/T";
        ResourceLoc: Record Resource;
        TimeCardTLoc: Report "Time Card/T";
    begin
        // START KVS001.stw
        if ResNo = '' then begin
            Error(C_PSA_EnterResFirstMsg);
        end;
        TestField("Period Start");

        EmployeeTLoc.SetRange("Employee No. - Resource", ResNo);
        EmployeeTLoc.FindFirst;

        TimeCardTLoc.SetEmployeeNo(EmployeeTLoc."No.");
        TimeCardTLoc.SetDate("Period Start");
        TimeCardTLoc.SetTableView(EmployeeTLoc);
        TimeCardTLoc.RunModal;
        // STOP KVS001.stw
    end;

    local procedure PrintJobTimeEntryPerEmployee()
    var
        JobTimeLedgerEntryLoc: Record "Job-Time Ledger Entry";
    begin
        // START KVS001.stw
        if ResNo = '' then begin
            Error(C_PSA_EnterResFirstMsg);
        end;
        TestField("Period Start");
        JobTimeLedgerEntryLoc.Reset;
        JobTimeLedgerEntryLoc.SetRange("Resource No.", ResNo);
        JobTimeLedgerEntryLoc.SetRange("Posting Date", CalcDate('<-CM>', "Period Start"), CalcDate('<+CM>', "Period Start"));
        REPORT.Run(REPORT::"Job-Time Entr. per Employee/J.", true, true, JobTimeLedgerEntryLoc);
    end;

    local procedure PrintJobEntryPerEmployee()
    var
        JobLedgerEntryLoc: Record "Job Ledger Entry";
    begin
        // START KVS001.stw
        if ResNo = '' then begin
            Error(C_PSA_EnterResFirstMsg);
        end;
        TestField("Period Start");
        JobLedgerEntryLoc.Reset;
        JobLedgerEntryLoc.SetRange(Type, JobLedgerEntryLoc.Type::Resource);
        JobLedgerEntryLoc.SetRange("No.", ResNo);
        JobLedgerEntryLoc.SetRange("Posting Date", CalcDate('<-CM>', "Period Start"), CalcDate('<+CM>', "Period Start"));
        JobLedgerEntryLoc.SetRange("Entry Type", JobLedgerEntryLoc."Entry Type"::Usage);
        REPORT.Run(REPORT::"Job-Entries per Employee/J.", true, true, JobLedgerEntryLoc);
        // STOP KVS001.stw
    end;

    local procedure _HIS_()
    begin
    end;

    local procedure GetNextZDELineNo(pZDEHeader: Record "ZDE-Header"): Integer
    var
        lZDELine: Record "ZDE-Line";
    begin
        lZDELine.SetRange("ZDE No.", pZDEHeader."No.");
        lZDELine.SetRange(Date, pZDEHeader.Date);
        if lZDELine.FindLast then
            exit(lZDELine."Line No." + 10000)
        else
            exit(10000);
    end;
}

