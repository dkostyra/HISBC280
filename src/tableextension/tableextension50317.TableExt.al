tableextension 50317 HIStableextension50317 extends "Alternative/T"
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
    GrTObjLine.Reset;
    GrTObjLine.SetRange(GrTObjLine."Alternative No.","No.");
    if GrTObjLine.Find('-') then
      Error(TgError001,GrTObjLine.TableCaption,GrTObjLine."Time Object No.");

    GrAlterLine.Reset;
    GrAlterLine.SetRange(GrAlterLine."Alternative No.","No.");
    if GrAlterLine.Find('-') then begin
      repeat
        GrAlterLine.DeleteAll;
      until GrAlterLine.Next = 0;
    end;
    */
    //end;
    //>>>> MODIFIED CODE:
    //begin
    /*
    #1..8
      GrAlterLine.DeleteAll;
    end;
    */
    //end;
}

