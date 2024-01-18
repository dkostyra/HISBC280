page 5056857 "HISEmployee Field Card/T"
{
    Caption = 'Employee Field Card';
    PageType = Card;
    SourceTable = "Employee Field/T";

    layout
    {
        area(content)
        {
            group(General)
            {
                Caption = 'General';
                field("No."; "No.")
                {
                    ApplicationArea = All;
                    Caption = 'No.';
                }
                field(Description; Description)
                {
                    ApplicationArea = All;
                    Caption = 'Description';

                    trigger OnValidate()
                    begin
                        if "Description 2" = '' then begin
                            if (StrLen(Description) > 0) and (StrLen(Description) <= 10) then begin
                                "Description 2" := PadStr(Description, StrLen(Description));
                            end else begin
                                "Description 2" := PadStr(Description, 10);
                            end;
                        end;
                    end;
                }
                field("Description 2"; "Description 2")
                {
                    ApplicationArea = All;
                    Caption = 'Description 2';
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
        }
    }

    actions
    {
        area(processing)
        {
            group("<Action1113500001>")
            {
                Caption = 'F&unctions';
                action("<Action21>")
                {
                    ApplicationArea = All;
                    Caption = '&Copy to';
                    Enabled = GbPermissionEnabled;
                    Image = CreateInteraction;
                    Promoted = true;
                    PromotedCategory = Process;
                    ShortCutKey = 'Ctrl+K';

                    trigger OnAction()
                    begin
                        if Rec."No." <> '' then begin
                            Clear(GfCopyTo);
                            if GfCopyTo.RunModal = ACTION::OK then begin
                                if GfCopyTo.CopyBack <> '' then begin
                                    if GrEmplField1.Get(GfCopyTo.CopyBack) then begin
                                        Error(TgText001);
                                    end else begin
                                        GrEmplField1.Copy(Rec);
                                        GrEmplField1."No." := GfCopyTo.CopyBack;
                                        GrEmplField1.Insert;
                                        Rec.Reset;
                                        Rec.SetRange(Rec."No.", GfCopyTo.CopyBack);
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
    end;

    var
        GfCopyTo: Page "Copy to/T";
        GuStdServices: Codeunit "StandardServices/T";
        GrEmplField1: Record "Employee Field/T";
        GoPermissionType: Option "read/write",read,blocked;
        GbPermissionEnabled: Boolean;
        TgText001: Label 'Copying not successful - number already exists.';
        TgError999: Label 'Modifying not allowed for this user';
}

