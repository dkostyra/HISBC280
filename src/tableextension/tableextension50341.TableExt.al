tableextension 50341 HIStableextension50341 extends "CompGoalPotAssessTemplate/TM"
{

    //Unsupported feature: Code Modification on "OnInsert".

    //trigger OnInsert()
    //>>>> ORIGINAL CODE:
    //begin
    /*
    if UpperCase(UserId) <> '' then begin
      GrUserLineTM.Reset;
      GrUserLineTM.SetRange(GrUserLineTM."User No.",UpperCase(UserId));
      if GrUserLineTM.Find('-') then begin
        if (GrUserLineTM.PageCompGoalPotAssTemp = GrUserLineTM.PageCompGoalPotAssTemp::read) or
           (GrUserLineTM.PageCompGoalPotAssTemp = GrUserLineTM.PageCompGoalPotAssTemp::blocked) then begin
          Error(TgError999);
        end;
      end;
    end;

    NewLineNumber;
    Rec.LineNo := GiLineNo;

    Rec.RecordDateModify := Today;
    Rec.RecordTimeModify := Time;
    Rec.RecordUserNoModify := UpperCase(UserId);
    */
    //end;
    //>>>> MODIFIED CODE:
    //begin
    /*
    #12..17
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
        if (GrUserLineTM.PageCompGoalPotAssTemp = GrUserLineTM.PageCompGoalPotAssTemp::read) or
           (GrUserLineTM.PageCompGoalPotAssTemp = GrUserLineTM.PageCompGoalPotAssTemp::blocked) then begin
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
        if (GrUserLineTM.PageCompGoalPotAssTemp = GrUserLineTM.PageCompGoalPotAssTemp::read) or
           (GrUserLineTM.PageCompGoalPotAssTemp = GrUserLineTM.PageCompGoalPotAssTemp::blocked) then begin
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
    GrCGPAssTemp.Reset;
    GrCGPAssTemp.SetRange(GrCGPAssTemp.StructureNo1,Rec.StructureNo1);
    #4..7
    GrCGPAssTemp.SetRange(GrCGPAssTemp.StructureNo6,Rec.StructureNo6);
    GrCGPAssTemp.SetRange(GrCGPAssTemp.StructureNo7,Rec.StructureNo7);
    GrCGPAssTemp.SetRange(GrCGPAssTemp.StructureNo8,Rec.StructureNo8);
    if GrCGPAssTemp.Find('+') then begin
      GiLineNo := GrCGPAssTemp.LineNo + 1;
    end;
    */
    //end;
    //>>>> MODIFIED CODE:
    //begin
    /*
    #1..10
    if GrCGPAssTemp.FindLast then begin
      GiLineNo := GrCGPAssTemp.LineNo + 1;
    end;
    */
    //end;
}

