tableextension 50070 HIStableextension50070 extends "Job Planning Line"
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
            OptionCaption = 'Planning,Quote,Order,Completed,,,,,Lost';

            //Unsupported feature: Property Modification (OptionString) on "Status(Field 1048)".

            Description = 'KVS Extend Option with Lost';
        }
        field(90000; "HISJob No. Filter"; Code[20])
        {
            CalcFormula = Lookup ("Job Planning Line"."Job No." WHERE ("Job No." = FIELD ("Job No.")));
            Caption = 'Job No. Filter';
            Description = 'KVS001.stw';
            Editable = false;
            FieldClass = FlowField;
        }
    }
}

