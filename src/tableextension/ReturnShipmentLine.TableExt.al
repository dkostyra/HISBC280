tableextension 50104 "HISReturn Shipment Line" extends "Return Shipment Line"
{
    // #1..97
    //
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-11-10  stw     195          New Field 90000 "Job No. Filter" Code20
    //                                      Vendor Item No. Length 30
    fields
    {
        modify("Vendor Item No.")
        {
            //Unsupported feature: Property Modification (Data type) on ""Vendor Item No."(Field 70)".

            Description = 'HIS: Extend to 30';
        }

    }
}
