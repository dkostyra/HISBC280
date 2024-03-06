#pragma implicitwith disable
pageextension 50214 "HISKVSPSAG/L Integration Codes" extends "KVSPSAG/L Integration Codes"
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
            field("HISShow in Evaluation Template"; Rec."HISShow in Evaluation Template")
            {
                ApplicationArea = All;
                Description = 'KVS New';
            }
            field(HISEvaluationafterClInvoice; Rec.HISEvaluationafterClInvoice)
            {
                ApplicationArea = All;
                Description = 'KVS New';
            }
        }
        addafter(CreditAccountDeactivation)
        {
            field("HISPrint in Job Reporting"; Rec."HISPrint in Job Reporting")
            {
                ApplicationArea = All;
                Description = 'KVS New';
            }
            field("HISText for Job Reporting"; Rec."HISText for Job Reporting")
            {
                ApplicationArea = All;
                Description = 'KVS New';
                ToolTip = 'If empty, the description will be printed.';
            }
            field("HISJob Reporting Order"; Rec."HISJob Reporting Order")
            {
                ApplicationArea = All;
                Description = 'KVS New';
            }
        }
    }
}

#pragma implicitwith restore
