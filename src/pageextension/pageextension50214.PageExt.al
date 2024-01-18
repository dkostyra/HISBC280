pageextension 50214 HISpageextension50214 extends "G/L Integration Codes"
{
    // #1..15
    // 
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-11-26  stw     187          new field: 50600 Show in Evaluation Template (Boolean)
    //                         747          Add Fields to control Job Report Printing
    //                         922          new field: 50601 Evaluation after Cl. Invoice (Boolean)
    layout
    {
        addafter(Description)
        {
            field("HISShow in Evaluation Template"; "Show in Evaluation Template")
            {
                Description = 'KVS New';
            }
            field("HISEvaluation after Cl. Invoice"; "Evaluation after Cl. Invoice")
            {
                Description = 'KVS New';
            }
        }
        addafter("Credit Account Deactivation")
        {
            field("HISPrint in Job Reporting"; "Print in Job Reporting")
            {
                Description = 'KVS New';
            }
            field("HISText for Job Reporting"; "Text for Job Reporting")
            {
                Description = 'KVS New';
                ToolTip = 'If empty, the description will be printed.';
            }
            field("HISJob Reporting Order"; "Job Reporting Order")
            {
                Description = 'KVS New';
            }
        }
    }
}

