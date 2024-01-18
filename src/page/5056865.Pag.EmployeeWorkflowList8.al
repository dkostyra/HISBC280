page 5056865 "HISEmployee Workflow List/8"
{
    ApplicationArea = All;
    Caption = 'Employee Workflow List';
    CardPageID = "Employee Workflow Card/8";
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = true;
    PageType = List;
    SourceTable = "Employee Workflow Line/8";
    UsageCategory = Lists;

    layout
    {
        area(content)
        {
            repeater(General)
            {
                Caption = 'General';
                field("Employee No."; "Employee No.")
                {
                    ApplicationArea = All;
                    Caption = 'Employee No.';
                }
                field(Name; Name)
                {
                    ApplicationArea = All;
                    Caption = 'Name';

                    trigger OnDrillDown()
                    begin
                        //NOT ACTIVE BY TEMPRAS
                    end;

                    trigger OnLookup(var Text: Text): Boolean
                    begin
                        //NOT ACTIVE BY TEMPRAS
                    end;
                }
                field("Workflow No."; "Workflow No.")
                {
                    ApplicationArea = All;
                    Caption = 'Workflow No.';
                }
                field("Workflow Description"; "Workflow Description")
                {
                    ApplicationArea = All;
                    Caption = 'Workflow Description';

                    trigger OnDrillDown()
                    begin
                        //NOT ACTIVE BY TEMPRAS
                    end;

                    trigger OnLookup(var Text: Text): Boolean
                    begin
                        //NOT ACTIVE BY TEMPRAS
                    end;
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
                field("From Date"; "From Date")
                {
                    ApplicationArea = All;
                    Caption = 'From Date';
                }
                field("To Date"; "To Date")
                {
                    ApplicationArea = All;
                    Caption = 'To Date';
                }
                field("Line No."; "Line No.")
                {
                    ApplicationArea = All;
                    Caption = 'Line No.';
                }
            }
        }
    }

    actions
    {
        area(creation)
        {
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
        GuStdServices: Codeunit "StandardServices/T";
        GoPermissionType: Option "read/write",read,blocked;
        GbPermissionEnabled: Boolean;
        TgError999: Label 'Modifying not allowed for this user';
}

