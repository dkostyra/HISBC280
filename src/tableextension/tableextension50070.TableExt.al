tableextension 50070 "HISJob Planning Line" extends "Job Planning Line"
{
    // #1..11
    //
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-11-09  stw     153          Extend Status with Lost (Because it is filled from job-status)
    //                         195          New Field 90000 "Job No. Filter" Code20
    fields
    {
        modify(Status)
        {
            //Unsupported feature: Property Modification (OptionString) on "Status(Field 1048)".

            Description = 'KVS Extend Option with Lost';
            OptionCaption = 'Planning,Quote,Order,Completed,,,,,Lost';
        }

    }
}
