tableextension 50109 HIStableextension50109 extends "My Job"
{
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-11-15  stw     195          New Field 90000 "Job No. Filter" Code20
    //                                      Extend Status with Lost
    fields
    {
        modify(Status)
        {
            //Unsupported feature: Property Modification (OptionString) on "Status(Field 5)".

            Description = 'KVS: Extend Status with Lost';
            OptionCaption = 'Planning,Quote,Open,Completed,,,,,Lost';
        }
        field(90000; "HISJob No. Filter"; Code[20])
        {
            CalcFormula = lookup("My Job"."Job No." where("Job No." = field("Job No.")));
            Caption = 'Job No. Filter';
            Description = 'KVS001.stw';
            Editable = false;
            FieldClass = FlowField;
        }
    }
}
