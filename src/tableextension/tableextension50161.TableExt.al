tableextension 50161 HIStableextension50161 extends "KVSPSAG/L Integration Code"
{
    // #1..13
    // 
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-11-15  stw     187          new field: 50600 Show in Evaluation Template (Boolean)
    //                         747          Add new Fields to print in Job Reporting
    //                         922          new field: 50601 Evaluation after Cl. Invoice (Boolean)
    // 
    // 
    // HIS.DAKO: 2022-10-27  Key "Job Reporting Order" added for Report 50619
    fields
    {
        field(50600; "HISShow in Evaluation Template"; Boolean)
        {
            Caption = 'Show in Evaluation Template';
            DataClassification = CustomerContent;
            Description = 'KVS001.stw';

            trigger OnValidate()
            var
                GLIntegrationCodeLoc: Record "KVSPSAG/L Integration Code";
            begin
                // START KVS001.stw
                if "HISShow in Evaluation Template" then begin
                    GLIntegrationCodeLoc.SetRange("HISShow in Evaluation Template", true);
                    GLIntegrationCodeLoc.SetFilter(Code, '<>%1', Code); // exclude the actual one!
                    if GLIntegrationCodeLoc.Count >= 10 then
                        Error(C_KVS_MaxNumberofCodesErr);
                end;
                // STOP KVS001.stw
            end;
        }
        field(50601; "HISEvaluation after Cl. Invoice"; Boolean)
        {
            Caption = 'Evaluation after Closing Invoice';
            DataClassification = CustomerContent;
            Description = 'KVS001.stw';
        }
        field(50610; "HISPrint in Job Reporting"; Boolean)
        {
            Caption = 'Print in Job Reporting';
            DataClassification = CustomerContent;
            Description = 'KVS001.stw';

            trigger OnValidate()
            begin
                // START KVS001.stw
                if "HISPrint in Job Reporting" and
                   ("HISText for Job Reporting" = '')
                then begin
                    "HISText for Job Reporting" := Description;
                end;
                // STOP KVS001.stw
            end;
        }
        field(50611; "HISText for Job Reporting"; Text[50])
        {
            Caption = 'Text for Job Reporting';
            DataClassification = CustomerContent;
            Description = 'KVS001.stw';
        }
        field(50612; "HISJob Reporting Order"; Integer)
        {
            Caption = 'Job Reporting Order';
            DataClassification = CustomerContent;
            Description = 'KVS001.stw';
        }
    }
    // keys
    // {
    //     key(Key1; "Job Reporting Order")
    //     {
    //     }
    // }

    var
        C_KVS_MaxNumberofCodesErr: Label 'You can only mark 10 codes for display.';
}

