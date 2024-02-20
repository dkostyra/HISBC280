tableextension 50108 HIStableextension50108 extends "Job Cue"
{
    // #1..59
    //
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-11-10  stw     153          New field to count lost jobs, Changed TR of several other fields, Open Forecasts
    fields
    {
        modify("Completed - WIP Not Calculated")
        {
            //Unsupported feature: Property Modification (CalcFormula) on ""Completed - WIP Not Calculated"(Field 6)".

            Description = 'KVS Extend Filter with Lost';
        }
        modify("Upcoming Invoices")
        {
            //Unsupported feature: Property Modification (CalcFormula) on ""Upcoming Invoices"(Field 3)".

            Description = 'KVS extend Status with Lost';
        }
        // ToDo : Job Status
        // field(50500; "HISLost Jobs as PM"; Integer)
        // {
        //     AccessByPermission = TableData Job = R;
        //     CalcFormula = Count(Job WHERE(Status = CONST(Lost),
        //                                    "Person Responsible" = FIELD("KVSPSAResource Filter")));
        //     Caption = 'Lost Jobs as PM';
        //     Description = 'KVS001.stw';
        //     Editable = false;
        //     FieldClass = FlowField;
        // }
        field(50600; "HISOpen Forecasts"; Integer)
        {
            AccessByPermission = tabledata "KVSPSAJob Forecast Header" = R;
            CalcFormula = count("KVSPSAJob Forecast Header" where("Forecast Status" = const(Open),
                                                             "HISJob Person Responsible" = field("KVSPSAResource Filter")));
            Caption = 'Open Forecasts';
            Description = 'KVS001.stw';
            Editable = false;
            FieldClass = FlowField;
        }
    }
}
