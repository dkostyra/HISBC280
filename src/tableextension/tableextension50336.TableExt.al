tableextension 50336 HIStableextension50336 extends "EmployeeGroup/TM"
{

    //Unsupported feature: Code Modification on "OnDelete".

    //trigger OnDelete()
    //>>>> ORIGINAL CODE:
    //begin
    /*
    if UpperCase(UserId) <> '' then begin
      GrUserLineTM.Reset;
      GrUserLineTM.SetRange(GrUserLineTM."User No.",UpperCase(UserId));
      if GrUserLineTM.Find('-') then begin
        if (GrUserLineTM.PageEmployeeGroups = GrUserLineTM.PageEmployeeGroups::read) or
           (GrUserLineTM.PageEmployeeGroups = GrUserLineTM.PageEmployeeGroups::blocked) then begin
          Error(TgError999);
        end;
      end;
    end;

    GrEmplControlAdditive.Reset;
    GrEmplControlAdditive.SetRange(GrEmplControlAdditive.InterviewAttendEmplGroupNo,Rec.EmployeeGroupNo);
    if GrEmplControlAdditive.Find('-') then
      Error(TgError002,GrEmplControlAdditive.TableCaption,GrEmplControlAdditive."Employee No.",GrEmplControlAdditive."Line No.");

    GrEmplAppl.Reset;
    GrEmplAppl.SetRange(GrEmplAppl.WhereIsTheProcessEmplGrpNo,Rec.EmployeeGroupNo);
    if GrEmplAppl.Find('-') then
      Error(TgError002,GrEmplAppl.TableCaption,GrEmplAppl."Employee No.",GrEmplAppl."Line No.");

    GrEmplToDo.Reset;
    GrEmplToDo.SetRange(GrEmplToDo.ToBeFinishedEmplGroupNo,Rec.EmployeeGroupNo);
    if GrEmplToDo.Find('-') then
      Error(TgError002,GrEmplToDo.TableCaption,GrEmplToDo."Employee No.",GrEmplToDo."Line No.");

    GrEmplToDo.Reset;
    GrEmplToDo.SetRange(GrEmplToDo.FinishedEmplGroupNo,Rec.EmployeeGroupNo);
    if GrEmplToDo.Find('-') then
      Error(TgError002,GrEmplToDo.TableCaption,GrEmplToDo."Employee No.",GrEmplToDo."Line No.");

    GrWorkflowLine.Reset;
    GrWorkflowLine.SetRange(GrWorkflowLine.EmployeeGroupNo,Rec.EmployeeGroupNo);
    if GrWorkflowLine.Find('-') then
      Error(TgError002,GrWorkflowLine.WorkflowNo,GrWorkflowLine.LineNo);
    */
    //end;
    //>>>> MODIFIED CODE:
    //begin
    /*
    GrEmplControlAdditive.Reset;
    GrEmplControlAdditive.SetRange(GrEmplControlAdditive.InterviewAttendEmplGroupNo,Rec.EmployeeGroupNo);
    if GrEmplControlAdditive.Find('-') then begin
      Error(TgError002,GrEmplControlAdditive.TableCaption,GrEmplControlAdditive."Employee No.",GrEmplControlAdditive."Line No.");
    end;
    #16..18
    if GrEmplAppl.Find('-') then begin
      Error(TgError002,GrEmplAppl.TableCaption,GrEmplAppl."Employee No.",GrEmplAppl."Line No.");
    end;
    #21..23
    if GrEmplToDo.Find('-') then begin
      Error(TgError002,GrEmplToDo.TableCaption,GrEmplToDo."Employee No.",GrEmplToDo."Line No.");
    end;
    #26..28
    if GrEmplToDo.Find('-') then begin
      Error(TgError002,GrEmplToDo.TableCaption,GrEmplToDo."Employee No.",GrEmplToDo."Line No.");
    end;

    GrApprLevelWF.Reset;
    GrApprLevelWF.SetRange(GrApprLevelWF."Employee Group No",Rec.EmployeeGroupNo);
    if GrApprLevelWF.Find('-') then begin
      Error(TgError002,GrApprLevelWF.TableCaption,GrApprLevelWF."Approval Level No.",GrApprLevelWF.Description);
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
        if (GrUserLineTM.PageEmployeeGroups = GrUserLineTM.PageEmployeeGroups::read) or
           (GrUserLineTM.PageEmployeeGroups = GrUserLineTM.PageEmployeeGroups::blocked) then begin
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


    //Unsupported feature: Code Modification on "OnModify".

    //trigger OnModify()
    //>>>> ORIGINAL CODE:
    //begin
    /*
    if UpperCase(UserId) <> '' then begin
      GrUserLineTM.Reset;
      GrUserLineTM.SetRange(GrUserLineTM."User No.",UpperCase(UserId));
      if GrUserLineTM.Find('-') then begin
        if (GrUserLineTM.PageEmployeeGroups = GrUserLineTM.PageEmployeeGroups::read) or
           (GrUserLineTM.PageEmployeeGroups = GrUserLineTM.PageEmployeeGroups::blocked) then begin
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


    //Unsupported feature: Code Modification on "OnRename".

    //trigger OnRename()
    //>>>> ORIGINAL CODE:
    //begin
    /*
    if UpperCase(UserId) <> '' then begin
      GrUserLineTM.Reset;
      GrUserLineTM.SetRange(GrUserLineTM."User No.",UpperCase(UserId));
      if GrUserLineTM.Find('-') then begin
        if (GrUserLineTM.PageEmployeeGroups = GrUserLineTM.PageEmployeeGroups::read) or
           (GrUserLineTM.PageEmployeeGroups = GrUserLineTM.PageEmployeeGroups::blocked) then begin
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

    var
        GrApprLevelWF: Record "Approval Level/8";
}

