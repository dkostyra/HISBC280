page 5056853 "Permission Role Lines List/T"
{
    Caption = 'Permission Role Lines List';
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = true;
    PageType = List;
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
                }
                field("Permission Type"; "Permission Type")
                {
                    ApplicationArea = All;
                    Caption = 'Permission Type';
                    Style = StrongAccent;
                    StyleExpr = TRUE;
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

        Rec.SetCurrentKey("Object Grouping", "Object Type", "Object ID");
    end;

    var
        GuStdServices: Codeunit "StandardServices/T";
        GoPermissionType: Option "read/write",read,blocked;
        GbPermissionEnabled: Boolean;
        TgError999: Label 'Modifying not allowed for this user';
}

