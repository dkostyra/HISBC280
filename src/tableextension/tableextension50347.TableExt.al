tableextension 50347 HIStableextension50347 extends "CockpitControl/TM"
{
    fields
    {

        //Unsupported feature: Deletion (FieldCollection) on "Recipient1EmployeeNo(Field 7300)".


        //Unsupported feature: Deletion (FieldCollection) on "Recipient1EmployeeName(Field 7301)".


        //Unsupported feature: Deletion (FieldCollection) on "Recipient2EmployeeNo(Field 7350)".


        //Unsupported feature: Deletion (FieldCollection) on "Recipient2EmployeeName(Field 7351)".


        //Unsupported feature: Deletion (FieldCollection) on "RecipientAutoCreateMessage(Field 7370)".

    }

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

    GrSetupCockLine.Reset;
    GrSetupCockLine.SetRange(GrSetupCockLine.CockpitControlNo,Rec."No.");
    if GrSetupCockLine.Find('-') then
      Error(TgError001,GrSetupCockLine.TableCaption,GrSetupCockLine."Setup No.",GrSetupCockLine."Line No.");

    GrUserCockLine.Reset;
    GrUserCockLine.SetRange(GrUserCockLine.CockpitControlNo,Rec."No.");
    if GrUserCockLine.Find('-') then
      Error(TgError001,GrUserCockLine.TableCaption,GrUserCockLine."User No.",GrUserCockLine."Line No.");
    */
    //end;
    //>>>> MODIFIED CODE:
    //begin
    /*
    #12..20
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

