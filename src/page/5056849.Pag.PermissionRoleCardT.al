page 5056849 "HISPermission Role Card/T"
{
    Caption = 'Permission Role Card';
    PageType = Card;
    SourceTable = "Permission Role/T";

    layout
    {
        area(content)
        {
            group(General)
            {
                Caption = 'General';
                field("Permission Role No."; "Permission Role No.")
                {
                    ApplicationArea = All;
                    Caption = 'Permission Role No.';
                }
                field(Description; Description)
                {
                    ApplicationArea = All;
                    Caption = 'Description';

                    trigger OnValidate()
                    begin
                        if Rec.Description2 = '' then begin
                            if (StrLen(Rec.Description) > 0) and (StrLen(Rec.Description) <= 30) then begin
                                Rec.Description2 := PadStr(Rec.Description, StrLen(Rec.Description));
                            end else begin
                                Rec.Description2 := PadStr(Rec.Description, 30);
                            end;
                        end;
                    end;
                }
                field(Description2; Description2)
                {
                    ApplicationArea = All;
                    Caption = 'Description2';
                }
            }
            group(Parameter)
            {
                Caption = 'Parameter';
                field(RecordDateModify; RecordDateModify)
                {
                    ApplicationArea = All;
                    Caption = 'Record Date Modify';
                }
                field(RecordTimeModify; RecordTimeModify)
                {
                    ApplicationArea = All;
                    Caption = 'Record Time Modify';
                }
                field(RecordUserNoModify; RecordUserNoModify)
                {
                    ApplicationArea = All;
                    Caption = 'Record UserNo Modify';
                }
            }
            part(Control9; "Permission Role Lines Sub/T")
            {
                ApplicationArea = All;
                SubPageLink = "Permission Role No." = FIELD ("Permission Role No.");
            }
        }
    }

    actions
    {
        area(processing)
        {
            group("F&unctions")
            {
                Caption = 'F&unctions';
                action("<Action6851>")
                {
                    ApplicationArea = All;
                    Caption = 'Pages read/write';
                    Enabled = GbPermissionEnabled;
                    Image = Approve;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;

                    trigger OnAction()
                    begin
                        if "Permission Role No." = 'TEMPVISION DEFAULT' then begin
                            Error(TgError001);
                        end;

                        GoPermission := GoPermission::"read/write";
                        PermissionChangePage;
                    end;
                }
                action("<Action6852>")
                {
                    ApplicationArea = All;
                    Caption = 'Pages read';
                    Enabled = GbPermissionEnabled;
                    Image = Confirm;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;

                    trigger OnAction()
                    begin
                        if "Permission Role No." = 'TEMPVISION DEFAULT' then begin
                            Error(TgError001);
                        end;

                        GoPermission := GoPermission::read;
                        PermissionChangePage;
                    end;
                }
                action("<Action6853>")
                {
                    ApplicationArea = All;
                    Caption = 'Pages blocked';
                    Enabled = GbPermissionEnabled;
                    Image = Reject;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;

                    trigger OnAction()
                    begin
                        if "Permission Role No." = 'TEMPVISION DEFAULT' then begin
                            Error(TgError001);
                        end;

                        GoPermission := GoPermission::blocked;
                        PermissionChangePage;
                    end;
                }
                action("<Action6854>")
                {
                    ApplicationArea = All;
                    Caption = 'Reports read/write';
                    Enabled = GbPermissionEnabled;
                    Image = Approve;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;

                    trigger OnAction()
                    begin
                        if "Permission Role No." = 'TEMPVISION DEFAULT' then begin
                            Error(TgError001);
                        end;

                        GoPermission := GoPermission::"read/write";
                        PermissionChangeReport;
                    end;
                }
                action("<Action6865>")
                {
                    ApplicationArea = All;
                    Caption = 'Reports blocked';
                    Enabled = GbPermissionEnabled;
                    Image = Reject;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;

                    trigger OnAction()
                    begin
                        if "Permission Role No." = 'TEMPVISION DEFAULT' then begin
                            Error(TgError001);
                        end;

                        GoPermission := GoPermission::blocked;
                        PermissionChangeReport;
                    end;
                }
                action("<Action6866>")
                {
                    ApplicationArea = All;
                    Caption = 'Reset Grouping';
                    Enabled = GbPermissionEnabled;
                    Image = Default;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;

                    trigger OnAction()
                    begin
                        if "Permission Role No." = 'TEMPVISION DEFAULT' then begin
                            Error(TgError001);
                        end;

                        PermissionDefault;
                    end;
                }
                action("<Action6867>")
                {
                    ApplicationArea = All;
                    Caption = 'Synchronization User';
                    Enabled = GbPermissionEnabled;
                    Image = CreateInteraction;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;

                    trigger OnAction()
                    begin
                        if "Permission Role No." = 'TEMPVISION DEFAULT' then begin
                            Error(TgError001);
                        end;

                        if Confirm(TgText004, false) then begin
                            PermissionSyncToUser;
                        end;
                    end;
                }
                action("<Action6868>")
                {
                    ApplicationArea = All;
                    Caption = 'Transfer to Permission Role';
                    Enabled = GbPermissionEnabled;
                    Image = CreateInteraction;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;

                    trigger OnAction()
                    begin
                        if "Permission Role No." = 'TEMPVISION DEFAULT' then begin
                            Error(TgError001);
                        end;

                        if Confirm(TgText005, false) then begin
                            TransferToPermissionRole;
                        end;
                    end;
                }
                action("&Copy to")
                {
                    ApplicationArea = All;
                    Caption = '&Copy to';
                    Enabled = GbPermissionEnabled;
                    Image = CreateInteraction;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;
                    ShortCutKey = 'Ctrl+K';

                    trigger OnAction()
                    begin
                        if Rec."Permission Role No." <> '' then begin
                            Clear(GfCopyTo);
                            if GfCopyTo.RunModal = ACTION::OK then begin
                                if GfCopyTo.CopyBack <> '' then begin
                                    if GrPermRole.Get(GfCopyTo.CopyBack) then begin
                                        Error(TgText002);
                                    end else begin
                                        GrPermRole.Copy(Rec);
                                        GrPermRole."Permission Role No." := GfCopyTo.CopyBack;
                                        GrPermRole.Insert;
                                        GrPermRoleLine.Reset;
                                        GrPermRoleLine.SetRange(GrPermRoleLine."Permission Role No.", Rec."Permission Role No.");
                                        if GrPermRoleLine.Find('-') then begin
                                            repeat
                                                GrPermRoleLine1.Copy(GrPermRoleLine);
                                                GrPermRoleLine1."Permission Role No." := GfCopyTo.CopyBack;
                                                GrPermRoleLine1.Insert;
                                            until GrPermRoleLine.Next = 0;
                                        end;
                                        Rec.Reset;
                                        Rec.SetRange(Rec."Permission Role No.", GfCopyTo.CopyBack);
                                        if Rec.Find('-') then;
                                    end;
                                end;
                            end;
                        end;
                    end;
                }
            }
        }
    }

    trigger OnClosePage()
    begin
        GrVarRec.Reset;
        if GrVarRec.Find('-') then begin
            GrVarRec.DeleteAll;
        end;
    end;

    trigger OnDeleteRecord(): Boolean
    begin
        if "Permission Role No." = 'TEMPVISION DEFAULT' then begin
            Error(TgError001);
        end;

        if GoPermissionType = GoPermissionType::read then begin
            Error(TgError999);
        end;
    end;

    trigger OnModifyRecord(): Boolean
    begin
        if "Permission Role No." = 'TEMPVISION DEFAULT' then begin
            Error(TgError001);
        end;

        if GoPermissionType = GoPermissionType::read then begin
            Error(TgError999);
        end;
    end;

    trigger OnOpenPage()
    begin
        GuStdServices.TvUserPermissionCheckPage(CurrPage.ObjectId(false), GoPermissionType);
        if GoPermissionType = GoPermissionType::read then begin
            CurrPage.Editable(false);
            GbPermissionEnabled := false;
        end else begin
            GbPermissionEnabled := true;
        end;
    end;

    var
        GfDiagAnal: Page "Check/Analysis/T";
        GfCopyTo: Page "Copy to/T";
        GuStdServices: Codeunit "StandardServices/T";
        GuToolServices: Codeunit "ToolServices/TM";
        GrUserLine: Record "User Line Vol.1/T";
        GrUserLineTM: Record "UserLine/TM";
        GrPermUserLine: Record "Permission User Line/T";
        GrPermRole: Record "Permission Role/T";
        GrPermRoleLine: Record "Permission Role Line/T";
        GrPermRoleLine1: Record "Permission Role Line/T";
        GrVarRec: Record "Variable Structure Form/T";
        GoPermissionType: Option "read/write",read,blocked;
        GbPermissionEnabled: Boolean;
        GcUserID: Code[50];
        GiRecCount: Integer;
        TgText001: Label 'No records found in function <Diagnostics>';
        TgText002: Label 'Copying not successful - number already exists.';
        GoPermission: Option "read/write",read,blocked;
        TgText003: Label 'Do you want to change all user-related permission lines too?';
        TgText004: Label 'Do you want to synchronize all user-related permission lines? ATTENTION! All user-related permission lines will be overwritten!';
        TgText005: Label 'Do you want to create general permission roles from the individual permission lines?';
        TgError001: Label 'This permission role cannot be modified';
        TgError999: Label 'Modifying not allowed for this user';

    [Scope('Internal')]
    procedure PermissionChangePage()
    begin
        GrPermRoleLine.Reset;
        GrPermRoleLine.SetRange(GrPermRoleLine."Permission Role No.", Rec."Permission Role No.");
        GrPermRoleLine.SetRange(GrPermRoleLine."Object Type", GrPermRoleLine."Object Type"::Page);
        if GrPermRoleLine.Find('-') then begin
            repeat
                GrPermRoleLine."Permission Type" := GoPermission;
                GrPermRoleLine.Modify(true);
            until GrPermRoleLine.Next = 0;
        end;
        PermissionTransferToUser;
    end;

    [Scope('Internal')]
    procedure PermissionChangeReport()
    begin
        GrPermRoleLine.Reset;
        GrPermRoleLine.SetRange(GrPermRoleLine."Permission Role No.", Rec."Permission Role No.");
        GrPermRoleLine.SetRange(GrPermRoleLine."Object Type", GrPermRoleLine."Object Type"::Report);
        if GrPermRoleLine.Find('-') then begin
            repeat
                GrPermRoleLine."Permission Type" := GoPermission;
                GrPermRoleLine.Modify(true);
            until GrPermRoleLine.Next = 0;
        end;
        PermissionTransferToUser;
    end;

    [Scope('Internal')]
    procedure PermissionDefault()
    begin
        GrPermRoleLine.Reset;
        GrPermRoleLine.SetRange(GrPermRoleLine."Permission Role No.", Rec."Permission Role No.");
        if GrPermRoleLine.Find('-') then begin
            repeat
                GrPermRoleLine."Object Grouping" := GrPermRoleLine."Object Grouping Proposal";
                GrPermRoleLine.Modify(true);
            until GrPermRoleLine.Next = 0;
        end;
    end;

    [Scope('Internal')]
    procedure PermissionTransferToUser()
    begin
        if Confirm(TgText003, false) then begin
            GrUserLine.Reset;
            GrUserLine.SetRange(GrUserLine."Transfer from Permission Role", Rec."Permission Role No.");
            if GrUserLine.Find('-') then begin
                repeat
                    GrPermUserLine.Reset;
                    GrPermUserLine.SetRange(GrPermUserLine."User No.", GrUserLine."User No.");
                    if GrPermUserLine.Find('-') then begin
                        repeat
                            GrPermUserLine."Permission Type" := GoPermission;
                            GrPermUserLine.Modify(true);
                        until GrPermUserLine.Next = 0;
                    end;
                until GrUserLine.Next = 0;
            end;
        end;
    end;

    [Scope('Internal')]
    procedure PermissionSyncToUser()
    var
        LiLineNumber: Integer;
    begin
        GrUserLine.Reset;
        GrUserLine.SetRange(GrUserLine."Transfer from Permission Role", Rec."Permission Role No.");
        if GrUserLine.Find('-') then begin
            repeat
                GrPermUserLine.Reset;
                GrPermUserLine.SetRange(GrPermUserLine."User No.", GrUserLine."User No.");
                if GrPermUserLine.Find('-') then begin
                    GrPermUserLine.DeleteAll;
                end;

                GrPermRoleLine.Reset;
                GrPermRoleLine.SetRange(GrPermRoleLine."Permission Role No.", Rec."Permission Role No.");
                if GrPermRoleLine.Find('-') then begin
                    repeat
                        GrPermUserLine.Reset;
                        GrPermUserLine.SetRange(GrPermUserLine."User No.", GrUserLine."User No.");
                        GrPermUserLine.SetRange(GrPermUserLine."Object Type", GrPermRoleLine."Object Type");
                        GrPermUserLine.SetRange(GrPermUserLine."Object ID", GrPermRoleLine."Object ID");
                        if not GrPermUserLine.Find('-') then begin
                            GrPermUserLine.Reset;
                            GrPermUserLine.SetRange(GrPermUserLine."User No.", GrUserLine."User No.");
                            if GrPermUserLine.FindLast then begin
                                LiLineNumber := GrPermUserLine."Line No." + 10000;
                            end else begin
                                LiLineNumber := 10000;
                            end;
                            GrPermUserLine.Init;
                            GrPermUserLine."User No." := GrUserLine."User No.";
                            GrPermUserLine."Line No." := LiLineNumber;
                            GrPermUserLine.Insert(true);
                        end;
                        GrPermUserLine."Object Type" := GrPermRoleLine."Object Type";
                        GrPermUserLine."Object ID" := GrPermRoleLine."Object ID";
                        GrPermUserLine."Object Name" := GrPermRoleLine."Object Name";
                        GrPermUserLine."Object Caption" := GrPermRoleLine."Object Caption";
                        GrPermUserLine."Object Grouping" := GrPermRoleLine."Object Grouping";
                        GrPermUserLine."Object Grouping Proposal" := GrPermRoleLine."Object Grouping Proposal";
                        GrPermUserLine."Permission Type" := GrPermRoleLine."Permission Type";
                        GrPermUserLine.Source := GrPermRoleLine.Source;
                        GrPermUserLine."Object Grouping Old DEU" := GrPermRoleLine."Object Grouping Old DEU";
                        GrPermUserLine."Object Grouping Old ENU" := GrPermRoleLine."Object Grouping Old ENU";
                        GrPermUserLine.Modify(true);
                    until GrPermRoleLine.Next = 0;
                end;
            until GrUserLine.Next = 0;
        end;
    end;

    [Scope('Internal')]
    procedure TransferToPermissionRole()
    var
        LiLineNumber: Integer;
        LcUserID: Code[50];
    begin
        GrUserLine.Reset;
        GrUserLine.SetFilter(GrUserLine."Transfer from Permission Role", '=%1', '');
        if GrUserLine.Find('-') then begin
            repeat
                GrPermUserLine.Reset;
                GrPermUserLine.SetRange(GrPermUserLine."User No.", GrUserLine."User No.");
                if GrPermUserLine.Find('-') then begin

                    LcUserID := GrUserLine."User No.";
                    GuToolServices.MakeKeyPermissionRole(LcUserID);

                    if LcUserID <> '' then begin
                        GrPermRole.Reset;
                        GrPermRole.SetRange(GrPermRole."Permission Role No.", LcUserID);
                        if not GrPermRole.Find('-') then begin
                            GrPermRole.Init;
                            GrPermRole."Permission Role No." := LcUserID;
                            GrPermRole.Insert(true);
                            GrPermRole.Description := LcUserID;
                            GrPermRole.Description2 := LcUserID;
                            GrPermRole.Modify(true);

                            GrPermUserLine.Reset;
                            GrPermUserLine.SetRange(GrPermUserLine."User No.", GrUserLine."User No.");
                            if GrPermUserLine.Find('-') then begin
                                repeat
                                    GrPermRoleLine.Reset;
                                    GrPermRoleLine.SetRange(GrPermRoleLine."Permission Role No.", LcUserID);
                                    GrPermRoleLine.SetRange(GrPermRoleLine."Line No.", GrPermUserLine."Line No.");
                                    if not GrPermRoleLine.Find('-') then begin
                                        GrPermRoleLine.Init;
                                        GrPermRoleLine."Permission Role No." := LcUserID;
                                        GrPermRoleLine."Line No." := GrPermUserLine."Line No.";
                                        GrPermRoleLine.Insert(true);
                                        GrPermRoleLine."Object Type" := GrPermUserLine."Object Type";
                                        GrPermRoleLine."Object ID" := GrPermUserLine."Object ID";
                                        GrPermRoleLine."Object Name" := GrPermUserLine."Object Name";
                                        GrPermRoleLine."Object Caption" := GrPermUserLine."Object Caption";
                                        GrPermRoleLine."Object Grouping" := GrPermUserLine."Object Grouping";
                                        GrPermRoleLine."Object Grouping Proposal" := GrPermUserLine."Object Grouping Proposal";
                                        GrPermRoleLine."Permission Type" := GrPermUserLine."Permission Type";
                                        GrPermRoleLine.Source := GrPermUserLine.Source;
                                        GrPermRoleLine."Object Grouping Old DEU" := GrPermUserLine."Object Grouping Old DEU";
                                        GrPermRoleLine."Object Grouping Old ENU" := GrPermUserLine."Object Grouping Old ENU";
                                        GrPermRoleLine.Modify(true);
                                    end;
                                until GrPermUserLine.Next = 0;
                            end;
                        end;
                        GrUserLine."Transfer from Permission Role" := LcUserID;
                        GrUserLine.Modify;
                    end;
                end;
            until GrUserLine.Next = 0;
        end;
    end;
}

