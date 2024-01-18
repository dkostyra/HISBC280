tableextension 50310 HIStableextension50310 extends "EmployeeComplaint/TM"
{

    //Unsupported feature: Code Modification on "OnInsert".

    //trigger OnInsert()
    //>>>> ORIGINAL CODE:
    //begin
    /*
    if UpperCase(UserId) <> '' then begin
      GrUserLineTM.Reset;
      GrUserLineTM.SetRange(GrUserLineTM."User No.",UpperCase(UserId));
      if GrUserLineTM.Find('-') then begin
        if (GrUserLineTM.PageEmployeeComplaints = GrUserLineTM.PageEmployeeComplaints::read) or
           (GrUserLineTM.PageEmployeeComplaints = GrUserLineTM.PageEmployeeComplaints::blocked) then begin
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
        if (GrUserLineTM.PageEmployeeComplaints = GrUserLineTM.PageEmployeeComplaints::read) or
           (GrUserLineTM.PageEmployeeComplaints = GrUserLineTM.PageEmployeeComplaints::blocked) then begin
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
        if (GrUserLineTM.PageEmployeeComplaints = GrUserLineTM.PageEmployeeComplaints::read) or
           (GrUserLineTM.PageEmployeeComplaints = GrUserLineTM.PageEmployeeComplaints::blocked) then begin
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
    GrEmplComplaint.Reset;
    GrEmplComplaint.SetRange(GrEmplComplaint."Employee No.","Employee No.");
    if GrEmplComplaint.Find('+') then begin
      GiLineNo := GrEmplComplaint."Line No." + 1;
    end;
    */
    //end;
    //>>>> MODIFIED CODE:
    //begin
    /*
    #1..3
    if GrEmplComplaint.FindLast then begin
      GiLineNo := GrEmplComplaint."Line No." + 1;
    end;
    */
    //end;
}

