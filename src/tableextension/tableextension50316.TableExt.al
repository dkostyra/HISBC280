tableextension 50316 HIStableextension50316 extends "Time Object/T"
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
    GrEmployee.Reset;
    GrEmployee.SetRange(GrEmployee."Time Object No.","No.");
    if GrEmployee.Find('-') then
      Error(TgError001,GrEmployee.TableCaption,GrEmployee."No.");

    GrTObjLine.Reset;
    GrTObjLine.SetRange(GrTObjLine."Time Object No.","No.");
    if GrTObjLine.Find('-') then begin
      repeat
        GrTObjLine.DeleteAll;
      until GrTObjLine.Next = 0;
    end;
    */
    //end;
    //>>>> MODIFIED CODE:
    //begin
    /*
    #1..8
      GrTObjLine.DeleteAll;
    end;
    */
    //end;
}

