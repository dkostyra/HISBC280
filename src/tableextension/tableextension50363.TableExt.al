tableextension 50363 HIStableextension50363 extends "PropertyGroup/TM"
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
    GrProperty.SetRange(GrProperty.WorkingProgPropGroupNo,Rec.PropertyGroupNo);
    if GrProperty.Find('-') then
      Error(TgError002,GrProperty.TableCaption,GrProperty."No.",GrProperty."Line No.");

    GrJobPropGroup.Reset;
    GrJobPropGroup.SetRange(GrJobPropGroup.PropertyGroupNo,Rec.PropertyGroupNo);
    if GrJobPropGroup.Find('-') then
      Error(TgError002,GrJobPropGroup.TableCaption,GrJobPropGroup.JobDescriptionNo,GrJobPropGroup.JobDescriptionLineNo);

    GrEmplControl.Reset;
    GrEmplControl.SetRange(GrEmplControl.PropertyGroupNo,Rec.PropertyGroupNo);
    if GrEmplControl.Find('-') then
      Error(TgError002,GrEmplControl.TableCaption,GrEmplControl."Employee No.",GrEmplControl."Line No.");

    GrEmplControlAdditive.Reset;
    GrEmplControlAdditive.SetRange(GrEmplControlAdditive.WorkingProgPropGroupNo,Rec.PropertyGroupNo);
    if GrEmplControlAdditive.Find('-') then
      Error(TgError002,GrEmplControlAdditive.TableCaption,GrEmplControlAdditive."Employee No.",GrEmplControlAdditive."Line No.");

    GrEmplPropGroup.Reset;
    GrEmplPropGroup.SetRange(GrEmplPropGroup.PropertyGroupNo,Rec.PropertyGroupNo);
    if GrEmplPropGroup.Find('-') then
      Error(TgError001,GrEmplPropGroup.TableCaption,GrEmplPropGroup."Employee No.");

    GrPropGroupLine.Reset;
    GrPropGroupLine.SetRange(GrPropGroupLine.PropertyGroupNo,Rec.PropertyGroupNo);
    if GrPropGroupLine.Find('-') then begin
      repeat
        GrPropGroupLine.DeleteAll;
      until GrPropGroupLine.Next = 0;
    end;
    */
    //end;
    //>>>> MODIFIED CODE:
    //begin
    /*
    #12..39
      GrPropGroupLine.DeleteAll;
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

