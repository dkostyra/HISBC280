pageextension 50605 HISpageextension50605 extends "EmployeeControlLicenceCard/TM"
{
    layout
    {
        modify(AttachmentExisting1)
        {
            ApplicationArea = All;
        }
        modify(SpecSkillLicenceAttachExist)
        {
            ApplicationArea = All;
        }
        modify(DimensionFromDate1)
        {
            ApplicationArea = All;
        }
        modify(SpecSkillLicenceConfirmed)
        {
            ApplicationArea = All;
        }
        modify(SpecSkillLicenceDateConfirmed)
        {
            ApplicationArea = All;
        }
        modify(SpecSkillLicenceChipNo)
        {
            ApplicationArea = All;
        }
        modify(SpecSkillLicenceType1)
        {
            ApplicationArea = All;
        }
        modify(SpecSkillLicenceClass1)
        {
            ApplicationArea = All;
        }
        modify(SpecSkillLicenceType2)
        {
            ApplicationArea = All;
        }
        modify(SpecSkillLicenceClass2)
        {
            ApplicationArea = All;
        }
        modify(SpecSkillLicenceType3)
        {
            ApplicationArea = All;
        }
        modify(SpecSkillLicenceClass3)
        {
            ApplicationArea = All;
        }
        modify(SpecSkillLicenceType4)
        {
            ApplicationArea = All;
        }
        modify(SpecSkillLicenceClass4)
        {
            ApplicationArea = All;
        }
        modify(SpecSkillLicenceNo)
        {
            ApplicationArea = All;
        }
        modify(SpecSkillLicenceNationIssue)
        {
            ApplicationArea = All;
        }
        modify(SpecSkillLicenceOfficeIssue)
        {
            ApplicationArea = All;
        }
        modify(SpecSkillLicenceDateIssue)
        {
            ApplicationArea = All;
        }
        modify(SpecSkillLicenceDateBegin)
        {
            ApplicationArea = All;
        }
        modify(SpecSkillLicenceDateEnd)
        {
            ApplicationArea = All;
        }
        modify(SpecSkillLicenceCheckIntMonth)
        {
            ApplicationArea = All;
        }
        modify(SpecSkillLicenceReminderInfo1)
        {
            ApplicationArea = All;
        }
        modify(SpecSkillLicenceRemInfo1Date)
        {
            ApplicationArea = All;
        }
        modify(SpecSkillLicenceReminderInfo2)
        {
            ApplicationArea = All;
        }
        modify(SpecSkillLicenceRemInfo2Date)
        {
            ApplicationArea = All;
        }
        modify(SpecSkillLicenceReminderInfo3)
        {
            ApplicationArea = All;
        }
        modify(SpecSkillLicenceRemInfo3Date)
        {
            ApplicationArea = All;
        }
        modify(SpecSkillLicenceReminderInfo4)
        {
            ApplicationArea = All;
        }
        modify(SpecSkillLicenceRemInfo4Date)
        {
            ApplicationArea = All;
        }
        modify(SpecSkillLicenceRemInfoDaysBef)
        {
            ApplicationArea = All;
        }
        modify(SpecSkillLicenceTimeConfirmed)
        {
            ApplicationArea = All;
        }
        modify(SpecSkillLicenceTermConfirmed)
        {
            ApplicationArea = All;
        }
        modify(SpecSkillLicenceEscEMail1)
        {
            ApplicationArea = All;
        }
        modify(SpecSkillLicenceEscEMail1Date)
        {
            ApplicationArea = All;
        }
        modify(SpecSkillLicenceEscEMail2)
        {
            ApplicationArea = All;
        }
        modify(SpecSkillLicenceEscEMail2Date)
        {
            ApplicationArea = All;
        }
        modify(SpecSkillLicenceEscNumDays)
        {
            ApplicationArea = All;
        }
        modify(PropertyNo1)
        {
            ApplicationArea = All;
        }
        modify(PropertyLineNo1)
        {
            ApplicationArea = All;
        }
        modify(PropertyDescription1)
        {
            ApplicationArea = All;
        }
        modify(DimensionCode1)
        {
            ApplicationArea = All;
        }
        modify(DimensionValue1)
        {
            ApplicationArea = All;
        }
        modify(DimensionValueDescription1)
        {
            ApplicationArea = All;
        }
        modify(Comment)
        {
            ApplicationArea = All;
        }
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
        modify("<GtDropZone>")
        {
            ApplicationArea = All;
        }
    }
    actions
    {
        modify("<Action46>")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify("<Action47>")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
    }
    var
        GoPermissionType: Option "read/write",read,blocked;
        GbPermissionEnabled: Boolean;

    var
        TgError999: Label 'Modifying not allowed for this user';


        //Unsupported feature: Code Modification on "OnDeleteRecord".

        //trigger OnDeleteRecord(): Boolean
        //>>>> ORIGINAL CODE:
        //begin
        /*
        LbExit := false;
        if UpperCase(UserId) <> '' then begin
          GrUserLineTM.Reset;
        #4..10
        if LbExit then begin
          Error(TgError997);
        end;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        if GoPermissionType = GoPermissionType::read then begin
          Error(TgError999);
        end;

        #1..13
        */
        //end;


        //Unsupported feature: Code Modification on "OnModifyRecord".

        //trigger OnModifyRecord(): Boolean
        //>>>> ORIGINAL CODE:
        //begin
        /*
        LbExit := false;
        if UpperCase(UserId) <> '' then begin
          GrUserLineTM.Reset;
        #4..10
        if LbExit then begin
          Error(TgError997);
        end;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        if GoPermissionType = GoPermissionType::read then begin
          Error(TgError999);
        end;

        #1..13
        */
        //end;


        //Unsupported feature: Code Modification on "OnOpenPage".

        //trigger OnOpenPage()
        //>>>> ORIGINAL CODE:
        //begin
        /*
        GuApplServices.TMUserAccessCheck('P5056834');

        GrSetupTM.Get('1');

        LbExit := false;
        if UpperCase(UserId) <> '' then begin
          GrUserLineTM.Reset;
          GrUserLineTM.SetRange(GrUserLineTM."User No.",UpperCase(UserId));
          if GrUserLineTM.Find('-') then begin
            if GrUserLineTM.EmplQualification = GrUserLineTM.EmplQualification::blocked then begin
              LbExit := true;
            end;
          end;
        #14..27
        if GrSetupTM.DropZoneInactive then begin
          GbDropZone := false;
        end;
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
        #2..9
            if GrUserLineTM.PageLicenceCheck = GrUserLineTM.PageLicenceCheck::blocked then begin
              LbExit := true;
            end;
            if GrUserLineTM.EmplSpecialSkillProject = GrUserLineTM.EmplSpecialSkillProject::blocked then begin
        #11..30
        */
        //end;
}

