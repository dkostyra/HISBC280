tableextension 50337 HIStableextension50337 extends "Order Entry/T"
{
    fields
    {
        modify("TP/User No.")
        {
            TableRelation = "User Line Vol.1/T"."User No.";
        }
        modify("User No.")
        {
            TableRelation = "User Line Vol.1/T"."User No.";
        }
        modify("Correction by")
        {
            TableRelation = "User Line Vol.1/T"."User No.";
        }
        modify("Application by")
        {
            TableRelation = "User Line Vol.1/T"."User No.";
        }
        modify("Approved by")
        {
            TableRelation = "User Line Vol.1/T"."User No.";
        }
        modify("Posted by")
        {
            TableRelation = "User Line Vol.1/T"."User No.";
        }
    }

    //Unsupported feature: Code Modification on "NewLineNumber(PROCEDURE 1)".

    //procedure NewLineNumber();
    //Parameters and return type have not been exported.
    //>>>> ORIGINAL CODE:
    //begin
    /*
    GiLineNo := 1;
    GrOrderEntry1.Reset;
    GrOrderEntry1.SetRange(GrOrderEntry1."Employee No.","Employee No.");
    if GrOrderEntry1.Find('+') then begin
      GiLineNo := GrOrderEntry1."Line No." + 1;
    end;
    */
    //end;
    //>>>> MODIFIED CODE:
    //begin
    /*
    #1..3
    if GrOrderEntry1.FindLast then begin
      GiLineNo := GrOrderEntry1."Line No." + 1;
    end;
    */
    //end;

    //Unsupported feature: Property Deletion (LookupPageID).


    //Unsupported feature: Property Deletion (DrillDownPageID).

}

