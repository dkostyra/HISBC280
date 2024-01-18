tableextension 50367 HIStableextension50367 extends "SetupCockpit/TM"
{
    fields
    {
        modify(RelFemaleMale)
        {

            //Unsupported feature: Property Modification (Name) on "RelFemaleMale(Field 9510)".

            Caption = 'RelFemaleMaleDiverse';
        }

        //Unsupported feature: Deletion (FieldCollection) on "INSenderEmployeeNo(Field 5000)".


        //Unsupported feature: Deletion (FieldCollection) on "INSenderEmployeeName(Field 5001)".


        //Unsupported feature: Deletion (FieldCollection) on "INSenderCreatedDate(Field 5002)".


        //Unsupported feature: Deletion (FieldCollection) on "INSenderCreatedTime(Field 5003)".


        //Unsupported feature: Deletion (FieldCollection) on "INSenderMessage(Field 5004)".


        //Unsupported feature: Deletion (FieldCollection) on "INSenderPriority(Field 5005)".


        //Unsupported feature: Deletion (FieldCollection) on "INSenderToFinishToDate(Field 5006)".


        //Unsupported feature: Deletion (FieldCollection) on "INSenderToFinishToTime(Field 5007)".


        //Unsupported feature: Deletion (FieldCollection) on "INRecipientProcessingType(Field 5008)".


        //Unsupported feature: Deletion (FieldCollection) on "INRecipientRead(Field 5009)".


        //Unsupported feature: Deletion (FieldCollection) on "INRecipientInProcessing(Field 5010)".


        //Unsupported feature: Deletion (FieldCollection) on "INRecipientComment(Field 5011)".


        //Unsupported feature: Deletion (FieldCollection) on "INRecipientFinished(Field 5012)".


        //Unsupported feature: Deletion (FieldCollection) on "INRecipientDeleted(Field 5013)".


        //Unsupported feature: Deletion (FieldCollection) on "INRecipientDeletedShown(Field 5014)".


        //Unsupported feature: Deletion (FieldCollection) on "INRecipientAutoCreateMessage(Field 5015)".


        //Unsupported feature: Deletion (FieldCollection) on "INProcessingEmployeeNo(Field 5016)".


        //Unsupported feature: Deletion (FieldCollection) on "INProcessingEmployeeName(Field 5017)".


        //Unsupported feature: Deletion (FieldCollection) on "OUTRecipientEmployeeNo(Field 5100)".


        //Unsupported feature: Deletion (FieldCollection) on "OUTSenderProcessingType(Field 5101)".


        //Unsupported feature: Deletion (FieldCollection) on "OUTSenderCreatedDate(Field 5102)".


        //Unsupported feature: Deletion (FieldCollection) on "OUTSenderCreatedTime(Field 5103)".


        //Unsupported feature: Deletion (FieldCollection) on "OUTSenderMessage(Field 5104)".


        //Unsupported feature: Deletion (FieldCollection) on "OUTSenderPriority(Field 5105)".


        //Unsupported feature: Deletion (FieldCollection) on "OUTSenderToFinishToDate(Field 5106)".


        //Unsupported feature: Deletion (FieldCollection) on "OUTSenderToFinishToTime(Field 5107)".


        //Unsupported feature: Deletion (FieldCollection) on "OUTRecipientEmployeeName(Field 5108)".


        //Unsupported feature: Deletion (FieldCollection) on "OUTRecipientRead(Field 5109)".


        //Unsupported feature: Deletion (FieldCollection) on "OUTRecipientInProcessing(Field 5110)".


        //Unsupported feature: Deletion (FieldCollection) on "OUTRecipientComment(Field 5111)".


        //Unsupported feature: Deletion (FieldCollection) on "OUTRecipientFinished(Field 5112)".


        //Unsupported feature: Deletion (FieldCollection) on "OUTRecipientDeleted(Field 5113)".


        //Unsupported feature: Deletion (FieldCollection) on "OUTRecipientDeletedShown(Field 5114)".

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

