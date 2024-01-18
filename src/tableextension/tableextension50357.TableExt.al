tableextension 50357 HIStableextension50357 extends "Mail Entry/TM"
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
        if (GrUserLineTM.PageCockpitControl = GrUserLineTM.PageCockpitControl::read) or
           (GrUserLineTM.PageCockpitControl = GrUserLineTM.PageCockpitControl::blocked) then begin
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
        if (GrUserLineTM.PageCockpitControl = GrUserLineTM.PageCockpitControl::read) or
           (GrUserLineTM.PageCockpitControl = GrUserLineTM.PageCockpitControl::blocked) then begin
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
        if (GrUserLineTM.PageCockpitControl = GrUserLineTM.PageCockpitControl::read) or
           (GrUserLineTM.PageCockpitControl = GrUserLineTM.PageCockpitControl::blocked) then begin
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

