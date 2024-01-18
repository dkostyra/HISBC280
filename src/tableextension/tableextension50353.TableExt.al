tableextension 50353 HIStableextension50353 extends "CockpitToDo/TM"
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
        if (GrUserLineTM.PageCockpitControl = GrUserLineTM.PageCockpitControl::read) or
           (GrUserLineTM.PageCockpitControl = GrUserLineTM.PageCockpitControl::blocked) then begin
          Error(TgError999);
        end;
      end;
    end;

    GrCockMessage.Reset;
    GrCockMessage.SetRange(GrCockMessage.CockpitToDoNo,Rec."No.");
    if GrCockMessage.Find('-') then
      Error(TgError001,GrCockMessage.TableCaption,GrCockMessage.RecipientRead);

    GrCockRemEmpl.Reset;
    GrCockRemEmpl.SetRange(GrCockRemEmpl.CockpitToDoNo,Rec."No.");
    if GrCockRemEmpl.Find('-') then
      Error(TgError001,GrCockRemEmpl.TableCaption,GrCockRemEmpl."Employee No.");

    GrCockRemProp.Reset;
    GrCockRemProp.SetRange(GrCockRemProp.CockpitToDoNo,Rec."No.");
    if GrCockRemProp.Find('-') then
      Error(TgError001,GrCockRemProp.TableCaption,GrCockRemProp."Employee No.");

    GrCockRemEmplProp.Reset;
    GrCockRemEmplProp.SetRange(GrCockRemEmplProp.CockpitToDoNo,Rec."No.");
    if GrCockRemEmplProp.Find('-') then
      Error(TgError001,GrCockRemEmplProp.TableCaption,GrCockRemEmplProp."Employee No.");
    */
    //end;
    //>>>> MODIFIED CODE:
    //begin
    /*
    #17..30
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

