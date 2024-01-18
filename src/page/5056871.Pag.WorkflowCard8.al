page 5056871 "HISWorkflow Card/8"
{
    Caption = 'Workflow Card';
    PageType = Card;
    SourceTable = "Workflow/8";

    layout
    {
        area(content)
        {
            group(Control1113500076)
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
            part("<Workflow Sub/WF>"; "Workflow Sub/8")
            {
                ApplicationArea = All;
                Caption = 'Workflow Sub';
                SubPageLink = "Workflow No." = FIELD ("Workflow No."),
                              Type = FIELD (Type),
                              "Dimension Code" = FIELD ("Dimension Code"),
                              "Dimension Value" = FIELD ("Dimension Value");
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

                        GrEmplWorkflowLine8.Reset;
                        GrEmplWorkflowLine8.SetRange(GrEmplWorkflowLine8."Workflow No.", Rec."Workflow No.");
                        EmplWorkflowLine8Create;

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
                        if Rec."Workflow No." <> '' then begin
                            Clear(GfCopyTo);
                            if GfCopyTo.RunModal = ACTION::OK then begin
                                if GfCopyTo.CopyBack <> '' then begin
                                    GrWorkflow81.Reset;
                                    GrWorkflow81.SetRange(GrWorkflow81."Workflow No.", GfCopyTo.CopyBack);
                                    if GrWorkflow81.Find('-') then begin
                                        Error(TgText002);
                                    end else begin
                                        GrWorkflow81.Copy(Rec);
                                        GrWorkflow81."Workflow No." := GfCopyTo.CopyBack;
                                        GrWorkflow81.Type := Rec.Type;
                                        GrWorkflow81."Dimension Code" := Rec."Dimension Code";
                                        GrWorkflow81."Dimension Value" := Rec."Dimension Value";
                                        GrWorkflow81.Insert;
                                        GrWorkflowLine8.Reset;
                                        GrWorkflowLine8.SetRange(GrWorkflowLine8."Workflow No.", Rec."Workflow No.");
                                        if GrWorkflowLine8.Find('-') then begin
                                            repeat
                                                GrWorkflowLine81.Copy(GrWorkflowLine8);
                                                GrWorkflowLine81."Workflow No." := GfCopyTo.CopyBack;
                                                GrWorkflowLine81.Type := GrWorkflowLine8.Type;
                                                GrWorkflowLine81."Dimension Code" := GrWorkflowLine8."Dimension Code";
                                                GrWorkflowLine81."Dimension Value" := GrWorkflowLine8."Dimension Value";
                                                GrWorkflowLine81."Line No." := GrWorkflowLine8."Line No.";
                                                GrWorkflowLine81.Insert;
                                            until GrWorkflowLine8.Next = 0;
                                        end;
                                        Rec.Reset;
                                        Rec.SetRange(Rec."Workflow No.", GfCopyTo.CopyBack);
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
        GfDimCodeList: Page "DimensionCodeList/TM";
        GfDimValueList: Page "DimensionValueList/TM";
        GuStdServices: Codeunit "StandardServices/T";
        GuApplServices: Codeunit "ApplicationServices/TM";
        GrDimCode: Record "DimensionCode/TM";
        GrDimValue: Record "DimensionValue/TM";
        GrVarRec: Record "Variable Structure Form/T";
        TgText001: Label 'No records found in function <Diagnostics>';
        TgText002: Label 'Copying not successful - number already exists.';
        TgError001: Label 'Invalid Record';
        GrWorkflow81: Record "Workflow/8";
        GrWorkflowLine8: Record "Workflow Line/8";
        GrWorkflowLine81: Record "Workflow Line/8";
        GrEmplWorkflowLine8: Record "Employee Workflow Line/8";
        GoPermissionType: Option "read/write",read,blocked;
        GbPermissionEnabled: Boolean;
        GcUserID: Code[50];
        GiRecordCounter: Integer;
        TgError999: Label 'Modifying not allowed for this user';

    [Scope('Internal')]
    procedure EmplWorkflowLine8Create()
    begin
        if GrEmplWorkflowLine8.Find('-') then begin
            repeat
                GrVarRec.Reset;
                GrVarRec.Init;
                GiRecordCounter := GiRecordCounter + 1;
                GrVarRec."Code 1" := PadStr((GcUserID + '..................................................'), 50) + Format(GiRecordCounter);
                GrVarRec.Insert;
                GrVarRec."Code 3" := GcUserID;
                GrVarRec."Code 4" := Format(GiRecordCounter);
                GrVarRec."Longtext 1" := TableCaption;
                GrVarRec."Code 5" := Rec."Workflow No.";
                GrVarRec."Longtext 7" := Description;
                GrVarRec."Longtext 2" := GrEmplWorkflowLine8.TableCaption;
                GrVarRec."Code 6" := GrEmplWorkflowLine8."Employee No.";
                GrVarRec."Longtext 8" := GrEmplWorkflowLine8.Name;
                GrVarRec.Modify;
            until (GrEmplWorkflowLine8.Next = 0) or (GiRecordCounter = 200000);
        end;
    end;
}

