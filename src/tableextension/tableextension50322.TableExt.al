tableextension 50322 HIStableextension50322 extends "Rounding Group/T"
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
    if GrSetup.Get('1') then begin
      if (GrSetup."TP/Def. Rounding Group No." = Rec."No.") then
        Error(TgError001,GrSetup.TableCaption,GrSetup."GE/No.");
    #4..15
    GrRoundGrLine.Reset;
    GrRoundGrLine.SetRange(GrRoundGrLine."Rounding Group No.",Rec."No.");
    if GrRoundGrLine.Find('-') then begin
      repeat
        GrRoundGrLine.DeleteAll;
      until GrRoundGrLine.Next = 0;
    end;
    */
    //end;
    //>>>> MODIFIED CODE:
    //begin
    /*
    #1..18
      GrRoundGrLine.DeleteAll;
    end;
    */
    //end;
}

