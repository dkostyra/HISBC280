tableextension 50162 HIStableextension50162 extends "KVSPSAJobDimValueReportBuffer"
{
    // #1..19
    // 
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-11-15  stw     153          Extend Status with Lost
    fields
    {
        modify("Job Status")
        {
            OptionCaption = 'Planning,Quote,Order,Completed,,,,,Lost';

            //Unsupported feature: Property Modification (OptionString) on ""Job Status"(Field 12)".

            Description = 'KVS: Extend with StatusLost';
        }
    }
}

