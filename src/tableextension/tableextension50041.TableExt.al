tableextension 50041 HIStableextension50041 extends "Resource Cost"
{
    // #1..29
    // 
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-11-08  stw     54           Some Fields Editable No
    fields
    {
        modify("Unit Cost")
        {
            Description = 'PSA009: Caption changed, KVS Editable No';

            //Unsupported feature: Property Insertion (Editable) on ""Unit Cost"(Field 6)".

        }
        modify("Indirect Cost %")
        {
            Description = 'KVS Editable FALSE';

            //Unsupported feature: Property Insertion (Editable) on ""Indirect Cost %"(Field 5025989)".

        }


        //Unsupported feature: Code Insertion on ""Direct Unit Cost"(Field 5)".

        //trigger OnValidate()
        //Parameters and return type have not been exported.
        //begin
        /*
        // START KVS001.stw
        Validate("Indirect Cost %");
        // STOP KVS001.stw
        */
        //end;
    }
}

