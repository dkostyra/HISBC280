page 5056870 "HISWorkflow List/8"
{
    ApplicationArea = All;
    Caption = 'Workflow List';
    CardPageID = "Workflow Card/8";
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = true;
    PageType = List;
    SourceTable = "Workflow/8";
    UsageCategory = Lists;

    layout
    {
        area(content)
        {
            repeater(Control1113500076)
            {
                ShowCaption = false;
                field("Workflow No."; "Workflow No.")
                {
                    ApplicationArea = All;
                    Caption = 'Workflow No.';
                }
                field(Type; Type)
                {
                    ApplicationArea = All;
                    Caption = 'Type';
                }
                field("Dimension Code"; "Dimension Code")
                {
                    ApplicationArea = All;
                    Caption = 'Dimension Code';
                }
                field("Dimension Value"; "Dimension Value")
                {
                    ApplicationArea = All;
                    Caption = 'Dimension Value';
                }
                field("Dimension Value Description"; "Dimension Value Description")
                {
                    ApplicationArea = All;
                    Caption = 'Dimension Value Description';

                    trigger OnDrillDown()
                    begin
                        //NOT ACTIVE BY TEMPRAS
                    end;

                    trigger OnLookup(var Text: Text): Boolean
                    begin
                        //NOT ACTIVE BY TEMPRAS
                    end;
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
                field("Level-Messaging"; "Level-Messaging")
                {
                    ApplicationArea = All;
                    Caption = 'Level-Messaging';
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

