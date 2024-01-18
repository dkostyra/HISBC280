tableextension 50328 HIStableextension50328 extends "Time Planning/T"
{
    fields
    {
        modify("TP/User No. of Last Change")
        {
            TableRelation = "User Line Vol.1/T"."User No.";
        }
        modify("User No. of Last Change")
        {
            TableRelation = "User Line Vol.1/T"."User No.";
        }
        modify("TC/User No. of Last Change")
        {
            TableRelation = "User Line Vol.1/T"."User No.";
        }
        modify("DS/User No. Balance calc.")
        {
            TableRelation = "User Line Vol.1/T"."User No.";
        }

        //Unsupported feature: Property Modification (Data type) on "Weekday(Field 90)".

    }
}

