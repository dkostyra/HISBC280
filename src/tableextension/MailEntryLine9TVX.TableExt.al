tableextension 50358 "HISMailEntryLine9TVX" extends MailEntryLine9TVX
{
    fields
    {
        field(9990; HISRecordDateModify; Date)
        {
            Caption = 'RecordDateModify';
            DataClassification = CustomerContent;
            Editable = false;
        }
        field(9991; HISRecordTimeModify; Time)
        {
            Caption = 'RecordTimeModify';
            DataClassification = CustomerContent;
            Editable = false;
        }
        field(9992; HISRecordUserNoModify; Code[50])
        {
            Caption = 'RecordUserNoModify';
            DataClassification = CustomerContent;
            Editable = false;
            TableRelation = "User Setup"."User ID";
            ValidateTableRelation = false;
        }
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
        if (GrUserLineTM.PageCockpitControl = GrUserLineTM.PageCockpitControl::read) or
           (GrUserLineTM.PageCockpitControl = GrUserLineTM.PageCockpitControl::blocked) then begin
          Error(TgError999);
        end;
      end;
    end;
    */
    //end;
    //>>>> MODIFIED CODE:
    //begin
    /*
    Rec.RecordDateModify := Today;
    Rec.RecordTimeModify := Time;
    Rec.RecordUserNoModify := UpperCase(UserId);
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
    */
    //end;
    //>>>> MODIFIED CODE:
    //begin
    /*
    Rec.RecordDateModify := Today;
    Rec.RecordTimeModify := Time;
    Rec.RecordUserNoModify := UpperCase(UserId);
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
    */
    //end;
    //>>>> MODIFIED CODE:
    //begin
    /*
    Rec.RecordDateModify := Today;
    Rec.RecordTimeModify := Time;
    Rec.RecordUserNoModify := UpperCase(UserId);
    */
    //end;
}
