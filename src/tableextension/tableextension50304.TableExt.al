tableextension 50304 HIStableextension50304 extends "CompGoalPotGroup/TM"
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
        if (GrUserLineTM.PageCompGoalPotPropGroups = GrUserLineTM.PageCompGoalPotPropGroups::read) or
           (GrUserLineTM.PageCompGoalPotPropGroups = GrUserLineTM.PageCompGoalPotPropGroups::blocked) then begin
          Error(TgError999);
        end;
      end;
    end;

    GrProperty.Reset;
    GrProperty.SetRange(GrProperty.QualiRequiredCompGroupNo,Rec.CompGoalPotGroupNo);
    if GrProperty.Find('-') then
      Error(TgError002,GrProperty.TableCaption,GrProperty."No.",GrProperty."Line No.");
    GrProperty.Reset;
    GrProperty.SetRange(GrProperty.QualiAttainCompGroupNo,Rec.CompGoalPotGroupNo);
    if GrProperty.Find('-') then
      Error(TgError002,GrProperty.TableCaption,GrProperty."No.",GrProperty."Line No.");
    GrProperty.Reset;
    GrProperty.SetRange(GrProperty.WorkingProgReqCompGroupNo,Rec.CompGoalPotGroupNo);
    if GrProperty.Find('-') then
      Error(TgError002,GrProperty.TableCaption,GrProperty."No.",GrProperty."Line No.");
    GrProperty.Reset;
    GrProperty.SetRange(GrProperty.WorkingProgAttCompGroupNo,Rec.CompGoalPotGroupNo);
    if GrProperty.Find('-') then
      Error(TgError002,GrProperty.TableCaption,GrProperty."No.",GrProperty."Line No.");
    GrProperty.Reset;
    GrProperty.SetRange(GrProperty.AttachmentRefCGPGroupNo,Rec.CompGoalPotGroupNo);
    if GrProperty.Find('-') then
      Error(TgError002,GrProperty.TableCaption,GrProperty."No.",GrProperty."Line No.");

    GrJobCGPGroup.Reset;
    GrJobCGPGroup.SetRange(GrJobCGPGroup.CompGoalPotGroupNo,Rec.CompGoalPotGroupNo);
    if GrJobCGPGroup.Find('-') then
      Error(TgError002,GrJobCGPGroup.TableCaption,GrJobCGPGroup.JobDescriptionNo,GrJobCGPGroup.JobDescriptionLineNo);

    GrEmplControl.Reset;
    GrEmplControl.SetRange(GrEmplControl.CompetenceGroupNo,Rec.CompGoalPotGroupNo);
    if GrEmplControl.Find('-') then
      Error(TgError002,GrEmplControl.TableCaption,GrEmplControl."Employee No.",GrEmplControl."Line No.");
    GrEmplControl.Reset;
    GrEmplControl.SetRange(GrEmplControl.GoalGroupNo,Rec.CompGoalPotGroupNo);
    if GrEmplControl.Find('-') then
      Error(TgError002,GrEmplControl.TableCaption,GrEmplControl."Employee No.",GrEmplControl."Line No.");
    GrEmplControl.Reset;
    GrEmplControl.SetRange(GrEmplControl.PotentialGroupNo,Rec.CompGoalPotGroupNo);
    if GrEmplControl.Find('-') then
      Error(TgError002,GrEmplControl.TableCaption,GrEmplControl."Employee No.",GrEmplControl."Line No.");
    GrEmplControl.Reset;
    GrEmplControl.SetRange(GrEmplControl.AttachmentRefCGPGroupNo,Rec.CompGoalPotGroupNo);
    if GrEmplControl.Find('-') then
      Error(TgError002,GrEmplControl.TableCaption,GrEmplControl."Employee No.",GrEmplControl."Line No.");

    GrEmplControlAdditive.Reset;
    GrEmplControlAdditive.SetRange(GrEmplControlAdditive.QualiRequiredCompGroupNo,Rec.CompGoalPotGroupNo);
    if GrEmplControlAdditive.Find('-') then
      Error(TgError002,GrEmplControlAdditive.TableCaption,GrEmplControlAdditive."Employee No.",GrEmplControlAdditive."Line No.");
    GrEmplControlAdditive.Reset;
    GrEmplControlAdditive.SetRange(GrEmplControlAdditive.QualiAttainCompGroupNo,Rec.CompGoalPotGroupNo);
    if GrEmplControlAdditive.Find('-') then
      Error(TgError002,GrEmplControlAdditive.TableCaption,GrEmplControlAdditive."Employee No.",GrEmplControlAdditive."Line No.");
    GrEmplControlAdditive.Reset;
    GrEmplControlAdditive.SetRange(GrEmplControlAdditive.WorkingProgReqCompGroupNo,Rec.CompGoalPotGroupNo);
    if GrEmplControlAdditive.Find('-') then
      Error(TgError002,GrEmplControlAdditive.TableCaption,GrEmplControlAdditive."Employee No.",GrEmplControlAdditive."Line No.");
    GrEmplControlAdditive.Reset;
    GrEmplControlAdditive.SetRange(GrEmplControlAdditive.WorkingProgAttCompGroupNo,Rec.CompGoalPotGroupNo);
    if GrEmplControlAdditive.Find('-') then
      Error(TgError002,GrEmplControlAdditive.TableCaption,GrEmplControlAdditive."Employee No.",GrEmplControlAdditive."Line No.");

    GrEmplCGPGroup.Reset;
    GrEmplCGPGroup.SetRange(GrEmplCGPGroup.CompGoalPotGroupNo,Rec.CompGoalPotGroupNo);
    if GrEmplCGPGroup.Find('-') then
      Error(TgError001,GrEmplCGPGroup.TableCaption,GrEmplCGPGroup."Employee No.");

    GrCGPGroupLine.Reset;
    GrCGPGroupLine.SetRange(GrCGPGroupLine.CompGoalPotGroupNo,Rec.CompGoalPotGroupNo);
    if GrCGPGroupLine.Find('-') then begin
      repeat
        GrCGPGroupLine.DeleteAll;
      until GrCGPGroupLine.Next = 0;
    end;
    */
    //end;
    //>>>> MODIFIED CODE:
    //begin
    /*
    #12..79
      GrCGPGroupLine.DeleteAll;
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
        if (GrUserLineTM.PageCompGoalPotPropGroups = GrUserLineTM.PageCompGoalPotPropGroups::read) or
           (GrUserLineTM.PageCompGoalPotPropGroups = GrUserLineTM.PageCompGoalPotPropGroups::blocked) then begin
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
        if (GrUserLineTM.PageCompGoalPotPropGroups = GrUserLineTM.PageCompGoalPotPropGroups::read) or
           (GrUserLineTM.PageCompGoalPotPropGroups = GrUserLineTM.PageCompGoalPotPropGroups::blocked) then begin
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
        if (GrUserLineTM.PageCompGoalPotPropGroups = GrUserLineTM.PageCompGoalPotPropGroups::read) or
           (GrUserLineTM.PageCompGoalPotPropGroups = GrUserLineTM.PageCompGoalPotPropGroups::blocked) then begin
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
}

