tableextension 50321 HIStableextension50321 extends "Time Grid/T"
{
    fields
    {
        field(6; HISHide; Boolean)
        {
            Caption = 'Hide';
        }
    }


    //Unsupported feature: Code Modification on "OnDelete".

    //trigger OnDelete()
    //>>>> ORIGINAL CODE:
    //begin
    /*
    GrCASE.Reset;
    GrCASE.SetRange(GrCASE."Then Time Grid No./Overtime","No.");
    if GrCASE.Find('-') then
    #4..60
    GrTGridLine.Reset;
    GrTGridLine.SetRange(GrTGridLine."Time Grid No.","No.");
    if GrTGridLine.Find('-') then begin
      repeat
        GrTGridLine.DeleteAll;
      until GrTGridLine.Next = 0;
    end;
    */
    //end;
    //>>>> MODIFIED CODE:
    //begin
    /*
    #1..63
      GrTGridLine.DeleteAll;
    end;
    */
    //end;
}

