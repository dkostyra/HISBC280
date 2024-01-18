tableextension 50312 HIStableextension50312 extends "Time Account Group/T"
{

    //Unsupported feature: Code Modification on "OnDelete".

    //trigger OnDelete()
    //>>>> ORIGINAL CODE:
    //begin
    /*
    GrTimeAcc.Reset;
    GrTimeAcc.SetRange(GrTimeAcc."TA Gr. No. Pub. Holiday Filter","No.");
    if GrTimeAcc.Find('-') then
    #4..34
    GrTAGrLine.Reset;
    GrTAGrLine.SetRange(GrTAGrLine."Time Account Group No.","No.");
    if GrTAGrLine.Find('-') then begin
      repeat
        GrTAGrLine.DeleteAll;
      until GrTAGrLine.Next = 0;
    end;
    */
    //end;
    //>>>> MODIFIED CODE:
    //begin
    /*
    #1..37
      GrTAGrLine.DeleteAll;
    end;
    */
    //end;
}

