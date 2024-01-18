page 5056878 "HISEmployee Dimension Card/T"
{
    AutoSplitKey = true;
    Caption = 'Employee Dimension Card';
    DelayedInsert = true;
    PageType = Card;
    SourceTable = "Employee Dimension Line/T";

    layout
    {
        area(content)
        {
            group(General)
            {
                Caption = 'General';
                field("Employee No."; "Employee No.")
                {
                    ApplicationArea = All;
                    Caption = 'Employee No.';

                    trigger OnValidate()
                    begin
                        Rec.CalcFields(Rec.Name);
                    end;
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
                field("Dimension Code"; "Dimension Code")
                {
                    ApplicationArea = All;
                    Caption = 'Dimension Code';

                    trigger OnLookup(var Text: Text): Boolean
                    begin
                        GrDimCode.Reset;
                        Clear(GfDimCodeList);
                        GfDimCodeList.SetTableView(GrDimCode);
                        GfDimCodeList.LookupMode(true);
                        if GfDimCodeList.RunModal = ACTION::LookupOK then begin
                            GfDimCodeList.GetRecord(GrDimCode);
                            Rec."Dimension Code" := GrDimCode."No.";
                            Rec."Dimension Value" := '';
                            Rec.CalcFields(Rec."Dimension Value Description");
                        end;
                    end;

                    trigger OnValidate()
                    begin
                        if Rec."Dimension Code" <> xRec."Dimension Code" then begin
                            Rec."Dimension Value" := '';
                            Rec.CalcFields(Rec."Dimension Value Description");
                        end;
                    end;
                }
                field("Dimension Value"; "Dimension Value")
                {
                    ApplicationArea = All;
                    Caption = 'Dimension Value';

                    trigger OnLookup(var Text: Text): Boolean
                    begin
                        GrDimValue.Reset;
                        if Rec."Dimension Code" <> '' then begin
                            GrDimValue.SetRange(GrDimValue.DimensionCode, Rec."Dimension Code");
                        end;
                        Clear(GfDimValueList);
                        GfDimValueList.SetTableView(GrDimValue);
                        GfDimValueList.LookupMode(true);
                        if GfDimValueList.RunModal = ACTION::LookupOK then begin
                            GfDimValueList.GetRecord(GrDimValue);
                            Rec."Dimension Code" := GrDimValue.DimensionCode;
                            Rec."Dimension Value" := GrDimValue.DimensionValue;
                            Rec.CalcFields(Rec."Dimension Value Description");
                        end;
                    end;

                    trigger OnValidate()
                    begin
                        Rec.CalcFields(Rec."Dimension Value Description");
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
        GfDimCodeList: Page "DimensionCodeList/TM";
        GfDimValueList: Page "DimensionValueList/TM";
        GfWorkflow8List: Page "Workflow List/8";
        GuStdServices: Codeunit "StandardServices/T";
        GuApplServices: Codeunit "ApplicationServices/TM";
        GrEmployee: Record "Employee/T";
        GrSetupTM: Record "TempVisionSetup/TM";
        GrUserLineTM: Record "UserLine/TM";
        GrDimCode: Record "DimensionCode/TM";
        GrDimValue: Record "DimensionValue/TM";
        GrWorkflow8: Record "Workflow/8";
        GrEmplWorkflowLine8: Record "Employee Workflow Line/8";
        GoPermissionType: Option "read/write",read,blocked;
        GbPermissionEnabled: Boolean;
        GoRelatedInformation1: Option " ",Job,Position,"Function",Title,Profession,Denomination,"Special Skill/Project","Equipment/Payment in Kind","Individual Perspective",Education,Qualification,Certificate,Activity,Institute,Contract,"Status History",Attachment,Template,"Assessment Level",Task,Location,Language,"Professional Experience","Working Program",Favourites,Membership,Award,"General Info Type","Budget/Compensation",Reason,Interview,"General Info",Dimension,"Employee Relation Matrix","Competence-Group","Goal-Group","Potential-Group",All,"Job Matrix";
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

