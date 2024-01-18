tableextension 50375 HIStableextension50375 extends "EmployeeToDo/TM"
{
    fields
    {

        //Unsupported feature: Property Insertion (NotBlank) on ""Line No."(Field 2)".


        //Unsupported feature: Property Modification (Data type) on "ToBeFinishedEmplGroupDescr(Field 5801)".


        //Unsupported feature: Property Modification (Data type) on "FinishedEmplGroupDescr(Field 5901)".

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
        if (GrUserLineTM.PageEmployeeToDo = GrUserLineTM.PageEmployeeToDo::read) or
           (GrUserLineTM.PageEmployeeToDo = GrUserLineTM.PageEmployeeToDo::blocked) then begin
          Error(TgError999);
        end;
      end;
    end;

    NewLineNumber;
    Rec."Line No." := GiLineNo;

    Rec.RecordDateModify := Today;
    Rec.RecordTimeModify := Time;
    Rec.RecordUserNoModify := UpperCase(UserId);
    */
    //end;
    //>>>> MODIFIED CODE:
    //begin
    /*
    #12..17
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
        if (GrUserLineTM.PageEmployeeToDo = GrUserLineTM.PageEmployeeToDo::read) or
           (GrUserLineTM.PageEmployeeToDo = GrUserLineTM.PageEmployeeToDo::blocked) then begin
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
        if (GrUserLineTM.PageEmployeeToDo = GrUserLineTM.PageEmployeeToDo::read) or
           (GrUserLineTM.PageEmployeeToDo = GrUserLineTM.PageEmployeeToDo::blocked) then begin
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


    //Unsupported feature: Code Modification on "NewLineNumber(PROCEDURE 1)".

    //procedure NewLineNumber();
    //Parameters and return type have not been exported.
    //>>>> ORIGINAL CODE:
    //begin
    /*
    GiLineNo := 1;
    GrEmplToDo.Reset;
    GrEmplToDo.SetRange(GrEmplToDo."Employee No.",Rec."Employee No.");
    if GrEmplToDo.Find('+') then begin
      GiLineNo := GrEmplToDo."Line No." + 1;
    end;
    */
    //end;
    //>>>> MODIFIED CODE:
    //begin
    /*
    #1..3
    if GrEmplToDo.FindLast then begin
      GiLineNo := GrEmplToDo."Line No." + 1;
    end;
    */
    //end;
}

