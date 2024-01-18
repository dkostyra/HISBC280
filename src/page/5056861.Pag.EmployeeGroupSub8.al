page 5056861 "HISEmployee Group Sub/8"
{
    AutoSplitKey = true;
    Caption = 'Employee Group Sub';
    DelayedInsert = true;
    PageType = ListPart;
    SourceTable = "Employee Group Line/8";

    layout
    {
        area(content)
        {
            repeater(Control1)
            {
                ShowCaption = false;
                field(EmployeeNo; "Employee No.")
                {
                    ApplicationArea = All;
                    Caption = 'Employee No';

                    trigger OnLookup(var Text: Text): Boolean
                    begin
                        if PAGE.RunModal(5056276, GrEmployee) = ACTION::LookupOK then begin
                            Rec."Employee No." := GrEmployee."No.";
                            if Rec."Employee No." <> '' then begin
                                Rec.CalcFields(Rec."Employee Name");
                            end;
                        end;
                    end;

                    trigger OnValidate()
                    begin
                        Rec.CalcFields(Rec."Employee Name");
                    end;
                }
                field(EmployeeName; "Employee Name")
                {
                    ApplicationArea = All;
                    Caption = 'Employee Name';

                    trigger OnDrillDown()
                    begin
                        //NOT ACTIVE BY TEMPRAS
                    end;

                    trigger OnLookup(var Text: Text): Boolean
                    begin
                        //NOT ACTIVE BY TEMPRAS
                    end;
                }
                field("Type of Approver"; "Type of Approver")
                {
                    ApplicationArea = All;
                    Caption = 'Type of Approver';
                }
                field("Sole Approver"; "Sole Approver")
                {
                    ApplicationArea = All;
                    Caption = 'Sole Approver';
                }
                field("Substitute-Approver"; "Substitute-Approver")
                {
                    ApplicationArea = All;
                    Caption = 'Substitute-Approver';
                }
                field("Cancel-Permission"; "Cancel-Permission")
                {
                    ApplicationArea = All;
                    Caption = 'Cancel-Permission';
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
                field("Substitute-Employee No."; "Substitute-Employee No.")
                {
                    ApplicationArea = All;
                    Caption = 'Substitute-Employee No.';
                }
                field("Substitute-Employee Name"; "Substitute-Employee Name")
                {
                    ApplicationArea = All;
                    Caption = 'Substitute-Employee Name';

                    trigger OnDrillDown()
                    begin
                        //NOT ACTIVE BY TEMPRAS
                    end;

                    trigger OnLookup(var Text: Text): Boolean
                    begin
                        //NOT ACTIVE BY TEMPRAS
                    end;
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

        GrSetupTM.Get('1');
    end;

    var
        GfEmployeeList1TM: Page "EmployeeList1/TM";
        GfDimCodeList: Page "DimensionCodeList/TM";
        GfDimValueList: Page "DimensionValueList/TM";
        GuStdServices: Codeunit "StandardServices/T";
        GuApplServices: Codeunit "ApplicationServices/TM";
        GrEmployee: Record "Employee/T";
        GrSetupTM: Record "TempVisionSetup/TM";
        GrDimCode: Record "DimensionCode/TM";
        GrDimValue: Record "DimensionValue/TM";
        GoPermissionType: Option "read/write",read,blocked;
        GbPermissionEnabled: Boolean;
        TgError999: Label 'Modifying not allowed for this user';
}

