pageextension 50387 HISpageextension50387 extends "Time Object Sub/T"
{
    layout
    {
        modify("Day Object No.")
        {
            ApplicationArea = All;
        }
        modify("Day Object Description")
        {
            ApplicationArea = All;
        }
        modify("Alternative No.")
        {
            ApplicationArea = All;
        }
        modify("Alternative Description")
        {
            ApplicationArea = All;
        }
        modify("Line No.")
        {
            ApplicationArea = All;
        }
        modify(Week)
        {
            ApplicationArea = All;
        }
        modify(Weekday)
        {
            ApplicationArea = All;
        }
        modify("Target Hrs. Day")
        {
            ApplicationArea = All;
        }
        modify("Target Hrs. Sum")
        {
            ApplicationArea = All;
        }
        modify("Day Object No. Plan B")
        {
            ApplicationArea = All;
        }
        modify("Day Object Description Plan B")
        {
            ApplicationArea = All;
        }
    }

    //Unsupported feature: Code Modification on "OnNewRecord".

    //trigger OnNewRecord(BelowxRec: Boolean)
    //>>>> ORIGINAL CODE:
    //begin
    /*
    LiLineNumber := 0;
    GrTObjLine1.Reset;
    GrTObjLine1.SetRange(GrTObjLine1."Time Object No.","Time Object No.");
    if GrTObjLine1.Find('+') then begin
      LiLineNumber := GrTObjLine1."Line No.";
    end;
    "Line No." := LiLineNumber + 10000;
    */
    //end;
    //>>>> MODIFIED CODE:
    //begin
    /*
    #1..3
    if GrTObjLine1.FindLast then begin
    #5..7
    */
    //end;
}

