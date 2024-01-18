tableextension 50303 HIStableextension50303 extends "CompGoalPotStructElement/TM"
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
        if (GrUserLineTM.PageCompGoalPotStructElement = GrUserLineTM.PageCompGoalPotStructElement::read) or
           (GrUserLineTM.PageCompGoalPotStructElement = GrUserLineTM.PageCompGoalPotStructElement::blocked) then begin
          Error(TgError999);
        end;
      end;
    end;

    GrSetupTM.Get('1');
    if GrSetupTM.CompGoalPotNumStructureLevels = 1 then begin
      GrCGPStructTree.Reset;
      GrCGPStructTree.SetRange(GrCGPStructTree.StructureNo1,Rec.StructureNo);
      if GrCGPStructTree.Find('-') then begin
        GrCGPStructTree.Delete;
      end;
    end;

    GrCGPGroupLine.Reset;
    if GrCGPGroupLine.Find('-') then begin
      repeat
        if (GrCGPGroupLine.StructureNo1 = Rec.StructureNo) and
           (GrCGPGroupLine.Type = Rec.CompGoalPotType) then begin
          Error(TgError001,GrCGPGroupLine.TableCaption,
            GrCGPGroupLine.StructureNo1,GrCGPGroupLine.StructureNo2,GrCGPGroupLine.StructureNo3);
        end;
        if (GrCGPGroupLine.StructureNo2 = Rec.StructureNo) and
           (GrCGPGroupLine.Type = Rec.CompGoalPotType) then begin
          Error(TgError001,GrCGPGroupLine.TableCaption,
            GrCGPGroupLine.StructureNo1,GrCGPGroupLine.StructureNo2,GrCGPGroupLine.StructureNo3);
        end;
        if (GrCGPGroupLine.StructureNo3 = Rec.StructureNo) and
           (GrCGPGroupLine.Type = Rec.CompGoalPotType) then begin
          Error(TgError001,GrCGPGroupLine.TableCaption,
            GrCGPGroupLine.StructureNo1,GrCGPGroupLine.StructureNo2,GrCGPGroupLine.StructureNo3);
        end;
        if (GrCGPGroupLine.StructureNo4 = Rec.StructureNo) and
           (GrCGPGroupLine.Type = Rec.CompGoalPotType) then begin
          Error(TgError001,GrCGPGroupLine.TableCaption,
            GrCGPGroupLine.StructureNo1,GrCGPGroupLine.StructureNo2,GrCGPGroupLine.StructureNo3);
        end;
        if (GrCGPGroupLine.StructureNo5 = Rec.StructureNo) and
           (GrCGPGroupLine.Type = Rec.CompGoalPotType) then begin
          Error(TgError001,GrCGPGroupLine.TableCaption,
            GrCGPGroupLine.StructureNo1,GrCGPGroupLine.StructureNo2,GrCGPGroupLine.StructureNo3);
        end;
        if (GrCGPGroupLine.StructureNo6 = Rec.StructureNo) and
           (GrCGPGroupLine.Type = Rec.CompGoalPotType) then begin
          Error(TgError001,GrCGPGroupLine.TableCaption,
            GrCGPGroupLine.StructureNo1,GrCGPGroupLine.StructureNo2,GrCGPGroupLine.StructureNo3);
        end;
        if (GrCGPGroupLine.StructureNo7 = Rec.StructureNo) and
           (GrCGPGroupLine.Type = Rec.CompGoalPotType) then begin
          Error(TgError001,GrCGPGroupLine.TableCaption,
            GrCGPGroupLine.StructureNo1,GrCGPGroupLine.StructureNo2,GrCGPGroupLine.StructureNo3);
        end;
        if (GrCGPGroupLine.StructureNo8 = Rec.StructureNo) and
           (GrCGPGroupLine.Type = Rec.CompGoalPotType) then begin
          Error(TgError001,GrCGPGroupLine.TableCaption,
            GrCGPGroupLine.StructureNo1,GrCGPGroupLine.StructureNo2,GrCGPGroupLine.StructureNo3);
        end;
      until GrCGPGroupLine.Next = 0;
    end;

    GrCGPStructTree.Reset;
    if GrCGPStructTree.Find('-') then begin
      repeat
        if (GrCGPStructTree.StructureNo1 = Rec.StructureNo) and
           (GrCGPStructTree.CompGoalPotType = Rec.CompGoalPotType) then begin
          Error(TgError001,GrCGPStructTree.TableCaption,
            GrCGPStructTree.StructureNo1,GrCGPStructTree.StructureNo2,GrCGPStructTree.StructureNo3);
        end;
        if (GrCGPStructTree.StructureNo2 = Rec.StructureNo) and
           (GrCGPStructTree.CompGoalPotType = Rec.CompGoalPotType) then begin
          Error(TgError001,GrCGPStructTree.TableCaption,
            GrCGPStructTree.StructureNo1,GrCGPStructTree.StructureNo2,GrCGPStructTree.StructureNo3);
        end;
        if (GrCGPStructTree.StructureNo3 = Rec.StructureNo) and
           (GrCGPStructTree.CompGoalPotType = Rec.CompGoalPotType) then begin
          Error(TgError001,GrCGPStructTree.TableCaption,
            GrCGPStructTree.StructureNo1,GrCGPStructTree.StructureNo2,GrCGPStructTree.StructureNo3);
        end;
        if (GrCGPStructTree.StructureNo4 = Rec.StructureNo) and
           (GrCGPStructTree.CompGoalPotType = Rec.CompGoalPotType) then begin
          Error(TgError001,GrCGPStructTree.TableCaption,
            GrCGPStructTree.StructureNo1,GrCGPStructTree.StructureNo2,GrCGPStructTree.StructureNo3);
        end;
        if (GrCGPStructTree.StructureNo5 = Rec.StructureNo) and
           (GrCGPStructTree.CompGoalPotType = Rec.CompGoalPotType) then begin
          Error(TgError001,GrCGPStructTree.TableCaption,
            GrCGPStructTree.StructureNo1,GrCGPStructTree.StructureNo2,GrCGPStructTree.StructureNo3);
        end;
        if (GrCGPStructTree.StructureNo6 = Rec.StructureNo) and
           (GrCGPStructTree.CompGoalPotType = Rec.CompGoalPotType) then begin
          Error(TgError001,GrCGPStructTree.TableCaption,
            GrCGPStructTree.StructureNo1,GrCGPStructTree.StructureNo2,GrCGPStructTree.StructureNo3);
        end;
        if (GrCGPStructTree.StructureNo7 = Rec.StructureNo) and
           (GrCGPStructTree.CompGoalPotType = Rec.CompGoalPotType) then begin
          Error(TgError001,GrCGPStructTree.TableCaption,
            GrCGPStructTree.StructureNo1,GrCGPStructTree.StructureNo2,GrCGPStructTree.StructureNo3);
        end;
        if (GrCGPStructTree.StructureNo8 = Rec.StructureNo) and
           (GrCGPStructTree.CompGoalPotType = Rec.CompGoalPotType) then begin
          Error(TgError001,GrCGPStructTree.TableCaption,
            GrCGPStructTree.StructureNo1,GrCGPStructTree.StructureNo2,GrCGPStructTree.StructureNo3);
        end;
      until GrCGPStructTree.Next = 0;
    end;

    GrCGPAssTemp.Reset;
    if GrCGPAssTemp.Find('-') then begin
      repeat
        if (GrCGPAssTemp.StructureNo1 = Rec.StructureNo) and
           (GrCGPAssTemp.CompGoalPotType = Rec.CompGoalPotType) then begin
          Error(TgError001,GrCGPAssTemp.TableCaption,
            GrCGPAssTemp.StructureNo1,GrCGPAssTemp.StructureNo2,GrCGPAssTemp.StructureNo3);
        end;
        if (GrCGPAssTemp.StructureNo2 = Rec.StructureNo) and
           (GrCGPAssTemp.CompGoalPotType = Rec.CompGoalPotType) then begin
          Error(TgError001,GrCGPAssTemp.TableCaption,
            GrCGPAssTemp.StructureNo1,GrCGPAssTemp.StructureNo2,GrCGPAssTemp.StructureNo3);
        end;
        if (GrCGPAssTemp.StructureNo3 = Rec.StructureNo) and
           (GrCGPAssTemp.CompGoalPotType = Rec.CompGoalPotType) then begin
          Error(TgError001,GrCGPAssTemp.TableCaption,
            GrCGPAssTemp.StructureNo1,GrCGPAssTemp.StructureNo2,GrCGPAssTemp.StructureNo3);
        end;
        if (GrCGPAssTemp.StructureNo4 = Rec.StructureNo) and
           (GrCGPAssTemp.CompGoalPotType = Rec.CompGoalPotType) then begin
          Error(TgError001,GrCGPAssTemp.TableCaption,
            GrCGPAssTemp.StructureNo1,GrCGPAssTemp.StructureNo2,GrCGPAssTemp.StructureNo3);
        end;
        if (GrCGPAssTemp.StructureNo5 = Rec.StructureNo) and
           (GrCGPAssTemp.CompGoalPotType = Rec.CompGoalPotType) then begin
          Error(TgError001,GrCGPAssTemp.TableCaption,
            GrCGPAssTemp.StructureNo1,GrCGPAssTemp.StructureNo2,GrCGPAssTemp.StructureNo3);
        end;
        if (GrCGPAssTemp.StructureNo6 = Rec.StructureNo) and
           (GrCGPAssTemp.CompGoalPotType = Rec.CompGoalPotType) then begin
          Error(TgError001,GrCGPAssTemp.TableCaption,
            GrCGPAssTemp.StructureNo1,GrCGPAssTemp.StructureNo2,GrCGPAssTemp.StructureNo3);
        end;
        if (GrCGPAssTemp.StructureNo7 = Rec.StructureNo) and
           (GrCGPAssTemp.CompGoalPotType = Rec.CompGoalPotType) then begin
          Error(TgError001,GrCGPAssTemp.TableCaption,
            GrCGPAssTemp.StructureNo1,GrCGPAssTemp.StructureNo2,GrCGPAssTemp.StructureNo3);
        end;
        if (GrCGPAssTemp.StructureNo8 = Rec.StructureNo) and
           (GrCGPAssTemp.CompGoalPotType = Rec.CompGoalPotType) then begin
          Error(TgError001,GrCGPAssTemp.TableCaption,
            GrCGPAssTemp.StructureNo1,GrCGPAssTemp.StructureNo2,GrCGPAssTemp.StructureNo3);
        end;
      until GrCGPAssTemp.Next = 0;
    end;

    GrJobCGPGroupLine.Reset;
    if GrJobCGPGroupLine.Find('-') then begin
      repeat
        if (GrJobCGPGroupLine.StructureNo1 = Rec.StructureNo) and
           (GrJobCGPGroupLine.Type = Rec.CompGoalPotType) then begin
          Error(TgError001,GrJobCGPGroupLine.TableCaption,
            GrJobCGPGroupLine.StructureNo1,GrJobCGPGroupLine.StructureNo2,GrJobCGPGroupLine.StructureNo3);
        end;
        if (GrJobCGPGroupLine.StructureNo2 = Rec.StructureNo) and
           (GrJobCGPGroupLine.Type = Rec.CompGoalPotType) then begin
          Error(TgError001,GrJobCGPGroupLine.TableCaption,
            GrJobCGPGroupLine.StructureNo1,GrJobCGPGroupLine.StructureNo2,GrJobCGPGroupLine.StructureNo3);
        end;
        if (GrJobCGPGroupLine.StructureNo3 = Rec.StructureNo) and
           (GrJobCGPGroupLine.Type = Rec.CompGoalPotType) then begin
          Error(TgError001,GrJobCGPGroupLine.TableCaption,
            GrJobCGPGroupLine.StructureNo1,GrJobCGPGroupLine.StructureNo2,GrJobCGPGroupLine.StructureNo3);
        end;
        if (GrJobCGPGroupLine.StructureNo4 = Rec.StructureNo) and
           (GrJobCGPGroupLine.Type = Rec.CompGoalPotType) then begin
          Error(TgError001,GrJobCGPGroupLine.TableCaption,
            GrJobCGPGroupLine.StructureNo1,GrJobCGPGroupLine.StructureNo2,GrJobCGPGroupLine.StructureNo3);
        end;
        if (GrJobCGPGroupLine.StructureNo5 = Rec.StructureNo) and
           (GrJobCGPGroupLine.Type = Rec.CompGoalPotType) then begin
          Error(TgError001,GrJobCGPGroupLine.TableCaption,
            GrJobCGPGroupLine.StructureNo1,GrJobCGPGroupLine.StructureNo2,GrJobCGPGroupLine.StructureNo3);
        end;
        if (GrJobCGPGroupLine.StructureNo6 = Rec.StructureNo) and
           (GrJobCGPGroupLine.Type = Rec.CompGoalPotType) then begin
          Error(TgError001,GrJobCGPGroupLine.TableCaption,
            GrJobCGPGroupLine.StructureNo1,GrJobCGPGroupLine.StructureNo2,GrJobCGPGroupLine.StructureNo3);
        end;
        if (GrJobCGPGroupLine.StructureNo7 = Rec.StructureNo) and
           (GrJobCGPGroupLine.Type = Rec.CompGoalPotType) then begin
          Error(TgError001,GrJobCGPGroupLine.TableCaption,
            GrJobCGPGroupLine.StructureNo1,GrJobCGPGroupLine.StructureNo2,GrJobCGPGroupLine.StructureNo3);
        end;
        if (GrJobCGPGroupLine.StructureNo8 = Rec.StructureNo) and
           (GrJobCGPGroupLine.Type = Rec.CompGoalPotType) then begin
          Error(TgError001,GrJobCGPGroupLine.TableCaption,
            GrJobCGPGroupLine.StructureNo1,GrJobCGPGroupLine.StructureNo2,GrJobCGPGroupLine.StructureNo3);
        end;
      until GrJobCGPGroupLine.Next = 0;
    end;

    GrEmplCGPGroupLine.Reset;
    if GrEmplCGPGroupLine.Find('-') then begin
      repeat
        if (GrEmplCGPGroupLine.StructureNo1 = Rec.StructureNo) and
           (GrEmplCGPGroupLine.Type = Rec.CompGoalPotType) then begin
          Error(TgError001,GrEmplCGPGroupLine.TableCaption,
            GrEmplCGPGroupLine.StructureNo1,GrEmplCGPGroupLine.StructureNo2,GrEmplCGPGroupLine.StructureNo3);
        end;
        if (GrEmplCGPGroupLine.StructureNo2 = Rec.StructureNo) and
           (GrEmplCGPGroupLine.Type = Rec.CompGoalPotType) then begin
          Error(TgError001,GrEmplCGPGroupLine.TableCaption,
            GrEmplCGPGroupLine.StructureNo1,GrEmplCGPGroupLine.StructureNo2,GrEmplCGPGroupLine.StructureNo3);
        end;
        if (GrEmplCGPGroupLine.StructureNo3 = Rec.StructureNo) and
           (GrEmplCGPGroupLine.Type = Rec.CompGoalPotType) then begin
          Error(TgError001,GrEmplCGPGroupLine.TableCaption,
            GrEmplCGPGroupLine.StructureNo1,GrEmplCGPGroupLine.StructureNo2,GrEmplCGPGroupLine.StructureNo3);
        end;
        if (GrEmplCGPGroupLine.StructureNo4 = Rec.StructureNo) and
           (GrEmplCGPGroupLine.Type = Rec.CompGoalPotType) then begin
          Error(TgError001,GrEmplCGPGroupLine.TableCaption,
            GrEmplCGPGroupLine.StructureNo1,GrEmplCGPGroupLine.StructureNo2,GrEmplCGPGroupLine.StructureNo3);
        end;
        if (GrEmplCGPGroupLine.StructureNo5 = Rec.StructureNo) and
           (GrEmplCGPGroupLine.Type = Rec.CompGoalPotType) then begin
          Error(TgError001,GrEmplCGPGroupLine.TableCaption,
            GrEmplCGPGroupLine.StructureNo1,GrEmplCGPGroupLine.StructureNo2,GrEmplCGPGroupLine.StructureNo3);
        end;
        if (GrEmplCGPGroupLine.StructureNo6 = Rec.StructureNo) and
           (GrEmplCGPGroupLine.Type = Rec.CompGoalPotType) then begin
          Error(TgError001,GrEmplCGPGroupLine.TableCaption,
            GrEmplCGPGroupLine.StructureNo1,GrEmplCGPGroupLine.StructureNo2,GrEmplCGPGroupLine.StructureNo3);
        end;
        if (GrEmplCGPGroupLine.StructureNo7 = Rec.StructureNo) and
           (GrEmplCGPGroupLine.Type = Rec.CompGoalPotType) then begin
          Error(TgError001,GrEmplCGPGroupLine.TableCaption,
            GrEmplCGPGroupLine.StructureNo1,GrEmplCGPGroupLine.StructureNo2,GrEmplCGPGroupLine.StructureNo3);
        end;
        if (GrEmplCGPGroupLine.StructureNo8 = Rec.StructureNo) and
           (GrEmplCGPGroupLine.Type = Rec.CompGoalPotType) then begin
          Error(TgError001,GrEmplCGPGroupLine.TableCaption,
            GrEmplCGPGroupLine.StructureNo1,GrEmplCGPGroupLine.StructureNo2,GrEmplCGPGroupLine.StructureNo3);
        end;
      until GrEmplCGPGroupLine.Next = 0;
    end;
    */
    //end;
    //>>>> MODIFIED CODE:
    //begin
    /*
    #12..249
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
        if (GrUserLineTM.PageCompGoalPotStructElement = GrUserLineTM.PageCompGoalPotStructElement::read) or
           (GrUserLineTM.PageCompGoalPotStructElement = GrUserLineTM.PageCompGoalPotStructElement::blocked) then begin
          Error(TgError999);
        end;
      end;
    end;

    GrSetupTM.Get('1');
    if GrSetupTM.CompGoalPotNumStructureLevels = 1 then begin
      GrCGPStructTree.Reset;
      GrCGPStructTree.SetRange(GrCGPStructTree.StructureNo1,Rec.StructureNo);
      if not GrCGPStructTree.Find('-') then begin
        GrCGPStructTree.StructureNo1 := Rec.StructureNo;
        GrCGPStructTree.Structure1Description := Rec.Description;
        GrCGPStructTree.Description := Rec.Description;
        GrCGPStructTree.Description2 := Rec.Description2;
        GrCGPStructTree.CompGoalPotType := Rec.CompGoalPotType;
        GrCGPStructTree.Insert;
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
    #12..28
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
        if (GrUserLineTM.PageCompGoalPotStructElement = GrUserLineTM.PageCompGoalPotStructElement::read) or
           (GrUserLineTM.PageCompGoalPotStructElement = GrUserLineTM.PageCompGoalPotStructElement::blocked) then begin
          Error(TgError999);
        end;
      end;
    end;

    GrSetupTM.Get('1');
    if GrSetupTM.CompGoalPotNumStructureLevels = 1 then begin
      GrCGPStructTree.Reset;
      GrCGPStructTree.SetRange(GrCGPStructTree.StructureNo1,Rec.StructureNo);
      if GrCGPStructTree.Find('-') then begin
        GrCGPStructTree.StructureNo1 := Rec.StructureNo;
        GrCGPStructTree.Structure1Description := Rec.Description;
        GrCGPStructTree.Description := Rec.Description;
        GrCGPStructTree.Description2 := Rec.Description2;
        GrCGPStructTree.CompGoalPotType := Rec.CompGoalPotType;
        GrCGPStructTree.Modify;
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
    #12..28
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
        if (GrUserLineTM.PageCompGoalPotStructElement = GrUserLineTM.PageCompGoalPotStructElement::read) or
           (GrUserLineTM.PageCompGoalPotStructElement = GrUserLineTM.PageCompGoalPotStructElement::blocked) then begin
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

