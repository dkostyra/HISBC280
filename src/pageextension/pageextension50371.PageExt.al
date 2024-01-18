pageextension 50371 HISpageextension50371 extends "Org.Group Lines Sub/T"
{
    layout
    {
        modify("Organization Value")
        {
            ApplicationArea = All;
        }
    }

    //Unsupported feature: Code Insertion on "OnInsertRecord".

    //trigger OnInsertRecord(BelowxRec: Boolean): Boolean
    //begin
    /*
    Rec.TestField(Rec."Organization Value");
    */
    //end;


    //Unsupported feature: Code Insertion on "OnModifyRecord".

    //trigger OnModifyRecord(): Boolean
    //begin
    /*
    Rec.TestField(Rec."Organization Value");
    */
    //end;
}

