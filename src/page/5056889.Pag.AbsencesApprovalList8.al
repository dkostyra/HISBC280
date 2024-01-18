page 5056889 "HISAbsences Approval List/8"
{
    Caption = 'Create Absences Applications';
    CardPageID = "Employee Workflow Card/8";
    DeleteAllowed = false;
    ModifyAllowed = false;
    PageType = List;
    PromotedActionCategories = 'New,Process,Report,View';
    SourceTable = "Absent Time Application/T";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                Editable = false;
                field("Status Appl. Management"; "Status Appl. Management")
                {
                    ApplicationArea = All;
                }
                field("Employee No."; "Employee No.")
                {
                    ApplicationArea = All;

                    trigger OnDrillDown()
                    begin
                        //INACTIVE BY TEMPRAS
                    end;

                    trigger OnLookup(var Text: Text): Boolean
                    begin
                        //INACTIVE BY TEMPRAS
                    end;
                }
                field(Name; Name)
                {
                    ApplicationArea = All;

                    trigger OnDrillDown()
                    begin
                        //INACTIVE BY TEMPRAS
                    end;

                    trigger OnLookup(var Text: Text): Boolean
                    begin
                        //INACTIVE BY TEMPRAS
                    end;
                }
                field("From Date"; "From Date")
                {
                    ApplicationArea = All;
                }
                field("To Date"; "To Date")
                {
                    ApplicationArea = All;
                }
                field("TA No. Absent Day 1"; "TA No. Absent Day 1")
                {
                    ApplicationArea = All;
                    Caption = 'TA No. Absent Day 1';

                    trigger OnDrillDown()
                    begin
                        //INACTIVE BY TEMPRAS
                    end;

                    trigger OnLookup(var Text: Text): Boolean
                    begin
                        //INACTIVE BY TEMPRAS
                    end;
                }
                field("TA Descr. Absent Day 1"; "TA Descr. Absent Day 1")
                {
                    ApplicationArea = All;
                    Caption = 'TA Descr. Absent Day 1';

                    trigger OnDrillDown()
                    begin
                        //INACTIVE BY TEMPRAS
                    end;

                    trigger OnLookup(var Text: Text): Boolean
                    begin
                        //INACTIVE BY TEMPRAS
                    end;
                }
                field("TA No. Absent Day 2"; "TA No. Absent Day 2")
                {
                    ApplicationArea = All;
                    Caption = 'TA No. Absent Day 2';

                    trigger OnDrillDown()
                    begin
                        //INACTIVE BY TEMPRAS
                    end;

                    trigger OnLookup(var Text: Text): Boolean
                    begin
                        //INACTIVE BY TEMPRAS
                    end;
                }
                field("TA Descr. Absent Day 2"; "TA Descr. Absent Day 2")
                {
                    ApplicationArea = All;
                    Caption = 'TA Descr. Absent Day 2';

                    trigger OnDrillDown()
                    begin
                        //INACTIVE BY TEMPRAS
                    end;

                    trigger OnLookup(var Text: Text): Boolean
                    begin
                        //INACTIVE BY TEMPRAS
                    end;
                }
                field("TA No. Workflow"; "TA No. Workflow")
                {
                    ApplicationArea = All;
                    Visible = GbTimeAccVisible;

                    trigger OnDrillDown()
                    begin
                        //INACTIVE BY TEMPRAS
                    end;

                    trigger OnLookup(var Text: Text): Boolean
                    begin
                        //INACTIVE BY TEMPRAS
                    end;
                }
                field("TA Desc. Workflow"; "TA Desc. Workflow")
                {
                    ApplicationArea = All;
                    Visible = GbTimeAccVisible;

                    trigger OnDrillDown()
                    begin
                        //INACTIVE BY TEMPRAS
                    end;

                    trigger OnLookup(var Text: Text): Boolean
                    begin
                        //INACTIVE BY TEMPRAS
                    end;
                }
                field("TA Value Workflow"; "TA Value Workflow")
                {
                    ApplicationArea = All;
                    Visible = GbTimeAccVisible;

                    trigger OnDrillDown()
                    begin
                        //INACTIVE BY TEMPRAS
                    end;

                    trigger OnLookup(var Text: Text): Boolean
                    begin
                        //INACTIVE BY TEMPRAS
                    end;
                }
                field(Comment; Comment)
                {
                    ApplicationArea = All;
                }
                field("Entry Date"; "Entry Date")
                {
                    ApplicationArea = All;
                }
                field("Entry Time"; "Entry Time")
                {
                    ApplicationArea = All;
                }
                field("Created by User No."; "Created by User No.")
                {
                    ApplicationArea = All;

                    trigger OnDrillDown()
                    begin
                        //INACTIVE BY TEMPRAS
                    end;

                    trigger OnLookup(var Text: Text): Boolean
                    begin
                        //INACTIVE BY TEMPRAS
                    end;
                }
            }
            part(MyMatrix; "Absences Appl. Matrix/T")
            {
                ApplicationArea = All;
                Visible = GbMatrixVisible;
            }
        }
    }

    actions
    {
        area(processing)
        {
            group("<Action1113500021>")
            {
                Caption = 'View';
                action(Details)
                {
                    ApplicationArea = All;
                    Caption = 'Details';
                    Enabled = GbPermissionEnabled;
                    Image = View;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;

                    trigger OnAction()
                    begin
                        if not Rec.IsEmpty then begin
                            Clear(GfApplMake);
                            GfApplMake.Def(GrEmployee."No.", Rec);
                            GfApplMake.RunModal;
                        end;
                    end;
                }
                action("<Action1113500005>")
                {
                    ApplicationArea = All;
                    Caption = 'Cancel';
                    Enabled = GbPermissionEnabled;
                    Image = Reject;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;

                    trigger OnAction()
                    var
                        LbFlag: Boolean;
                    begin
                        if Confirm(TgText001, false) then begin
                            LbFlag := false;
                            if "Status Appl. Management" = "Status Appl. Management"::Open then begin
                                if "TA No. Absent Day 1" <> '' then begin
                                    if GrTimeAcc.Get("TA No. Absent Day 1") then begin
                                        if GrTimeAcc."TA No. Dest/AT Appl. Cancel" <> '' then begin
                                            LbFlag := true;
                                        end;
                                    end;
                                end;
                                if "TA No. Absent Day 2" <> '' then begin
                                    if GrTimeAcc.Get("TA No. Absent Day 2") then begin
                                        if GrTimeAcc."TA No. Dest/AT Appl. Cancel" <> '' then begin
                                            LbFlag := true;
                                        end;
                                    end;
                                end;
                            end;

                            if not LbFlag then begin
                                if "Status Appl. Management" = "Status Appl. Management"::Open then begin
                                    "Status Appl. Management" := "Status Appl. Management"::Cancelled;
                                    if GoLicenseType = GoLicenseType::"Full User" then begin
                                        Modify(true);
                                        GrEmplFieldLine.Reset;
                                        GrEmplFieldLine.SetRange(GrEmplFieldLine."W/Employee No.", "Employee No.");
                                        GrEmplFieldLine.SetRange(GrEmplFieldLine."W/From Date", "From Date");
                                        GrEmplFieldLine.SetRange(GrEmplFieldLine."W/To Date", "To Date");
                                        GrEmplFieldLine.SetRange(GrEmplFieldLine."W/Process No.", "Process No.");
                                        if GrEmplFieldLine.Find('-') then begin
                                            repeat
                                                GrEmplFieldLine."W/Status Appl. Management" :=
                                                  GrEmplFieldLine."W/Status Appl. Management"::Cancelled;
                                                GrEmplFieldLine."W/Status Processing" := false;
                                                GrEmplFieldLine.Modify;
                                                if (GrEmplFieldLine."W/Time Acc. No. - Miss. Day 1" <> '') and
                                                   (GrEmplFieldLine."W/Time Acc. No. - Miss. Day 1" =
                                                    GrEmplFieldLine."W/Time Acc. No. - Miss. Day 2") then begin
                                                    GuStdServices.WorkflowCancel("Employee No.", "From Date", "To Date",
                                                      GrEmplFieldLine."W/Time Acc. No. - Miss. Day 1", 1);
                                                end else begin
                                                    if (GrEmplFieldLine."W/Time Acc. No. - Miss. Day 1" <> '') and
                                                       (GrEmplFieldLine."W/Time Acc. No. - Miss. Day 2" <> '') and
                                                       (GrEmplFieldLine."W/Time Acc. No. - Miss. Day 1" <>
                                                        GrEmplFieldLine."W/Time Acc. No. - Miss. Day 2") then begin
                                                        GuStdServices.WorkflowCancel("Employee No.", "From Date", "To Date",
                                                          GrEmplFieldLine."W/Time Acc. No. - Miss. Day 1", 2);
                                                        GuStdServices.WorkflowCancel("Employee No.", "From Date", "To Date",
                                                          GrEmplFieldLine."W/Time Acc. No. - Miss. Day 2", 3);
                                                    end else begin
                                                        if (GrEmplFieldLine."W/Time Acc. No. - Miss. Day 1" <> '') and
                                                           (GrEmplFieldLine."W/Time Acc. No. - Miss. Day 2" = '') then begin
                                                            GuStdServices.WorkflowCancel("Employee No.", "From Date", "To Date",
                                                              GrEmplFieldLine."W/Time Acc. No. - Miss. Day 1", 2);
                                                        end else begin
                                                            if (GrEmplFieldLine."W/Time Acc. No. - Miss. Day 1" = '') and
                                                               (GrEmplFieldLine."W/Time Acc. No. - Miss. Day 2" <> '') then begin
                                                                GuStdServices.WorkflowCancel("Employee No.", "From Date", "To Date",
                                                                  GrEmplFieldLine."W/Time Acc. No. - Miss. Day 2", 3);
                                                            end;
                                                        end;
                                                    end;
                                                end;
                                            until GrEmplFieldLine.Next = 0;
                                        end;
                                    end else begin
                                        GuSoftTermServices.VacApplicationCancel("Employee No.", "Process No.", GbError, GtError);

                                        if GtError <> '' then begin
                                            if GbError then begin
                                                Error(GtError);
                                            end else begin
                                                Message(GtError);
                                            end;
                                        end;

                                        if GrSetup2."CC/ST LimitedUser w.Message" then begin
                                            Message(TgText100);
                                        end;
                                    end;
                                end else begin
                                    Message(TgText002);
                                end;
                            end else begin
                                Message(TgText007);
                            end;
                        end;
                    end;
                }
                action("Open Applications")
                {
                    ApplicationArea = All;
                    Caption = 'Open Applications';
                    Enabled = GbPermissionEnabled;
                    Image = View;
                    Promoted = true;
                    PromotedCategory = Category4;

                    trigger OnAction()
                    begin
                        SetRange("Status Appl. Management", 1);
                    end;
                }
                action("Approved Applications")
                {
                    ApplicationArea = All;
                    Caption = 'Approved Applications';
                    Enabled = GbPermissionEnabled;
                    Image = Approve;
                    Promoted = true;
                    PromotedCategory = Category4;

                    trigger OnAction()
                    begin
                        SetRange("Status Appl. Management", 3);
                    end;
                }
                action("<Action1113500019>")
                {
                    ApplicationArea = All;
                    Caption = 'Rejected Applications';
                    Enabled = GbPermissionEnabled;
                    Image = Reject;
                    Promoted = true;
                    PromotedCategory = Category4;

                    trigger OnAction()
                    begin
                        SetRange("Status Appl. Management", 2);
                    end;
                }
                action("Canceled Applications")
                {
                    ApplicationArea = All;
                    Caption = 'Canceled Applications';
                    Enabled = GbPermissionEnabled;
                    Image = Reject;
                    Promoted = true;
                    PromotedCategory = Category4;

                    trigger OnAction()
                    begin
                        SetRange("Status Appl. Management", 4);
                    end;
                }
            }
        }
    }

    trigger OnAfterGetCurrRecord()
    begin
        if "From Date" = 20010101D then begin
            CurrPage.MyMatrix.PAGE.SetDateFilter("Division No.", GrSetup."GE/Begin of Current Period");
        end else begin
            CurrPage.MyMatrix.PAGE.SetDateFilter("Division No.", "From Date");
        end;
    end;

    trigger OnDeleteRecord(): Boolean
    begin
        if GoPermissionType = GoPermissionType::read then begin
            Error(TgError999);
        end;
    end;

    trigger OnModifyRecord(): Boolean
    begin
        if GoPermissionType = GoPermissionType::read then begin
            Error(TgError999);
        end;
    end;

    trigger OnOpenPage()
    var
        LiProcNr: Integer;
        LiLineNo: Integer;
    begin
        GuStdServices.TvUserPermissionCheckPage(CurrPage.ObjectId(false), GoPermissionType);
        if GoPermissionType = GoPermissionType::read then begin
            CurrPage.Editable(false);
            GbPermissionEnabled := false;
        end else begin
            GbPermissionEnabled := true;
        end;

        GrSetup.Get('1');
        GrSetup2.Get('1');

        if GcDefEmplNo <> '' then begin
            GrEmployee.Reset;
            GrEmployee.SetRange(GrEmployee."No.", GcDefEmplNo);
            if GrEmployee.Find('-') then begin
                if GrEmployee."Soft-Term. Make Vac. Inactive" then begin
                    Error(TgError002);
                end;
            end else begin
                Error(TgError003);
            end;
        end else begin
            if UpperCase(UserId) <> '' then begin
                GrEmployee.Reset;
                GrEmployee.SetRange(GrEmployee."Employee User ID", UpperCase(UserId));
                if GrEmployee.Find('-') then begin
                    GcDefEmplNo := GrEmployee."No.";
                    if GrEmployee."Soft-Term. Make Vac. Inactive" then begin
                        Error(TgError002);
                    end;
                end else begin
                    Error(TgError001);
                end;
            end;
        end;
        if UpperCase(UserId) <> '' then begin
            GrUserLine.Reset;
            GrUserLine.SetRange(GrUserLine."User No.", UpperCase(UserId));
            if GrUserLine.Find('-') then begin
                GoLicenseType := GrUserLine."CC/Soft-Term. License Type";
            end;
        end;

        Reset;
        SetRange("Employee No.", GcDefEmplNo);
        SetRange("Clocking Type", 0);
        SetRange("Status Appl. Management", 5);
        if not Find('-') then begin
            if GrEmployee.Get(GcDefEmplNo) then begin
                if GoLicenseType = GoLicenseType::"Full User" then begin
                    LiProcNr := 1;
                    GrATAppl.Reset;
                    GrATAppl.SetCurrentKey(GrATAppl."Process No.");
                    if GrATAppl.FindLast then begin
                        LiProcNr := GrATAppl."Process No." + 1;
                    end;
                    LiLineNo := 10000;
                    GrATAppl.Reset;
                    GrATAppl.SetRange(GrATAppl."Employee No.", GrEmployee."No.");
                    GrATAppl.SetRange(GrATAppl."From Date", 20010101D);
                    GrATAppl.SetRange(GrATAppl."To Date", 20010101D);
                    if GrATAppl.FindLast then begin
                        LiLineNo := GrATAppl."Line No." + 10000;
                    end;
                    GrATAppl.Init;
                    GrATAppl."Employee No." := GrEmployee."No.";
                    GrATAppl."From Date" := 20010101D;
                    GrATAppl."To Date" := 20010101D;
                    GrATAppl."Line No." := LiLineNo;
                    GrATAppl."Process No." := LiProcNr;
                    GrATAppl.Insert;
                    GrATAppl."Division No." := GrEmployee."Division No.";
                    GrATAppl."Status Appl. Management" := GrATAppl."Status Appl. Management"::Info;
                    GrATAppl.Modify;
                end;
            end;
        end else begin
            if GrEmployee.Get(GcDefEmplNo) then begin
                if GoLicenseType = GoLicenseType::"Full User" then begin
                    "Division No." := GrEmployee."Division No.";
                    Modify;
                end;
            end;
        end;

        Reset;
        SetCurrentKey("Employee No.", "Status Appl. Management", "From Date", "To Date", "Line No.");
        FilterGroup(4);
        SetRange("Employee No.", GcDefEmplNo);
        SetRange("Clocking Type", 0);
        SetRange("Status Appl. Management", 1, 5);
        FilterGroup(0);

        GbTimeAccVisible := false;
        GrTimeAcc.Reset;
        GrTimeAcc.SetRange(GrTimeAcc."Time Account Workflow active", true);
        if GrTimeAcc.Find('-') then begin
            GbTimeAccVisible := true;
        end;

        GbMatrixVisible := not GrSetup2."GE/AT-Workflow wo. Matrix";

        SetRange("Status Appl. Management", 1);
        if not Find('-') then begin
            SetFilter("Status Appl. Management", '%1|%2', 1, 5);
        end;
    end;

    var
        TgError001: Label 'Incomplete User Setup!';
        TgError002: Label 'User-Access for this program not allowed';
        GfApplMake: Page "Create Absences Appl./T";
        GuStdServices: Codeunit "StandardServices/T";
        GuSoftTermServices: Codeunit "SoftTerminalServices/T";
        GrSetup: Record "TempVision Setup Vol.1/T";
        GrSetup2: Record "TempVision Setup Vol.2/T";
        GrUserLine: Record "User Line Vol.1/T";
        GrEmployee: Record "Employee/T";
        GrEmplFieldLine: Record "Employee Field Line/T";
        GrTimeAcc: Record "Time Account/T";
        GrATAppl: Record "Absent Time Application/T";
        TgError003: Label 'Invalid Employee No.!';
        TgError999: Label 'Modifying not allowed for this user';
        TgText001: Label 'Do you want to cancel this application?';
        TgText002: Label 'Only open applications can be cancelled';
        GoPermissionType: Option "read/write",read,blocked;
        GbPermissionEnabled: Boolean;
        GcDefEmplNo: Code[20];
        TgText007: Label 'You cannot cancel cancel-applications!';
        GoLicenseType: Option "Full User","Limited User";
        GbError: Boolean;
        GtError: Text[100];
        TgText100: Label 'Note: Processing of applications can take serveral minutes.';
        GbTimeAccVisible: Boolean;
        GbMatrixVisible: Boolean;

    [Scope('Internal')]
    procedure Def(PcDefEmplNo: Code[20])
    begin
        GcDefEmplNo := PcDefEmplNo;
    end;
}

