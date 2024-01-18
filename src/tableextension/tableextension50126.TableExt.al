tableextension 50126 HIStableextension50126 extends KVSPSAMainJobLine
{
    // #1..27
    // 
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-11-11  stw     153          Extend Status with Lost (Because it is filled from job-status)
    //                         195          New Field 90000 "Job No. Filter" Code20
    fields
    {
        modify("Job Status")
        {
            OptionCaption = 'Planning,Quote,Open,Completed,,,,,Lost';

            //Unsupported feature: Property Modification (OptionString) on ""Job Status"(Field 11)".

            Description = 'KVS Extend Option String with Lost';
        }
        field(90000; "HISJob No. Filter"; Code[20])
        {
            CalcFormula = Lookup("KVSPSAMainJobLine"."Job No." WHERE("Job No." = FIELD("Job No.")));
            Caption = 'Job No. Filter';
            Description = 'KVS001.stw';
            Editable = false;
            FieldClass = FlowField;
        }
    }
}

