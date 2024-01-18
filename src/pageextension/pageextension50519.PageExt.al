pageextension 50519 HISpageextension50519 extends "CockpitMessageCreateCard/TM"
{

    //Unsupported feature: Property Modification (Name) on ""CockpitMessageCreateCard/TM"(Page 5056748)".

    Caption = 'Terminal Card';

    //Unsupported feature: Property Modification (SourceTable) on ""CockpitMessageCreateCard/TM"(Page 5056748)".

    layout
    {
        modify(RecordDateModify)
        {
            ApplicationArea = All;
        }
        modify(RecordTimeModify)
        {
            ApplicationArea = All;
        }
        modify(RecordUserNoModify)
        {
            ApplicationArea = All;
        }
        modify(General)
        {
            Visible = false;
        }
        modify(SenderEmployeeNo)
        {
            Visible = false;
        }
        modify(RecipientEmployeeNo)
        {
            Visible = false;
        }
        modify(RecipientEmployeeName)
        {
            Visible = false;
        }
        modify(LineNo)
        {
            Visible = false;
        }
        modify(SenderProcessingType)
        {
            Visible = false;
        }
        modify(SenderMessage)
        {
            Visible = false;
        }
        modify(SenderPriority)
        {
            Visible = false;
        }
        modify(SenderToFinishToDate)
        {
            Visible = false;
        }
        modify(SenderToFinishToTime)
        {
            Visible = false;
        }
        modify(RecipientProcessingType)
        {
            Visible = false;
        }
        modify(RecipientRead)
        {
            Visible = false;
        }
        modify(RecipientInProcessing)
        {
            Visible = false;
        }
        modify(RecipientComment)
        {
            Visible = false;
        }
        modify(RecipientFinished)
        {
            Visible = false;
        }
        modify(RecipientDeleted)
        {
            Visible = false;
        }
        modify(RecipientDeletedShown)
        {
            Visible = false;
        }
        modify(SenderCreatedDate)
        {
            Visible = false;
        }
        modify(SenderCreatedTime)
        {
            Visible = false;
        }
        modify(RecipientReadDate)
        {
            Visible = false;
        }
        modify(RecipientReadTime)
        {
            Visible = false;
        }
        modify(RecipientInProcessingDate)
        {
            Visible = false;
        }
        modify(RecipientInProcessingTime)
        {
            Visible = false;
        }
        modify(RecipientCommentDate)
        {
            Visible = false;
        }
        modify(RecipientCommentTime)
        {
            Visible = false;
        }
        modify(RecipientFinishedDate)
        {
            Visible = false;
        }
        modify(RecipientFinishedTime)
        {
            Visible = false;
        }
        modify(RecipientDeletedDate)
        {
            Visible = false;
        }
        modify(RecipientDeletedTime)
        {
            Visible = false;
        }
        modify(Reminder)
        {
            Visible = false;
        }
        modify(RecipientAutoCreateMessage)
        {
            Visible = false;
        }
        modify(ProcessingEmployeeNo)
        {
            Visible = false;
        }
        modify(ProcessingEmployeeName)
        {
            Visible = false;
        }
        modify(EmployeeDateType)
        {
            Visible = false;
        }
        modify(EmployeePropertyDateCheck)
        {
            Visible = false;
        }
        modify(EmployeeDateYears)
        {
            Visible = false;
        }
        modify(EmployeePropertyDateComment)
        {
            Visible = false;
        }
        modify(CockpitToDoNo)
        {
            Visible = false;
        }
        modify(CockpitToDoDescr)
        {
            Visible = false;
        }
        modify(PropertyType)
        {
            Visible = false;
        }
        modify(PropertySubType)
        {
            Visible = false;
        }
        modify(PropertyNo)
        {
            Visible = false;
        }
        modify(PropertyLineNo)
        {
            Visible = false;
        }
        modify(ShowPastInterval3)
        {
            Visible = false;
        }
        modify(ShowPastInterval2)
        {
            Visible = false;
        }
        modify(ShowPastInterval1)
        {
            Visible = false;
        }
        modify(Today)
        {
            Visible = false;
        }
        modify(ShowFutureInterval1)
        {
            Visible = false;
        }
        modify(ShowFutureInterval2)
        {
            Visible = false;
        }
        modify(ShowFutureInterval3)
        {
            Visible = false;
        }
        modify(Parameter)
        {
            Visible = false;
        }
        addfirst(Content)
        {
            group(HISGeneral)
            {
                Caption = 'General';
                field("HISNo."; "No.")
                {
                    ApplicationArea = All;
                    Caption = 'No.';
                }
                field(HISDescription; Description)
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
                field("HISDescription 2"; "Description 2")
                {
                    ApplicationArea = All;
                    Caption = 'Description 2';
                }
            }
            group(HISSetup)
            {
                Caption = 'Setup';
                field("<Group Address (A..Z)"; "Group Address (A..Z)")
                {
                    ApplicationArea = All;
                    Caption = 'Group Address (A..Z)';
                }
                field("HISDevice Address (A..Z)"; "Device Address (A..Z)")
                {
                    ApplicationArea = All;
                    Caption = 'Device Address (A..Z)';
                }
                field("HISGroup No. (1..9)"; "Group No. (1..9)")
                {
                    ApplicationArea = All;
                    Caption = 'Group No. (1..9)';
                }
                field("HISDevice No. (1..9)"; "Device No. (1..9)")
                {
                    ApplicationArea = All;
                    Caption = 'Device No. (1..9)';
                }
                field("HISTerminal Key"; "Terminal Key")
                {
                    ApplicationArea = All;
                    Caption = 'Terminal Key';
                }
                field("HISGroup Address (Alphanum.)"; "Group Address (Alphanum.)")
                {
                    ApplicationArea = All;
                    Caption = 'Group Address (Alphanum.)';
                }
                field("HISDevice Address (Alphanum.)"; "Device Address (Alphanum.)")
                {
                    ApplicationArea = All;
                    Caption = 'Device Address (Alphanum.)';
                }
                field("HISFile Record Check (Star)"; "File Record Check (Star)")
                {
                    ApplicationArea = All;
                    Caption = 'File Record Check (Star)';
                }
                field("HISBedas 9290"; "Bedas 9290")
                {
                    ApplicationArea = All;
                    Caption = 'Bedas 9290';
                }
                field("HISStatus Access Control"; "Status Access Control")
                {
                    ApplicationArea = All;
                    Caption = 'Status Access Control';
                }
                field("HISRec.Type Access (A0) in Change"; "Rec.Type Access (A0) in Change")
                {
                    ApplicationArea = All;
                    Caption = 'Rec.Type Access (A0) in Change';
                }
                field("HISRec. Type Def."; "Rec. Type Def.")
                {
                    ApplicationArea = All;
                    Caption = 'Rec. Type Def.';
                }
                field("HISDestination File Filesend.Dat"; "Destination File Filesend.Dat")
                {
                    ApplicationArea = All;
                    Caption = 'Destination File Filesend.Dat';
                }
            }
            group(HISAccess)
            {
                Caption = 'Access';
                field("HISAccess Clocking End Term-No."; "Access Clocking End Term-No.")
                {
                    ApplicationArea = All;
                    Caption = 'Access Clocking End Term-No.';
                }
                field("HISAccess protected area"; "Access protected area")
                {
                    ApplicationArea = All;
                    Caption = 'Access protected area';
                }
                field("HISAccess (A0) Copy"; "Access (A0) Copy")
                {
                    ApplicationArea = All;
                    Caption = 'Access (A0) Copy';
                }
                field("HISAccess Org-Form"; "Access Org-Form")
                {
                    ApplicationArea = All;
                    Caption = 'Access Org-Form';
                }
                field("HISAccess Org-Val. from"; "Access Org-Val. from")
                {
                    ApplicationArea = All;
                    Caption = 'Access Org-Val. from';
                }
                field("HISAccess Org-Val. until"; "Access Org-Val. until")
                {
                    ApplicationArea = All;
                    Caption = 'Access Org-Val. until';
                }
                field("HISAccess Org-Group No."; "Access Org-Group No.")
                {
                    ApplicationArea = All;
                    Caption = 'Access Org-Group No.';
                }
                field("HISAccess Org-Form NOT"; "Access Org-Form NOT")
                {
                    ApplicationArea = All;
                    Caption = 'Access Org-Form NOT';
                }
                field("Access Coming+Dept. optional"; "Access Coming+Dept. optional")
                {
                    ApplicationArea = All;
                    Caption = 'Access Coming+Dept. optional';
                }
                field("HISAccess Leaving optional"; "Access Leaving optional")
                {
                    ApplicationArea = All;
                    Caption = 'Access Leaving optional';
                }
            }
            group(HISDepartment)
            {
                Caption = 'Department';
                field("HISRef. Department (B4)"; "Ref. Department (B4)")
                {
                    ApplicationArea = All;
                    Caption = 'Ref. Department (B4)';
                }
                field("HISRef. Department (Own)"; "Ref. Department (Own)")
                {
                    ApplicationArea = All;
                    Caption = 'Ref. Department (Own)';
                }
                field("HISP1 Ref. from Department"; "P1 Ref. from Department")
                {
                    ApplicationArea = All;
                    Caption = 'P1 Ref. from Department';
                }
                field("HISQ1 Ref. to Department"; "Q1 Ref. to Department")
                {
                    ApplicationArea = All;
                    Caption = 'Q1 Ref. to Department';
                }
                field("HISP2 Ref. from Department"; "P2 Ref. from Department")
                {
                    ApplicationArea = All;
                    Caption = 'P2 Ref. from Department';
                }
                field("HISQ2 Ref. to Department"; "Q2 Ref. to Department")
                {
                    ApplicationArea = All;
                    Caption = 'Q2 Ref. to Department';
                }
                field("HISP3 Ref. from Department"; "P3 Ref. from Department")
                {
                    ApplicationArea = All;
                    Caption = 'P3 Ref. from Department';
                }
                field("HISQ3 Ref. to Department"; "Q3 Ref. to Department")
                {
                    ApplicationArea = All;
                    Caption = 'Q3 Ref. to Department';
                }
                field("HISP4 Ref. from Department"; "P4 Ref. from Department")
                {
                    ApplicationArea = All;
                    Caption = 'P4 Ref. from Department';
                }
                field("HISQ4 Ref. to Department"; "Q4 Ref. to Department")
                {
                    ApplicationArea = All;
                    Caption = 'Q4 Ref. to Department';
                }
                field("HISP5 Ref. from Department"; "P5 Ref. from Department")
                {
                    ApplicationArea = All;
                    Caption = 'P5 Ref. from Department';
                }
                field("HISQ5 Ref. to Department"; "Q5 Ref. to Department")
                {
                    ApplicationArea = All;
                    Caption = 'Q5 Ref. to Department';
                }
                field("HISP6 Ref. from Department"; "P6 Ref. from Department")
                {
                    ApplicationArea = All;
                    Caption = 'P6 Ref. from Department';
                }
                field("HISQ6 Ref. to Department"; "Q6 Ref. to Department")
                {
                    ApplicationArea = All;
                    Caption = 'Q6 Ref. to Department';
                }
                field("HISP7 Ref. from Department"; "P7 Ref. from Department")
                {
                    ApplicationArea = All;
                    Caption = 'P7 Ref. from Department';
                }
                field("HISQ7 Ref. to Department"; "Q7 Ref. to Department")
                {
                    ApplicationArea = All;
                    Caption = 'Q7 Ref. to Department';
                }
                field("HISP8 Ref. from Department"; "P8 Ref. from Department")
                {
                    ApplicationArea = All;
                    Caption = 'P8 Ref. from Department';
                }
                field("HISQ8 Ref. to Department"; "Q8 Ref. to Department")
                {
                    ApplicationArea = All;
                    Caption = 'Q8 Ref. to Department';
                }
                field("HISP9 Ref. from Department"; "P9 Ref. from Department")
                {
                    ApplicationArea = All;
                    Caption = 'P9 Ref. from Department';
                }
                field("HISQ9 Ref. to Department"; "Q9 Ref. to Department")
                {
                    ApplicationArea = All;
                    Caption = 'Q9 Ref. to Department';
                }
            }
            group(HISDiverse)
            {
                Caption = 'Diverse';
                field("Coming (B1)+Department (B4)"; "Coming (B1)+Department (B4)")
                {
                    ApplicationArea = All;
                    Caption = 'Coming (B1)+Department (B4)';
                }
                field("HISTP/Rounding Inactive"; "TP/Rounding Inactive")
                {
                    ApplicationArea = All;
                    Caption = 'TP/Rounding Inactive';
                }
                field("HISFirst Break/Coming to Access"; "First Break/Coming to Access")
                {
                    ApplicationArea = All;
                    Caption = 'First Break/Coming to Access';
                }
                field("HISLast Break/Leaving to Access"; "Last Break/Leaving to Access")
                {
                    ApplicationArea = All;
                    Caption = 'Last Break/Leaving to Access';
                }
                field("HISFirst/Last Break to Access"; "First/Last Break to Access")
                {
                    ApplicationArea = All;
                    Caption = 'First/Last Break to Access';
                }
                field("HISSoft-Terminal allocation check"; "Soft-Terminal allocation check")
                {
                    ApplicationArea = All;
                    Caption = 'Soft-Terminal allocation check';
                }
            }
            group(HISParameter)
            {
                Caption = 'Parameter';
            }
        }
    }
    actions
    {

        addfirst(processing)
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
                }
            }
        }
    }

    var
        GfCopyTo: Page "Copy to/T";
        GuStdServices: Codeunit "StandardServices/T";
        GrTerminal1: Record "Terminal/T";
        GoPermissionType: Option "read/write",read,blocked;
        GbPermissionEnabled: Boolean;
        TgText001: Label 'Copying not successful - number already exists.';
        TgError999: Label 'Modifying not allowed for this user';


        //Unsupported feature: Code Insertion on "OnDeleteRecord".

        //trigger OnDeleteRecord(): Boolean
        //begin
        /*
        if GoPermissionType = GoPermissionType::read then begin
          Error(TgError999);
        end;
        */
        //end;


        //Unsupported feature: Code Insertion on "OnModifyRecord".

        //trigger OnModifyRecord(): Boolean
        //begin
        /*
        if GoPermissionType = GoPermissionType::read then begin
          Error(TgError999);
        end;
        */
        //end;


        //Unsupported feature: Code Modification on "OnOpenPage".

        //trigger OnOpenPage()
        //>>>> ORIGINAL CODE:
        //begin
        /*
        GuApplServices.TMUserAccessCheck('P5056748');

        GrSetupTM.Get('1');

        if UpperCase(UserId) <> '' then begin
          GrUserLineTM.Reset;
          GrUserLineTM.SetRange(GrUserLineTM."User No.",UpperCase(UserId));
          if not GrUserLineTM.Find('-') then begin
            Error(TgError997);
          end;
        end;

        GrEmployee.Reset;
        GrEmployee.SetRange(GrEmployee."Employee User ID",GrUserLineTM."User No.");
        if not GrEmployee.Find('-') then begin
          Error(TgError998);
        end;

        Rec.FilterGroup(4);
        Rec.SetRange(Rec.SenderEmployeeNo,GrEmployee."No.");
        Rec.FilterGroup(0);
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        GuStdServices.TvUserPermissionCheckPage(CurrPage.ObjectId(false),GoPermissionType);
        if GoPermissionType = GoPermissionType::read then begin
          CurrPage.Editable(false);
          GbPermissionEnabled := false;
        end else begin
          GbPermissionEnabled := true;
        end;
        */
        //end;

        //Unsupported feature: Property Deletion (DelayedInsert).

}

