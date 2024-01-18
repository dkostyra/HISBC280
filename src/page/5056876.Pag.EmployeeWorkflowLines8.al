page 5056876 "HISEmployee Workflow Lines/8"
{
    AutoSplitKey = true;
    Caption = 'Employee Workflow Lines';
    DelayedInsert = true;
    PageType = List;
    SourceTable = "Employee Workflow Line/8";

    layout
    {
        area(content)
        {
            repeater(Control1)
            {
                ShowCaption = false;
                field("Workflow No."; "Workflow No.")
                {
                    ApplicationArea = All;

                    trigger OnLookup(var Text: Text): Boolean
                    begin
                        Clear(GfWorkflow8List);
                        GfWorkflow8List.LookupMode(true);
                        if GfWorkflow8List.RunModal = ACTION::LookupOK then begin
                            GfWorkflow8List.GetRecord(GrWorkflow8);
                            Rec."Workflow No." := GrWorkflow8."Workflow No.";
                            Rec.Type := GrWorkflow8.Type;
                            Rec."Dimension Code" := GrWorkflow8."Dimension Code";
                            Rec."Dimension Value" := GrWorkflow8."Dimension Value";
                            Rec."Line No." := NewLineNumber;
                            Rec.CalcFields(Rec.Name);
                            Rec.CalcFields(Rec."Workflow Description");
                            Rec.CalcFields(Rec."Workflow Description 2");
                            Rec.CalcFields(Rec."Dimension Value Description");
                        end;
                    end;
                }
                field("Workflow Description"; "Workflow Description")
                {
                    ApplicationArea = All;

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
                    Editable = false;
                }
                field("Dimension Code"; "Dimension Code")
                {
                    ApplicationArea = All;
                    Caption = 'Dimension Code';
                    Editable = false;

                    trigger OnDrillDown()
                    begin
                        //NOT ACTIVE BY TEMPRAS
                    end;

                    trigger OnLookup(var Text: Text): Boolean
                    begin
                        //NOT ACTIVE BY TEMPRAS
                    end;
                }
                field("Dimension Value"; "Dimension Value")
                {
                    ApplicationArea = All;
                    Caption = 'Dimension Value';
                    Editable = false;

                    trigger OnDrillDown()
                    begin
                        //NOT ACTIVE BY TEMPRAS
                    end;

                    trigger OnLookup(var Text: Text): Boolean
                    begin
                        //NOT ACTIVE BY TEMPRAS
                    end;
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

                    trigger OnValidate()
                    begin
                        if (Rec."From Date" <> 0D) and (Rec."To Date" <> 0D) and
                           (Rec."From Date" > Rec."To Date") then begin
                            Error(TgError998);
                        end;
                    end;
                }
                field("To Date"; "To Date")
                {
                    ApplicationArea = All;
                    Caption = 'To Date';

                    trigger OnValidate()
                    begin
                        if (Rec."From Date" <> 0D) and (Rec."To Date" <> 0D) and
                           (Rec."From Date" > Rec."To Date") then begin
                            Error(TgError998);
                        end;
                    end;
                }
                field("Line No."; "Line No.")
                {
                    ApplicationArea = All;
                    Caption = 'Line No.';
                    Editable = false;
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
        GfWorkflow8List: Page "Workflow List/8";
        GfDimCodeList: Page "DimensionCodeList/TM";
        GfDimValueList: Page "DimensionValueList/TM";
        GuStdServices: Codeunit "StandardServices/T";
        GrDimCode: Record "DimensionCode/TM";
        GrDimValue: Record "DimensionValue/TM";
        GrWorkflow8: Record "Workflow/8";
        GrEmplWorkflowLine8: Record "Employee Workflow Line/8";
        GoPermissionType: Option "read/write",read,blocked;
        GbPermissionEnabled: Boolean;
        TgError998: Label 'Date invalid';
        TgError999: Label 'Modifying not allowed for this user';

    [Scope('Internal')]
    procedure NewLineNumber() RiLineNumber: Integer
    begin
        RiLineNumber := 0;
        GrEmplWorkflowLine8.Reset;
        GrEmplWorkflowLine8.SetRange(GrEmplWorkflowLine8."Employee No.", Rec."Employee No.");
        if GrEmplWorkflowLine8.FindLast then begin
            RiLineNumber := GrEmplWorkflowLine8."Line No.";
        end;
        RiLineNumber := RiLineNumber + 10000;
    end;
}

