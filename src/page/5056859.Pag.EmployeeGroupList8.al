page 5056859 "HISEmployee Group List/8"
{
    ApplicationArea = All;
    Caption = 'Employee Group List';
    CardPageID = "Employee Group Card/8";
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = true;
    PageType = List;
    SourceTable = "Employee Group/8";
    UsageCategory = Lists;

    layout
    {
        area(content)
        {
            repeater(Control1113500076)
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
    end;

    var
        GuStdServices: Codeunit "StandardServices/T";
        GuWFServices: Codeunit "WorkflowServices/WF";
        TgError001: Label 'Invalid Record';
        GoPermissionType: Option "read/write",read,blocked;
        GbPermissionEnabled: Boolean;
        TgError999: Label 'Modifying not allowed for this user';
}

