tableextension 50365 HIStableextension50365 extends "JobDescrPropGroup/TM"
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

    GrJobPropGroupLine.Reset;
    GrJobPropGroupLine.SetRange(GrJobPropGroupLine.JobDescriptionNo,Rec.JobDescriptionNo);
    GrJobPropGroupLine.SetRange(GrJobPropGroupLine.JobDescriptionLineNo,Rec.JobDescriptionLineNo);
    GrJobPropGroupLine.SetRange(GrJobPropGroupLine.PropertyGroupNo,Rec.PropertyGroupNo);
    GrJobPropGroupLine.SetRange(GrJobPropGroupLine.PropertyGroupLineNo,Rec.PropertyGroupLineNo);
    if GrJobPropGroupLine.Find('-') then begin
      repeat
        GrJobPropGroupLine.DeleteAll;
      until GrJobPropGroupLine.Next = 0;
    end;
    */
    //end;
    //>>>> MODIFIED CODE:
    //begin
    /*
    #12..17
      GrJobPropGroupLine.DeleteAll;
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

