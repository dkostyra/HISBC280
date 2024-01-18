tableextension 50362 HIStableextension50362 extends "JobAdvertisement/TM"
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
        if (GrUserLineTM.PageJobAdvertisements = GrUserLineTM.PageJobAdvertisements::read) or
           (GrUserLineTM.PageJobAdvertisements = GrUserLineTM.PageJobAdvertisements::blocked) then begin
          Error(TgError999);
        end;
      end;
    end;

    GrEmplAppl.Reset;
    GrEmplAppl.SetRange(GrEmplAppl.JobAdvertNo,Rec."No.");
    GrEmplAppl.SetRange(GrEmplAppl.JobAdvertLineNo,Rec."Line No.");
    if GrEmplAppl.Find('-') then
      Error(TgError002,GrEmplAppl.TableCaption,GrEmplAppl."Employee No.",GrEmplAppl."Line No.");
    */
    //end;
    //>>>> MODIFIED CODE:
    //begin
    /*
    #12..16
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
        if (GrUserLineTM.PageJobAdvertisements = GrUserLineTM.PageJobAdvertisements::read) or
           (GrUserLineTM.PageJobAdvertisements = GrUserLineTM.PageJobAdvertisements::blocked) then begin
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
        if (GrUserLineTM.PageJobAdvertisements = GrUserLineTM.PageJobAdvertisements::read) or
           (GrUserLineTM.PageJobAdvertisements = GrUserLineTM.PageJobAdvertisements::blocked) then begin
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
        if (GrUserLineTM.PageJobAdvertisements = GrUserLineTM.PageJobAdvertisements::read) or
           (GrUserLineTM.PageJobAdvertisements = GrUserLineTM.PageJobAdvertisements::blocked) then begin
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

