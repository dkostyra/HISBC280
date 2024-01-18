tableextension 50300 HIStableextension50300 extends "UserLine/TM"
{
    fields
    {
        modify("User No.")
        {
            TableRelation = "User Line Vol.1/T"."User No.";
        }
        modify(RepQualificationList)
        {
            Caption = 'Rep Qualification-List';
        }

        //Unsupported feature: Property Deletion (ValidateTableRelation) on ""User No."(Field 1)".

        field(6330; HISPageQualificationMatrix; Option)
        {
            Caption = 'PageQualificationMatrix';
            OptionCaption = 'read/write,read,blocked';
            OptionMembers = "read/write",read,blocked;
        }
    }


    //Unsupported feature: Code Insertion (VariableCollection) on "OnDelete".

    //trigger (Variable: LbFlag)()
    //Parameters and return type have not been exported.
    //begin
    /*
    */
    //end;


    //Unsupported feature: Code Modification on "OnDelete".

    //trigger OnDelete()
    //>>>> ORIGINAL CODE:
    //begin
    /*
    GrUserCock.Reset;
    GrUserCock.SetRange(GrUserCock."User No.",Rec."User No.");
    if GrUserCock.Find('-') then begin
      repeat
        GrUserCock.DeleteAll;
      until GrUserCock.Next = 0;
    end;
    */
    //end;
    //>>>> MODIFIED CODE:
    //begin
    /*
    #1..3
      GrUserCock.DeleteAll;
    end;
    */
    //end;

    var
        LbFlag: Boolean;

    var
        TgError001: Label 'This user is still assigned as template at other users and cannot be deleted - this assignment has to be deleted first';
}

