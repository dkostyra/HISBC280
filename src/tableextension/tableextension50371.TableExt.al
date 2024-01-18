tableextension 50371 HIStableextension50371 extends "EmployeePropGroup/TM"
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

    GrEmplPropGroupLine.Reset;
    GrEmplPropGroupLine.SetRange(GrEmplPropGroupLine."Employee No.",Rec."Employee No.");
    GrEmplPropGroupLine.SetRange(GrEmplPropGroupLine.PropertyGroupNo,Rec.PropertyGroupNo);
    GrEmplPropGroupLine.SetRange(GrEmplPropGroupLine.PropertyGroupLineNo,Rec.PropertyGroupLineNo);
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
    #12..16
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

