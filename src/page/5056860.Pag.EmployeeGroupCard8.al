page 5056860 "HISEmployee Group Card/8"
{
    Caption = 'Employee Group Card';
    PageType = Card;
    SourceTable = "Employee Group/8";

    layout
    {
        area(content)
        {
            group(Control1113500076)
            {
                ShowCaption = false;
                field("Employee Group No."; "Employee Group No.")
                {
                    ApplicationArea = All;
                    Caption = 'Employee Group No.';
                }
                field(Description; Description)
                {
                    ApplicationArea = All;
                    Caption = 'Description';

                    trigger OnValidate()
                    begin
                        if Rec."Description 2" = '' then begin
                            if (StrLen(Rec.Description) > 0) and (StrLen(Rec.Description) <= 30) then begin
                                Rec."Description 2" := PadStr(Rec.Description, StrLen(Rec.Description));
                            end else begin
                                Rec."Description 2" := PadStr(Rec.Description, 30);
                            end;
                        end;
                    end;
                }
                field("Description 2"; "Description 2")
                {
                    ApplicationArea = All;
                    Caption = 'Description2';
                }
                field("Level Passed No. Optional"; "Level Passed No. Optional")
                {
                    ApplicationArea = All;
                    Caption = 'Level Passed No. Optional';
                }
                field("Level Passed No. Mandantory"; "Level Passed No. Mandantory")
                {
                    ApplicationArea = All;
                    Caption = 'Level Passed No. Mandantory';
                }
                field("Timeout Management active"; "Timeout Management active")
                {
                    ApplicationArea = All;
                    Caption = 'Timeout Management active';
                }
                field("Timeout Number Working Days"; "Timeout Number Working Days")
                {
                    ApplicationArea = All;
                    Caption = 'Timeout Number Working Days';
                }
                field("Timeout Number Calender Days"; "Timeout Number Calender Days")
                {
                    ApplicationArea = All;
                    Caption = 'Timeout Number Calender Days';
                }
                field("Timeout Time Ending Time"; "Timeout Time Ending Time")
                {
                    ApplicationArea = All;
                    Caption = 'Timeout Time Ending Time';
                }
                field("Timeout Result"; "Timeout Result")
                {
                    ApplicationArea = All;
                    Caption = 'Timeout Result';
                }
                field("Escalation Method"; "Escalation Method")
                {
                    ApplicationArea = All;
                    Caption = 'Escalation Method';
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
            part("<EmployeeGroupSub/TM>"; "Employee Group Sub/8")
            {
                ApplicationArea = All;
                SubPageLink = "Employee Group No." = FIELD ("Employee Group No.");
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
                action("<Action20>")
                {
                    ApplicationArea = All;
                    Caption = '&Diagnostics';
                    Enabled = GbPermissionEnabled;
                    Image = View;
                    Promoted = true;
                    PromotedCategory = Process;
                    ShortCutKey = 'Ctrl+D';

                    trigger OnAction()
                    begin
                        GiRecordCounter := 0;
                        GcUserID := UpperCase(UserId);
                        if GcUserID = '' then
                            GcUserID := '4711';

                        GrVarRec.Reset;
                        if GrVarRec.Find('-') then begin
                            GrVarRec.DeleteAll;
                        end;

                        if GrVarRec.Find('-') then begin
                            Clear(GfCheckAnal);
                            GfCheckAnal.Def(5056320);
                            GfCheckAnal.Run;
                        end else begin
                            Message(TgText001);
                        end;
                    end;
                }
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
                        if Rec."Employee Group No." <> '' then begin
                            Clear(GfCopyTo);
                            if GfCopyTo.RunModal = ACTION::OK then begin
                                if GfCopyTo.CopyBack <> '' then begin
                                    if GrEmplGroup1.Get(GfCopyTo.CopyBack) then begin
                                        Error(TgText002);
                                    end else begin
                                        GrEmplGroup1.Copy(Rec);
                                        GrEmplGroup1.EmployeeGroupNo := GfCopyTo.CopyBack;
                                        GrEmplGroup1.Insert;
                                        GrEmplGroupLine.Reset;
                                        GrEmplGroupLine.SetRange(GrEmplGroupLine.EmployeeGroupNo, Rec."Employee Group No.");
                                        if GrEmplGroupLine.Find('-') then begin
                                            repeat
                                                GrEmplGroupLine1.Copy(GrEmplGroupLine);
                                                GrEmplGroupLine1.EmployeeGroupNo := GfCopyTo.CopyBack;
                                                GrEmplGroupLine1.Insert;
                                            until GrEmplGroupLine.Next = 0;
                                        end;
                                        Rec.Reset;
                                        Rec.SetRange(Rec."Employee Group No.", GfCopyTo.CopyBack);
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
        GfCheckAnal: Page "Check/Analysis/T";
        GfCopyTo: Page "Copy to/T";
        GuStdServices: Codeunit "StandardServices/T";
        GuApplServices: Codeunit "ApplicationServices/TM";
        GrVarRec: Record "Variable Structure Form/T";
        TgText001: Label 'No records found in function <Diagnostics>';
        TgText002: Label 'Copying not successful - number already exists.';
        TgError001: Label 'Invalid Record';
        GrEmplGroup1: Record "EmployeeGroup/TM";
        GrEmplGroupLine: Record "EmployeeGroupLine/TM";
        GrEmplGroupLine1: Record "EmployeeGroupLine/TM";
        GoPermissionType: Option "read/write",read,blocked;
        GbPermissionEnabled: Boolean;
        GcUserID: Code[50];
        GiRecordCounter: Integer;
        TgError999: Label 'Modifying not allowed for this user';
}

