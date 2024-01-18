tableextension 50314 HIStableextension50314 extends "Algorithm/T"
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
    GrCASE.SetRange("Algorithm No. (5)","No.");
    if GrCASE.Find('-') then
    #4..13
    GrAlgoLine.Reset;
    GrAlgoLine.SetRange(GrAlgoLine."Algorithm No.",Rec."No.");
    if GrAlgoLine.Find('-') then begin
      repeat
        GrAlgoLine.DeleteAll;
      until GrAlgoLine.Next = 0;
    end;
    */
    //end;
    //>>>> MODIFIED CODE:
    //begin
    /*
    #1..16
      GrAlgoLine.DeleteAll;
    end;
    */
    //end;
}

