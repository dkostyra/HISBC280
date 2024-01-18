tableextension 50309 HIStableextension50309 extends "Organization Group/T"
{
    fields
    {
        modify("User No. of Last Change")
        {
            TableRelation = "User Line Vol.1/T"."User No.";
        }
    }

    //Unsupported feature: Code Modification on "OnDelete".

    //trigger OnDelete()
    //>>>> ORIGINAL CODE:
    //begin
    /*
    if "Processing Type" = "Processing Type"::"Organization Groups" then begin
      GrUserLine.Reset;
      GrUserLine.SetRange(GrUserLine."Org-Group No. 1","No.");
    #4..12
    GrOrgGrLine.Reset;
    GrOrgGrLine.SetRange(GrOrgGrLine."Organization Group No.","No.");
    if GrOrgGrLine.Find('-') then begin
      repeat
        GrOrgGrLine.DeleteAll;
      until GrOrgGrLine.Next = 0;
    end;
    */
    //end;
    //>>>> MODIFIED CODE:
    //begin
    /*
    #1..15
      GrOrgGrLine.DeleteAll;
    end;
    */
    //end;


    //Unsupported feature: Property Modification (Subtype) on "GrUserLine(Variable 1113500000)".

    //var
    //>>>> ORIGINAL VALUE:
    //GrUserLine : "User Line/T";
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //GrUserLine : "User Line Vol.1/T";
    //Variable type has not been exported.
}

