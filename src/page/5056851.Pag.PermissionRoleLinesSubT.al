page 5056851 "HISPermission Role Lines Sub/T"
{
    AutoSplitKey = true;
    Caption = 'Permission Role Lines Sub';
    DelayedInsert = true;
    PageType = ListPart;
    SourceTable = "Permission Role Line/T";

    layout
    {
        area(content)
        {
            repeater(Control1)
            {
                ShowCaption = false;
                field("Object Type"; "Object Type")
                {
                    ApplicationArea = All;
                    Caption = 'Object Type';

                    trigger OnLookup(var Text: Text): Boolean
                    begin
                        GrPermRoleLine.Reset;
                        GrPermRoleLine.SetRange(GrPermRoleLine."Permission Role No.", 'TEMPVISION DEFAULT');
                        Clear(GfPermRoleLineList);
                        GfPermRoleLineList.SetTableView(GrPermRoleLine);
                        GfPermRoleLineList.LookupMode(true);
                        if GfPermRoleLineList.RunModal = ACTION::LookupOK then begin
                            GfPermRoleLineList.GetRecord(GrPermRoleLine);
                            if (GrPermRoleLine."Permission Role No." = 'TEMPVISION DEFAULT') and (GrPermRoleLine."Object ID" > 0) then begin
                                if (GrPermRoleLine."Object Type" = GrPermRoleLine."Object Type"::Page) or (GrPermRoleLine."Object Type" = GrPermRoleLine."Object Type"::Report) then begin
                                    GrPermRoleLine1.Reset;
                                    GrPermRoleLine1.SetRange(GrPermRoleLine1."Permission Role No.", Rec."Permission Role No.");
                                    GrPermRoleLine1.SetRange(GrPermRoleLine1."Object Type", GrPermRoleLine."Object Type");
                                    GrPermRoleLine1.SetRange(GrPermRoleLine1."Object ID", GrPermRoleLine."Object ID");
                                    if not GrPermRoleLine1.Find('-') then begin
                                        Rec."Object Type" := GrPermRoleLine."Object Type";
                                        Rec."Object ID" := GrPermRoleLine."Object ID";
                                        Rec."Object Name" := GrPermRoleLine."Object Name";
                                        Rec."Object Caption" := GrPermRoleLine."Object Caption";
                                        Rec."Object Grouping" := GrPermRoleLine."Object Grouping";
                                        Rec."Object Grouping Proposal" := GrPermRoleLine."Object Grouping Proposal";
                                        Rec."Permission Type" := GrPermRoleLine."Permission Type";
                                        Rec.Source := GrPermRoleLine.Source;
                                        Rec."Object Grouping Old DEU" := GrPermRoleLine."Object Grouping Old DEU";
                                        Rec."Object Grouping Old ENU" := GrPermRoleLine."Object Grouping Old ENU";
                                    end else begin
                                        Message(TgError002);
                                    end;
                                end;
                            end;
                        end;
                    end;
                }
                field("Object ID"; "Object ID")
                {
                    ApplicationArea = All;
                    Caption = 'Object ID';

                    trigger OnValidate()
                    var
                        LtName: Text[250];
                        LtCaption: Text[250];
                    begin
                        if (Rec."Object Type" > 0) and (Rec."Object ID" > 0) then begin
                            GrPermRoleLine.Reset;
                            GrPermRoleLine.SetRange(GrPermRoleLine."Permission Role No.", Rec."Permission Role No.");
                            GrPermRoleLine.SetRange(GrPermRoleLine."Object Type", Rec."Object Type");
                            GrPermRoleLine.SetRange(GrPermRoleLine."Object ID", Rec."Object ID");
                            if GrPermRoleLine.Find('-') then begin
                                Rec."Object ID" := 0;
                                Rec."Object Name" := '';
                                Rec."Object Caption" := '';
                                Rec."Object Grouping" := '';
                                Rec."Permission Type" := 0;
                                Message(TgError002);
                                exit;
                            end;
                            GrObject.Reset;
                            GrObject.SetRange(GrObject.Type, Rec."Object Type");
                            GrObject.SetRange(GrObject.ID, "Object ID");
                            if GrObject.Find('-') then begin
                                Rec."Object Name" := GrObject.Name;
                                GrObject.CalcFields(GrObject.Caption);
                                Rec."Object Caption" := GrObject.Caption;
                            end else begin
                                Rec."Object ID" := 0;
                                Rec."Object Name" := '';
                                Rec."Object Caption" := '';
                                Rec."Object Grouping" := '';
                                Rec."Permission Type" := 0;
                                Message(TgError003);
                                exit;
                            end;
                        end;
                    end;
                }
                field("Object Name"; "Object Name")
                {
                    ApplicationArea = All;
                    Caption = 'Object Name';
                }
                field("Object Caption"; "Object Caption")
                {
                    ApplicationArea = All;
                    Caption = 'Object Caption';
                }
                field("Object Grouping"; "Object Grouping")
                {
                    ApplicationArea = All;
                    Caption = 'Object Grouping';
                    Style = StrongAccent;
                    StyleExpr = TRUE;

                    trigger OnValidate()
                    var
                        LbGroup: Boolean;
                    begin
                        if Rec."Permission Role No." = 'TEMPVISION DEFAULT' then begin
                            Error(TgError001);
                        end;

                        if (Rec."Object Grouping" <> '') and (xRec."Object Grouping" <> '') and (Rec."Object Grouping" <> xRec."Object Grouping") then begin
                            LbGroup := false;
                            if Confirm(TgText001, false) then begin
                                LbGroup := true;
                                GrPermRoleLine.Reset;
                                GrPermRoleLine.SetRange(GrPermRoleLine."Object Grouping", xRec."Object Grouping");
                                if GrPermRoleLine.Find('-') then begin
                                    repeat
                                        if (GrPermRoleLine."Permission Role No." <> Rec."Permission Role No.") or (GrPermRoleLine."Object Type" <> Rec."Object Type") or
                                           (GrPermRoleLine."Object ID" <> Rec."Object ID") then begin
                                            GrPermRoleLine."Object Grouping" := Rec."Object Grouping";
                                            GrPermRoleLine.Modify(true);
                                        end;
                                    until GrPermRoleLine.Next = 0;
                                end;
                            end;
                            if Confirm(TgText003, false) then begin
                                GrUserLine.Reset;
                                GrUserLine.SetRange(GrUserLine."Transfer from Permission Role", Rec."Permission Role No.");
                                if GrUserLine.Find('-') then begin
                                    repeat
                                        GrPermUserLine.Reset;
                                        GrPermUserLine.SetRange(GrPermUserLine."User No.", GrUserLine."User No.");
                                        GrPermUserLine.SetRange(GrPermUserLine."Object Type", Rec."Object Type");
                                        GrPermUserLine.SetRange(GrPermUserLine."Object ID", Rec."Object ID");
                                        if GrPermUserLine.Find('-') then begin
                                            GrPermUserLine."Object Grouping" := Rec."Object Grouping";
                                            GrPermUserLine.Modify(true);
                                        end;
                                        if LbGroup then begin
                                            GrPermUserLine.Reset;
                                            GrPermUserLine.SetRange(GrPermUserLine."User No.", GrUserLine."User No.");
                                            GrPermUserLine.SetRange(GrPermUserLine."Object Grouping", xRec."Object Grouping");
                                            if GrPermUserLine.Find('-') then begin
                                                repeat
                                                    GrPermUserLine."Object Grouping" := Rec."Object Grouping";
                                                    GrPermUserLine.Modify(true);
                                                until GrPermUserLine.Next = 0;
                                            end;
                                        end;
                                    until GrUserLine.Next = 0;
                                end;
                            end;
                        end;
                    end;
                }
                field("Permission Type"; "Permission Type")
                {
                    ApplicationArea = All;
                    Caption = 'Permission Type';
                    Style = StrongAccent;
                    StyleExpr = TRUE;

                    trigger OnValidate()
                    var
                        LbGroup: Boolean;
                    begin
                        if Rec."Permission Role No." = 'TEMPVISION DEFAULT' then begin
                            Error(TgError001);
                        end;

                        LbGroup := false;
                        if Confirm(TgText002, false) then begin
                            LbGroup := true;
                            GrPermRoleLine.Reset;
                            GrPermRoleLine.SetRange(GrPermRoleLine."Permission Role No.", Rec."Permission Role No.");
                            GrPermRoleLine.SetRange(GrPermRoleLine."Object Grouping", Rec."Object Grouping");
                            if GrPermRoleLine.Find('-') then begin
                                repeat
                                    if (GrPermRoleLine."Object Type" <> Rec."Object Type") or (GrPermRoleLine."Object ID" <> Rec."Object ID") then begin
                                        GrPermRoleLine."Permission Type" := Rec."Permission Type";
                                        GrPermRoleLine.Modify(true);
                                    end;
                                until GrPermRoleLine.Next = 0;
                            end;
                        end;
                        if Confirm(TgText003, false) then begin
                            GrUserLine.Reset;
                            GrUserLine.SetRange(GrUserLine."Transfer from Permission Role", Rec."Permission Role No.");
                            if GrUserLine.Find('-') then begin
                                repeat
                                    GrPermUserLine.Reset;
                                    GrPermUserLine.SetRange(GrPermUserLine."User No.", GrUserLine."User No.");
                                    GrPermUserLine.SetRange(GrPermUserLine."Object Type", Rec."Object Type");
                                    GrPermUserLine.SetRange(GrPermUserLine."Object ID", Rec."Object ID");
                                    if GrPermUserLine.Find('-') then begin
                                        GrPermUserLine."Permission Type" := Rec."Permission Type";
                                        GrPermUserLine.Modify(true);
                                    end;
                                    if LbGroup then begin
                                        GrPermUserLine.Reset;
                                        GrPermUserLine.SetRange(GrPermUserLine."User No.", GrUserLine."User No.");
                                        GrPermUserLine.SetRange(GrPermUserLine."Object Grouping", xRec."Object Grouping");
                                        if GrPermUserLine.Find('-') then begin
                                            repeat
                                                GrPermUserLine."Permission Type" := Rec."Permission Type";
                                                GrPermUserLine.Modify(true);
                                            until GrPermUserLine.Next = 0;
                                        end;
                                    end;
                                until GrUserLine.Next = 0;
                            end;
                        end;
                    end;
                }
                field(Source; Source)
                {
                    ApplicationArea = All;
                    Caption = 'Source';
                    Style = Unfavorable;
                    StyleExpr = TRUE;
                }
                field("Object Grouping Proposal"; "Object Grouping Proposal")
                {
                    ApplicationArea = All;
                    Caption = 'Object Grouping Proposal';
                }
                field("Object Grouping Old DEU"; "Object Grouping Old DEU")
                {
                    ApplicationArea = All;
                    Caption = 'Object Grouping Old DEU';
                }
                field("Object Grouping Old ENU"; "Object Grouping Old ENU")
                {
                    ApplicationArea = All;
                    Caption = 'Object Grouping Old ENU';
                }
                field("Ignore Access only TV-User"; "Ignore Access only TV-User")
                {
                    ApplicationArea = All;
                    Caption = 'Ignore Access only TV-User';
                }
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
                action("<Action1000000021>")
                {
                    ApplicationArea = All;
                    Caption = 'Transfer single line to all Permission Roles';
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
                            TransferLineToPermissionUserLine;
                        end;
                    end;
                }
            }
        }
    }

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
    begin
        GuStdServices.TvUserPermissionCheckPage(CurrPage.ObjectId(false), GoPermissionType);
        if GoPermissionType = GoPermissionType::read then begin
            CurrPage.Editable(false);
            GbPermissionEnabled := false;
        end else begin
            GbPermissionEnabled := true;
        end;

        Rec.SetCurrentKey("Object Grouping", "Object Type", "Object ID");
    end;

    var
        GfPermRoleLineList: Page "Permission Role Lines List/T";
        GuStdServices: Codeunit "StandardServices/T";
        GuToolServices: Codeunit "ToolServices/TM";
        GrObject: Record "Object";
        GrUserLine: Record "User Line Vol.1/T";
        GrUserLineTM: Record "UserLine/TM";
        GrPermRole: Record "Permission Role/T";
        GrPermRoleLine: Record "Permission Role Line/T";
        TgText001: Label 'Do you want to change all roles of this grouping too?';
        TgText002: Label 'Do you want to change all types of this grouping too?';
        TgText003: Label 'Do you want to change all user-related permission lines too?';
        TgText004: Label 'Do you want to transfer this line to all individual permission lines?';
        TgError001: Label 'This permission role cannot be modified';
        TgError002: Label 'Record already existing';
        GrPermRoleLine1: Record "Permission Role Line/T";
        GrPermUserLine: Record "Permission User Line/T";
        GrPermUserLine1: Record "Permission User Line/T";
        GoPermissionType: Option "read/write",read,blocked;
        GbPermissionEnabled: Boolean;
        TgError003: Label 'Record not existing';
        TgError999: Label 'Modifying not allowed for this user';

    [Scope('Internal')]
    procedure TransferLineToPermissionUserLine()
    var
        LiLineNumber: Integer;
        LcUserID: Code[50];
    begin
        GrUserLine.Reset;
        if GrUserLine.Find('-') then begin
            repeat
                GrPermUserLine.Reset;
                GrPermUserLine.SetRange(GrPermUserLine."User No.", GrUserLine."User No.");
                GrPermUserLine.SetRange(GrPermUserLine."Object Type", Rec."Object Type");
                GrPermUserLine.SetRange(GrPermUserLine."Object ID", Rec."Object ID");
                if GrPermUserLine.Find('-') then begin
                    repeat
                        GrPermUserLine."Permission Type" := Rec."Permission Type";
                        GrPermUserLine.Modify;
                    until GrPermUserLine.Next = 0;
                end else begin
                    GrPermUserLine1.Reset;
                    GrPermUserLine1.SetRange(GrPermUserLine1."User No.", GrUserLine."User No.");
                    if GrPermUserLine1.FindLast then begin
                        LiLineNumber := GrPermUserLine1."Line No." + 10000;
                    end else begin
                        LiLineNumber := 10000;
                    end;
                    GrPermUserLine1.Init;
                    GrPermUserLine1."User No." := GrUserLine."User No.";
                    GrPermUserLine1."Line No." := LiLineNumber;
                    GrPermUserLine1.Insert(true);
                end;
                GrPermUserLine1."Object Type" := Rec."Object Type";
                GrPermUserLine1."Object ID" := Rec."Object ID";
                GrPermUserLine1."Object Name" := Rec."Object Name";
                GrPermUserLine1."Object Caption" := Rec."Object Caption";
                GrPermUserLine1."Object Grouping" := Rec."Object Grouping";
                GrPermUserLine1."Object Grouping Proposal" := Rec."Object Grouping Proposal";
                GrPermUserLine1."Permission Type" := Rec."Permission Type";
                GrPermUserLine1.Source := Rec.Source;
                GrPermUserLine1."Object Grouping Old DEU" := Rec."Object Grouping Old DEU";
                GrPermUserLine1."Object Grouping Old ENU" := Rec."Object Grouping Old ENU";
                GrPermUserLine1.Modify(true);
            until GrUserLine.Next = 0;
        end;
    end;
}

