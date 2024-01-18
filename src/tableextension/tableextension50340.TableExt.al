tableextension 50340 HIStableextension50340 extends "CompGoalPotStructTree/TM"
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
        if (GrUserLineTM.PageCompGoalPotStructTree = GrUserLineTM.PageCompGoalPotStructTree::read) or
           (GrUserLineTM.PageCompGoalPotStructTree = GrUserLineTM.PageCompGoalPotStructTree::blocked) then begin
          Error(TgError999);
        end;
      end;
    end;

    GrCGPAssTree.Reset;
    GrCGPAssTree.SetRange(GrCGPAssTree.StructureNo1,Rec.StructureNo1);
    GrCGPAssTree.SetRange(GrCGPAssTree.StructureNo2,Rec.StructureNo2);
    GrCGPAssTree.SetRange(GrCGPAssTree.StructureNo3,Rec.StructureNo3);
    GrCGPAssTree.SetRange(GrCGPAssTree.StructureNo4,Rec.StructureNo4);
    GrCGPAssTree.SetRange(GrCGPAssTree.StructureNo5,Rec.StructureNo5);
    GrCGPAssTree.SetRange(GrCGPAssTree.StructureNo6,Rec.StructureNo6);
    GrCGPAssTree.SetRange(GrCGPAssTree.StructureNo7,Rec.StructureNo7);
    GrCGPAssTree.SetRange(GrCGPAssTree.StructureNo8,Rec.StructureNo8);
    if GrCGPAssTree.Find('-') then
      Error(TgError001,GrCGPAssTree.TableCaption,
        GrCGPAssTree.StructureNo1,GrCGPAssTree.StructureNo2,GrCGPAssTree.StructureNo3,
        GrCGPAssTree.StructureNo4,GrCGPAssTree.StructureNo5,GrCGPAssTree.StructureNo6,
        GrCGPAssTree.StructureNo7,GrCGPAssTree.StructureNo8);
    */
    //end;
    //>>>> MODIFIED CODE:
    //begin
    /*
    #12..25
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
        if (GrUserLineTM.PageCompGoalPotStructTree = GrUserLineTM.PageCompGoalPotStructTree::read) or
           (GrUserLineTM.PageCompGoalPotStructTree = GrUserLineTM.PageCompGoalPotStructTree::blocked) then begin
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
        if (GrUserLineTM.PageCompGoalPotStructTree = GrUserLineTM.PageCompGoalPotStructTree::read) or
           (GrUserLineTM.PageCompGoalPotStructTree = GrUserLineTM.PageCompGoalPotStructTree::blocked) then begin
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
        if (GrUserLineTM.PageCompGoalPotStructTree = GrUserLineTM.PageCompGoalPotStructTree::read) or
           (GrUserLineTM.PageCompGoalPotStructTree = GrUserLineTM.PageCompGoalPotStructTree::blocked) then begin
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

