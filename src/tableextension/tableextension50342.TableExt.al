tableextension 50342 HIStableextension50342 extends "EmployeeApplication/TM"
{
    fields
    {

        //Unsupported feature: Property Modification (Data type) on "WhereIsTheProcessEmplGrpDescr(Field 9021)".

        field(9022; HISWhereIsTheProcessEmplName; Text[80])
        {
            Caption = 'WhereIsTheProcessEmplName';
            Editable = false;
        }
    }


    //Unsupported feature: Code Modification on "OnDelete".

    //trigger OnDelete()
    //>>>> ORIGINAL CODE:
    //begin
    /*
    if UpperCase(UserId) <> '' then begin
      GrUserLineTM.Reset;
      GrUserLineTM.SetRange(GrUserLineTM."User No.",UpperCase(UserId));
      if GrUserLineTM.Find('-') then begin
        if (GrUserLineTM.PageEmployeeApplications = GrUserLineTM.PageEmployeeApplications::read) or
           (GrUserLineTM.PageEmployeeApplications = GrUserLineTM.PageEmployeeApplications::blocked) then begin
          Error(TgError999);
        end;
      end;
    end;

    if not Confirm(TgText001) then begin
      exit;
    end;


    GrEmployee1.Reset;
    GrEmployee1.SetRange(GrEmployee1.ProcessResponsibleEmplNo,Rec."Employee No.");
    if GrEmployee1.Find('-') then
      Error(TgError001,GrEmployee1.TableCaption,GrEmployee1."No.");
    GrEmployee1.Reset;
    GrEmployee1.SetRange(GrEmployee1.ContactPersEmergeEmplNo1,Rec."Employee No.");
    if GrEmployee1.Find('-') then
      Error(TgError001,GrEmployee1.TableCaption,GrEmployee1."No.");
    GrEmployee1.Reset;
    GrEmployee1.SetRange(GrEmployee1.ContactPersEmergeEmplNo2,Rec."Employee No.");
    if GrEmployee1.Find('-') then
      Error(TgError001,GrEmployee1.TableCaption,GrEmployee1."No.");

    if GrEmployee1.ProcessingStatus <> GrEmployee1.ProcessingStatus::Applicant then begin
      Error(TgError060);
    end;


    GrProperty.Reset;
    GrProperty.SetRange(GrProperty.AttachmentReferenceEmplNo,Rec."Employee No.");
    if GrProperty.Find('-') then
      Error(TgError021,GrProperty.TableCaption,GrProperty."No.",GrProperty."Line No.");
    GrProperty.Reset;
    GrProperty.SetRange(GrProperty.QualiInstructorEmplNoInt,Rec."Employee No.");
    if GrProperty.Find('-') then
      Error(TgError021,GrProperty.TableCaption,GrProperty."No.",GrProperty."Line No.");
    GrProperty.Reset;
    GrProperty.SetRange(GrProperty.WorkingProgSupervisorNo,Rec."Employee No.");
    if GrProperty.Find('-') then
      Error(TgError021,GrProperty.TableCaption,GrProperty."No.",GrProperty."Line No.");
    GrProperty.Reset;
    GrProperty.SetRange(GrProperty.WorkingProgStandInNo,Rec."Employee No.");
    if GrProperty.Find('-') then
      Error(TgError021,GrProperty.TableCaption,GrProperty."No.",GrProperty."Line No.");

    GrEmplControl.Reset;
    GrEmplControl.SetRange(GrEmplControl.EmployeeNoRelated,Rec."Employee No.");
    if GrEmplControl.Find('-') then
      Error(TgError021,GrEmplControl.TableCaption,GrEmplControl."Employee No.",GrEmplControl."Line No.");
    GrEmplControl.Reset;
    GrEmplControl.SetRange(GrEmplControl.EquipPayEmplNoHandingOut,Rec."Employee No.");
    if GrEmplControl.Find('-') then
      Error(TgError021,GrEmplControl.TableCaption,GrEmplControl."Employee No.",GrEmplControl."Line No.");
    GrEmplControl.Reset;
    GrEmplControl.SetRange(GrEmplControl.EquipPayEmplNoApprove,Rec."Employee No.");
    if GrEmplControl.Find('-') then
      Error(TgError021,GrEmplControl.TableCaption,GrEmplControl."Employee No.",GrEmplControl."Line No.");
    GrEmplControl.Reset;
    GrEmplControl.SetRange(GrEmplControl.EquipPayEmplNoTakeBack,Rec."Employee No.");
    if GrEmplControl.Find('-') then
      Error(TgError021,GrEmplControl.TableCaption,GrEmplControl."Employee No.",GrEmplControl."Line No.");
    GrEmplControl.Reset;
    GrEmplControl.SetRange(GrEmplControl.AwardEmployeeNo,Rec."Employee No.");
    if GrEmplControl.Find('-') then
      Error(TgError021,GrEmplControl.TableCaption,GrEmplControl."Employee No.",GrEmplControl."Line No.");
    GrEmplControl.Reset;
    GrEmplControl.SetRange(GrEmplControl.JobProposedByEmplNo,Rec."Employee No.");
    if GrEmplControl.Find('-') then
      Error(TgError021,GrEmplControl.TableCaption,GrEmplControl."Employee No.",GrEmplControl."Line No.");
    GrEmplControl.Reset;
    GrEmplControl.SetRange(GrEmplControl.JobPromotedByEmplNo,Rec."Employee No.");
    if GrEmplControl.Find('-') then
      Error(TgError021,GrEmplControl.TableCaption,GrEmplControl."Employee No.",GrEmplControl."Line No.");
    GrEmplControl.Reset;
    GrEmplControl.SetRange(GrEmplControl.JobAcceptedBySupervisorEmplNo,Rec."Employee No.");
    if GrEmplControl.Find('-') then
      Error(TgError021,GrEmplControl.TableCaption,GrEmplControl."Employee No.",GrEmplControl."Line No.");
    GrEmplControl.Reset;
    GrEmplControl.SetRange(GrEmplControl.JobAcceptedByJobHolderEmplNo,Rec."Employee No.");
    if GrEmplControl.Find('-') then
      Error(TgError021,GrEmplControl.TableCaption,GrEmplControl."Employee No.",GrEmplControl."Line No.");

    GrEmplControlAdditive.Reset;
    GrEmplControlAdditive.SetRange(GrEmplControlAdditive.EmployeeNoRelated,Rec."Employee No.");
    if GrEmplControlAdditive.Find('-') then
      Error(TgError021,GrEmplControlAdditive.TableCaption,GrEmplControlAdditive."Employee No.",GrEmplControlAdditive."Line No.");
    GrEmplControlAdditive.Reset;
    GrEmplControlAdditive.SetRange(GrEmplControlAdditive.QualiInstructorEmplNoInt,Rec."Employee No.");
    if GrEmplControlAdditive.Find('-') then
      Error(TgError021,GrEmplControlAdditive.TableCaption,GrEmplControlAdditive."Employee No.",GrEmplControlAdditive."Line No.");
    GrEmplControlAdditive.Reset;
    GrEmplControlAdditive.SetRange(GrEmplControlAdditive.InterviewAttendEmplNo1,Rec."Employee No.");
    if GrEmplControlAdditive.Find('-') then
      Error(TgError021,GrEmplControlAdditive.TableCaption,GrEmplControlAdditive."Employee No.",GrEmplControlAdditive."Line No.");
    GrEmplControlAdditive.Reset;
    GrEmplControlAdditive.SetRange(GrEmplControlAdditive.InterviewAttendEmplNo2,Rec."Employee No.");
    if GrEmplControlAdditive.Find('-') then
      Error(TgError021,GrEmplControlAdditive.TableCaption,GrEmplControlAdditive."Employee No.",GrEmplControlAdditive."Line No.");
    GrEmplControlAdditive.Reset;
    GrEmplControlAdditive.SetRange(GrEmplControlAdditive.InterviewAttendEmplNo3,Rec."Employee No.");
    if GrEmplControlAdditive.Find('-') then
      Error(TgError021,GrEmplControlAdditive.TableCaption,GrEmplControlAdditive."Employee No.",GrEmplControlAdditive."Line No.");
    GrEmplControlAdditive.Reset;
    GrEmplControlAdditive.SetRange(GrEmplControlAdditive.InterviewAttendEmplNo4,Rec."Employee No.");
    if GrEmplControlAdditive.Find('-') then
      Error(TgError021,GrEmplControlAdditive.TableCaption,GrEmplControlAdditive."Employee No.",GrEmplControlAdditive."Line No.");
    GrEmplControlAdditive.Reset;
    GrEmplControlAdditive.SetRange(GrEmplControlAdditive.WorkingProgSupervisorNo,Rec."Employee No.");
    if GrEmplControlAdditive.Find('-') then
      Error(TgError021,GrEmplControlAdditive.TableCaption,GrEmplControlAdditive."Employee No.",GrEmplControlAdditive."Line No.");
    GrEmplControlAdditive.Reset;
    GrEmplControlAdditive.SetRange(GrEmplControlAdditive.WorkingProgStandInNo,Rec."Employee No.");
    if GrEmplControlAdditive.Find('-') then
      Error(TgError021,GrEmplControlAdditive.TableCaption,GrEmplControlAdditive."Employee No.",GrEmplControlAdditive."Line No.");

    GrEmplComplaint.Reset;
    GrEmplComplaint.SetRange(GrEmplComplaint.FiledByEmplNo,Rec."Employee No.");
    if GrEmplComplaint.Find('-') then
      Error(TgError021,GrEmplComplaint.TableCaption,GrEmplComplaint."Employee No.",GrEmplComplaint."Line No.");
    GrEmplComplaint.Reset;
    GrEmplComplaint.SetRange(GrEmplComplaint.WitnessedByEmplNo1,Rec."Employee No.");
    if GrEmplComplaint.Find('-') then
      Error(TgError021,GrEmplComplaint.TableCaption,GrEmplComplaint."Employee No.",GrEmplComplaint."Line No.");
    GrEmplComplaint.Reset;
    GrEmplComplaint.SetRange(GrEmplComplaint.WitnessedByEmplNo2,Rec."Employee No.");
    if GrEmplComplaint.Find('-') then
      Error(TgError021,GrEmplComplaint.TableCaption,GrEmplComplaint."Employee No.",GrEmplComplaint."Line No.");
    GrEmplComplaint.Reset;
    GrEmplComplaint.SetRange(GrEmplComplaint.ReportedToEmplNo,Rec."Employee No.");
    if GrEmplComplaint.Find('-') then
      Error(TgError021,GrEmplControlAdditive.TableCaption,GrEmplComplaint."Employee No.",GrEmplComplaint."Line No.");

    GrEmplAppl.Reset;
    GrEmplAppl.SetRange(GrEmplAppl.CorrespondProcessEmplNo,Rec."Employee No.");
    if GrEmplAppl.Find('-') then
      Error(TgError021,GrEmplControlAdditive.TableCaption,GrEmplAppl."Employee No.",GrEmplAppl."Line No.");
    GrEmplAppl.Reset;
    GrEmplAppl.SetRange(GrEmplAppl.CorrespondSignLeftEmplNo,Rec."Employee No.");
    if GrEmplAppl.Find('-') then
      Error(TgError021,GrEmplControlAdditive.TableCaption,GrEmplAppl."Employee No.",GrEmplAppl."Line No.");
    GrEmplAppl.Reset;
    GrEmplAppl.SetRange(GrEmplAppl.CorrespondSignRightEmplNo,Rec."Employee No.");
    if GrEmplAppl.Find('-') then
      Error(TgError021,GrEmplControlAdditive.TableCaption,GrEmplAppl."Employee No.",GrEmplAppl."Line No.");
    GrEmplAppl.Reset;
    GrEmplAppl.SetRange(GrEmplAppl.DeciderEngagementEmplNo,Rec."Employee No.");
    if GrEmplAppl.Find('-') then
      Error(TgError021,GrEmplControlAdditive.TableCaption,GrEmplAppl."Employee No.",GrEmplAppl."Line No.");
    GrEmplAppl.Reset;
    GrEmplAppl.SetRange(GrEmplAppl.DeciderRejectionEmplNo,Rec."Employee No.");
    if GrEmplAppl.Find('-') then
      Error(TgError021,GrEmplControlAdditive.TableCaption,GrEmplAppl."Employee No.",GrEmplAppl."Line No.");

    GrEmployee.Reset;
    GrEmployee.SetRange(GrEmployee."No.",Rec."Employee No.");
    if GrEmployee.Find('-') then begin
      repeat
        GrEmployee.DeleteAll;
      until GrEmployee.Next = 0;
    end;

    GrEmplControl.Reset;
    GrEmplControl.SetRange(GrEmplControl."Employee No.",Rec."Employee No.");
    if GrEmplControl.Find('-') then begin
      repeat
        GrEmplControl.DeleteAll;
      until GrEmplControl.Next = 0;
    end;

    GrEmplControlAdditive.Reset;
    GrEmplControlAdditive.SetRange(GrEmplControlAdditive."Employee No.",Rec."Employee No.");
    if GrEmplControlAdditive.Find('-') then begin
      repeat
        GrEmplControlAdditive.DeleteAll;
      until GrEmplControlAdditive.Next = 0;
    end;

    GrEmplComplaint.Reset;
    GrEmplComplaint.SetRange(GrEmplComplaint."Employee No.",Rec."Employee No.");
    if GrEmplComplaint.Find('-') then begin
      repeat
        GrEmplComplaint.DeleteAll;
      until GrEmplComplaint.Next = 0;
    end;

    GrEmplApplLine.Reset;
    GrEmplApplLine.SetRange(GrEmplApplLine."Employee No.",Rec."Employee No.");
    if GrEmplApplLine.Find('-') then begin
      repeat
        GrEmplApplLine.DeleteAll;
      until GrEmplApplLine.Next = 0;
    end;

    GrEmplAss.Reset;
    GrEmplAss.SetRange(GrEmplAss."Employee No.",Rec."Employee No.");
    if GrEmplAss.Find('-') then begin
      repeat
        GrEmplAss.DeleteAll;
      until GrEmplAss.Next = 0;
    end;

    GrEmplCGPGroup.Reset;
    GrEmplCGPGroup.SetRange(GrEmplCGPGroup."Employee No.",Rec."Employee No.");
    if GrEmplCGPGroup.Find('-') then begin
      repeat
        GrEmplCGPGroup.DeleteAll;
      until GrEmplCGPGroup.Next = 0;
    end;

    GrEmplCGPGroupLine.Reset;
    GrEmplCGPGroupLine.SetRange(GrEmplCGPGroupLine."Employee No.",Rec."Employee No.");
    if GrEmplCGPGroupLine.Find('-') then begin
      repeat
        GrEmplCGPGroupLine.DeleteAll;
      until GrEmplCGPGroupLine.Next = 0;
    end;

    GrEmplPropGroup.Reset;
    GrEmplPropGroup.SetRange(GrEmplPropGroup."Employee No.",Rec."Employee No.");
    if GrEmplPropGroup.Find('-') then begin
      repeat
        GrEmplPropGroup.DeleteAll;
      until GrEmplPropGroup.Next = 0;
    end;

    GrEmplPropGroupLine.Reset;
    GrEmplPropGroupLine.SetRange(GrEmplPropGroupLine."Employee No.",Rec."Employee No.");
    if GrEmplPropGroupLine.Find('-') then begin
      repeat
        GrEmplPropGroupLine.DeleteAll;
      until GrEmplPropGroupLine.Next = 0;
    end;
    */
    //end;
    //>>>> MODIFIED CODE:
    //begin
    /*
    #12..15
    #17..33
    #35..162
      GrEmployee.DeleteAll;
    #166..170
      GrEmplControl.DeleteAll;
    #174..178
      GrEmplControlAdditive.DeleteAll;
    #182..186
      GrEmplComplaint.DeleteAll;
    #190..194
      GrEmplApplLine.DeleteAll;
    #198..202
      GrEmplAss.DeleteAll;
    #206..210
      GrEmplCGPGroup.DeleteAll;
    #214..218
      GrEmplCGPGroupLine.DeleteAll;
    #222..226
      GrEmplPropGroup.DeleteAll;
    #230..234
      GrEmplPropGroupLine.DeleteAll;
    end;
    */
    //end;


    //Unsupported feature: Code Modification on "OnInsert".

    //trigger OnInsert()
    //>>>> ORIGINAL CODE:
    //begin
    /*
    if UpperCase(UserId) <> '' then begin
      GrUserLineTM.Reset;
      GrUserLineTM.SetRange(GrUserLineTM."User No.",UpperCase(UserId));
      if GrUserLineTM.Find('-') then begin
        if (GrUserLineTM.PageEmployeeApplications = GrUserLineTM.PageEmployeeApplications::read) or
           (GrUserLineTM.PageEmployeeApplications = GrUserLineTM.PageEmployeeApplications::blocked) then begin
          Error(TgError999);
        end;
      end;
    end;

    GrSetupTM.Get('1');

    NewLineNumber;
    Rec."Line No." := GiLineNo;
    Rec.EntryDate := Today;

    if GrSetupTM.ApplAutoUserToProcessEmplNo then begin
      if Rec.CorrespondProcessEmplNo = '' then begin
        if UpperCase(UserId) <> '' then begin
          GrEmployee.Reset;
          GrEmployee.SetRange(GrEmployee."Employee User ID",UpperCase(UserId));
          if GrEmployee.Find('-') then begin
            Rec.CorrespondProcessEmplNo := GrEmployee."No.";
          end;
        end;
      end;
    end;
    if GrSetupTM.ApplAutoUserToSignLeftEmplNo then begin
      if Rec.CorrespondSignLeftEmplNo = '' then begin
        if UpperCase(UserId) <> '' then begin
          GrEmployee.Reset;
          GrEmployee.SetRange(GrEmployee."Employee User ID",UpperCase(UserId));
          if GrEmployee.Find('-') then begin
            Rec.CorrespondSignLeftEmplNo := GrEmployee."No.";
          end;
        end;
      end;
    end;

    Rec.RecordDateModify := Today;
    Rec.RecordTimeModify := Time;
    Rec.RecordUserNoModify := UpperCase(UserId);

    if Rec."Employee No." = '' then begin
      Error(TgError004);
    end;

    if not GrEmployee.Get(Rec."Employee No.") then begin
      GrEmployee.Init;
      GrEmployee."No." := Rec."Employee No.";
      GrEmployee.Insert;
      GrEmployee.ProcessingStatus := GrEmployee.ProcessingStatus::Applicant;
      GrEmployee."All Modules Inactive" := true;
    end;
    //GrEmployee.PerformanceAssessmentsActive := TRUE;
    GrEmployee.Modify;

    GrEmplAss.Reset;
    GrEmplAss.SetRange(GrEmplAss."Employee No.",Rec."Employee No.");
    if not GrEmplAss.Find('-') then begin
      GrEmplAss.Init;
      GrEmplAss."Employee No." := Rec."Employee No.";
      GrEmplAss.Insert;
    end;
    GrEmplAss.Modify;
    */
    //end;
    //>>>> MODIFIED CODE:
    //begin
    /*
    #12..66
    */
    //end;


    //Unsupported feature: Code Modification on "OnModify".

    //trigger OnModify()
    //>>>> ORIGINAL CODE:
    //begin
    /*
    if UpperCase(UserId) <> '' then begin
      GrUserLineTM.Reset;
      GrUserLineTM.SetRange(GrUserLineTM."User No.",UpperCase(UserId));
      if GrUserLineTM.Find('-') then begin
        if (GrUserLineTM.PageEmployeeApplications = GrUserLineTM.PageEmployeeApplications::read) or
           (GrUserLineTM.PageEmployeeApplications = GrUserLineTM.PageEmployeeApplications::blocked) then begin
          Error(TgError999);
        end;
      end;
    end;

    GrSetupTM.Get('1');

    Rec.RecordDateModify := Today;
    Rec.RecordTimeModify := Time;
    Rec.RecordUserNoModify := UpperCase(UserId);

    if Rec."Employee No." = '' then begin
      Error(TgError004);
    end;

    if not GrEmployee.Get(Rec."Employee No.") then begin
      GrEmployee.Init;
      GrEmployee."No." := Rec."Employee No.";
      GrEmployee.Insert;
      GrEmployee.ProcessingStatus := GrEmployee.ProcessingStatus::Applicant;
      GrEmployee."All Modules Inactive" := true;
      GrEmployee.Modify;
    end;
    GrEmployee.PerformanceAssessmentsActive := true;
    GrEmployee.Modify;

    GrEmplAss.Reset;
    GrEmplAss.SetRange(GrEmplAss."Employee No.",Rec."Employee No.");
    if not GrEmplAss.Find('-') then begin
      GrEmplAss.Init;
      GrEmplAss."Employee No." := Rec."Employee No.";
      GrEmplAss.Insert;
    end;
    GrEmplAss.Modify;
    */
    //end;
    //>>>> MODIFIED CODE:
    //begin
    /*
    #12..40
    */
    //end;


    //Unsupported feature: Code Modification on "OnRename".

    //trigger OnRename()
    //>>>> ORIGINAL CODE:
    //begin
    /*
    if UpperCase(UserId) <> '' then begin
      GrUserLineTM.Reset;
      GrUserLineTM.SetRange(GrUserLineTM."User No.",UpperCase(UserId));
      if GrUserLineTM.Find('-') then begin
        if (GrUserLineTM.PageEmployeeApplications = GrUserLineTM.PageEmployeeApplications::read) or
           (GrUserLineTM.PageEmployeeApplications = GrUserLineTM.PageEmployeeApplications::blocked) then begin
          Error(TgError999);
        end;
      end;
    end;

    Rec.RecordDateModify := Today;
    Rec.RecordTimeModify := Time;
    Rec.RecordUserNoModify := UpperCase(UserId);
    */
    //end;
    //>>>> MODIFIED CODE:
    //begin
    /*
    #12..14
    */
    //end;


    //Unsupported feature: Code Modification on "NewLineNumber(PROCEDURE 1)".

    //procedure NewLineNumber();
    //Parameters and return type have not been exported.
    //>>>> ORIGINAL CODE:
    //begin
    /*
    GiLineNo := 1;
    GrEmplAppl.Reset;
    GrEmplAppl.SetRange(GrEmplAppl."Employee No.","Employee No.");
    if GrEmplAppl.Find('+') then begin
      GiLineNo := GrEmplAppl."Line No." + 1;
    end;
    */
    //end;
    //>>>> MODIFIED CODE:
    //begin
    /*
    #1..3
    if GrEmplAppl.FindLast then begin
      GiLineNo := GrEmplAppl."Line No." + 1;
    end;
    */
    //end;
}

