pageextension 50377 HISpageextension50377 extends "Time Account Group Lines Sub/T"
{
    layout
    {
        modify("Time Account No.")
        {
            ApplicationArea = All;
        }
        modify("Time Account Descr.")
        {
            ApplicationArea = All;
        }
        modify("Time Account Descr. 2")
        {
            ApplicationArea = All;
        }

        //Unsupported feature: Code Modification on ""Time Account No."(Control 2).OnValidate".

        //trigger "(Control 2)()
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        CalcFields("Time Account Descr.");
        CalcFields("Time Account Descr. 2");
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        Rec.CalcFields(Rec."Time Account Descr.");
        Rec.CalcFields(Rec."Time Account Descr. 2");
        */
        //end;
    }


    //Unsupported feature: Code Insertion on "OnInsertRecord".

    //trigger OnInsertRecord(BelowxRec: Boolean): Boolean
    //begin
    /*
    Rec.TestField(Rec."Time Account No.");
    */
    //end;


    //Unsupported feature: Code Insertion on "OnModifyRecord".

    //trigger OnModifyRecord(): Boolean
    //begin
    /*
    Rec.TestField(Rec."Time Account No.");
    */
    //end;
}

