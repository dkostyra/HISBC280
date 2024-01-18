page 5056852 "HISPermission User Lines Sub/T"
{
    AutoSplitKey = true;
    Caption = 'Permission User Lines Sub';
    DelayedInsert = true;
    PageType = List;
    SourceTable = "Permission User Line/T";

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
                                    GrPermUserLine.Reset;
                                    GrPermUserLine.SetRange(GrPermUserLine."Object Type", GrPermRoleLine."Object Type");
                                    GrPermUserLine.SetRange(GrPermUserLine."Object ID", GrPermRoleLine."Object ID");
                                    if not GrPermUserLine.Find('-') then begin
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
                                        Message(TgError001);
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
                    begin
                        if (Rec."Object Grouping" <> '') and (xRec."Object Grouping" <> '') and (Rec."Object Grouping" <> xRec."Object Grouping") then begin
                            if Confirm(TgText001, false) then begin
                                GrPermUserLine.Reset;
                                GrPermUserLine.SetRange(GrPermUserLine."Object Grouping", xRec."Object Grouping");
                                if GrPermUserLine.Find('-') then begin
                                    repeat
                                        if (GrPermUserLine."User No." <> Rec."User No.") or (GrPermUserLine."Object Type" <> Rec."Object Type") or
                                           (GrPermUserLine."Object ID" <> Rec."Object ID") then begin
                                            GrPermUserLine."Object Grouping" := Rec."Object Grouping";
                                            GrPermUserLine.Modify(true);
                                        end;
                                    until GrPermUserLine.Next = 0;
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
                    begin
                        if Confirm(TgText002, false) then begin
                            GrPermUserLine.Reset;
                            GrPermUserLine.SetRange(GrPermUserLine."User No.", Rec."User No.");
                            GrPermUserLine.SetRange(GrPermUserLine."Object Grouping", Rec."Object Grouping");
                            if GrPermUserLine.Find('-') then begin
                                repeat
                                    if (GrPermUserLine."Object Type" <> Rec."Object Type") or (GrPermUserLine."Object ID" <> Rec."Object ID") then begin
                                        GrPermUserLine."Permission Type" := Rec."Permission Type";
                                        GrPermUserLine.Modify(true);
                                    end;
                                until GrPermUserLine.Next = 0;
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
            }
        }
    }

    actions
    {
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

        if GcUserNo <> '' then begin
            Rec.Reset;
            FilterGroup(4);
            Rec.SetRange("User No.", GcUserNo);
            FilterGroup(0);
        end;

        Rec.SetCurrentKey("Object Grouping", "Object Type", "Object ID");
    end;

    var
        GfPermRoleLineList: Page "Permission Role Lines List/T";
        GuStdServices: Codeunit "StandardServices/T";
        GrObject: Record "Object";
        GrPermRoleLine: Record "Permission Role Line/T";
        GrPermUserLine: Record "Permission User Line/T";
        TgText001: Label 'Do you want to change all roles of this grouping too?';
        TgText002: Label 'Do you want to change all types of this grouping too?';
        GoPermissionType: Option "read/write",read,blocked;
        GbPermissionEnabled: Boolean;
        GcUserNo: Code[50];
        TgError001: Label 'Record already existing';
        TgError002: Label 'Record not existing';
        TgError999: Label 'Modifying not allowed for this user';

    [Scope('Internal')]
    procedure Def(PcUserNo: Code[50])
    begin
        GcUserNo := PcUserNo;
    end;
}

