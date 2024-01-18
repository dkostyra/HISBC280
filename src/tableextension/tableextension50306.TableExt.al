tableextension 50306 HIStableextension50306 extends "TempVisionSetup/TM"
{
    fields
    {
        modify(AutoGenerateStatusHistory)
        {
            OptionCaption = ' ,NAPA,LESSOR';

            //Unsupported feature: Property Modification (OptionString) on "AutoGenerateStatusHistory(Field 5082)".

        }

        //Unsupported feature: Deletion (FieldCollection) on "TMAccessOnlyForTMUser(Field 5040)".

    }

    //Unsupported feature: Code Modification on "OnInsert".

    //trigger OnInsert()
    //>>>> ORIGINAL CODE:
    //begin
    /*
    if UpperCase(UserId) <> '' then begin
      GrUserLineTM.Reset;
      GrUserLineTM.SetRange(GrUserLineTM."User No.",UpperCase(UserId));
      if GrUserLineTM.Find('-') then begin
        if (GrUserLineTM.PageSetup = GrUserLineTM.PageSetup::read) or
           (GrUserLineTM.PageSetup = GrUserLineTM.PageSetup::blocked) then begin
          Error(TgError999);
        end;
      end;
      FilterGroup(4);
      Reset;
    end;

    Rec.RecordDateModify := Today;
    Rec.RecordTimeModify := Time;
    Rec.RecordUserNoModify := UpperCase(UserId);
    */
    //end;
    //>>>> MODIFIED CODE:
    //begin
    /*
    #14..16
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
        if (GrUserLineTM.PageSetup = GrUserLineTM.PageSetup::read) or
           (GrUserLineTM.PageSetup = GrUserLineTM.PageSetup::blocked) then begin
          Error(TgError999);
        end;
      end;
      FilterGroup(4);
      Reset;
    end;

    Rec.RecordDateModify := Today;
    Rec.RecordTimeModify := Time;
    Rec.RecordUserNoModify := UpperCase(UserId);
    */
    //end;
    //>>>> MODIFIED CODE:
    //begin
    /*
    #14..16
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
        if (GrUserLineTM.PageSetup = GrUserLineTM.PageSetup::read) or
           (GrUserLineTM.PageSetup = GrUserLineTM.PageSetup::blocked) then begin
          Error(TgError999);
        end;
      end;
      FilterGroup(4);
      Reset;
    end;

    Rec.RecordDateModify := Today;
    Rec.RecordTimeModify := Time;
    Rec.RecordUserNoModify := UpperCase(UserId);
    */
    //end;
    //>>>> MODIFIED CODE:
    //begin
    /*
    #14..16
    */
    //end;
}

