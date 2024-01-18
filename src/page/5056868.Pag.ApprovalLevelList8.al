page 5056868 "HISApproval Level List/8"
{
    ApplicationArea = All;
    Caption = 'Approval Level List';
    CardPageID = "Approval Level Card/8";
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = true;
    PageType = List;
    SourceTable = "Approval Level/8";
    UsageCategory = Lists;

    layout
    {
        area(content)
        {
            repeater(Control1113500076)
            {
                ShowCaption = false;
                field("Approval Level No."; "Approval Level No.")
                {
                    ApplicationArea = All;
                    Caption = 'Approval Level No.';
                }
                field(Description; Description)
                {
                    ApplicationArea = All;
                    Caption = 'Description';
                }
                field("Description 2"; "Description 2")
                {
                    ApplicationArea = All;
                    Caption = 'Description 2';
                }
                field("Escalation Level"; "Escalation Level")
                {
                    ApplicationArea = All;
                    Caption = 'Escalation Level';
                }
                field("Employee Group No"; "Employee Group No")
                {
                    ApplicationArea = All;
                    Caption = 'Employee Group No';

                    trigger OnLookup(var Text: Text): Boolean
                    begin
                        GrEmplGroup8.Reset;
                        Clear(GfEmplGroup8List);
                        GfEmplGroup8List.SetTableView(GrEmplGroup8);
                        GfEmplGroup8List.LookupMode(true);
                        if GfEmplGroup8List.RunModal = ACTION::LookupOK then begin
                        end;
                    end;
                }
                field("Employee Group Descr"; "Employee Group Descr")
                {
                    ApplicationArea = All;
                    Caption = 'Employee Group Descr';

                    trigger OnDrillDown()
                    begin
                        //NOT ACTIVE BY TEMPRAS
                    end;

                    trigger OnLookup(var Text: Text): Boolean
                    begin
                        //NOT ACTIVE BY TEMPRAS
                    end;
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
        GfEmplGroup8List: Page "Employee Group List/8";
        GuStdServices: Codeunit "StandardServices/T";
        GuWFServices: Codeunit "WorkflowServices/WF";
        TgError001: Label 'Invalid Record';
        GrEmplGroup8: Record "Employee Group/8";
        GoPermissionType: Option "read/write",read,blocked;
        GbPermissionEnabled: Boolean;
        TgError999: Label 'Modifying not allowed for this user';
}

