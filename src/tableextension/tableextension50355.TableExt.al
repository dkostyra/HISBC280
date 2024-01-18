tableextension 50355 HIStableextension50355 extends "SelfServiceProcessLink/TM"
{
    fields
    {
        modify(RecordUserNoModify)
        {
            TableRelation = "User Line Vol.1/T"."User No.";
        }
    }

    //Unsupported feature: Code Insertion on "OnInsert".

    //trigger OnInsert()
    //begin
    /*
    Rec.RecordDateModify := Today;
    Rec.RecordTimeModify := Time;
    Rec.RecordUserNoModify := UpperCase(UserId);
    */
    //end;


    //Unsupported feature: Code Insertion on "OnModify".

    //trigger OnModify()
    //begin
    /*
    Rec.RecordDateModify := Today;
    Rec.RecordTimeModify := Time;
    Rec.RecordUserNoModify := UpperCase(UserId);
    */
    //end;


    //Unsupported feature: Code Insertion on "OnRename".

    //trigger OnRename()
    //begin
    /*
    Rec.RecordDateModify := Today;
    Rec.RecordTimeModify := Time;
    Rec.RecordUserNoModify := UpperCase(UserId);
    */
    //end;
}

