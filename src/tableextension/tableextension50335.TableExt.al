tableextension 50335 HIStableextension50335 extends "Transfer/T"
{
    fields
    {
        modify("User No. of Last Change")
        {
            TableRelation = "User Line Vol.1/T"."User No.";
        }

        //Unsupported feature: Property Modification (Data type) on ""Terminal Key"(Field 29)".

    }
}

