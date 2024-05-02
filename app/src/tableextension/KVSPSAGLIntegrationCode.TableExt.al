tableextension 50161 "HISKVSPSAG/L Integration Code" extends "KVSPSAG/L Integration Code"
{
    fields
    {
        field(50600; "HISShow in Evaluation Template"; Boolean)
        {
            Caption = 'Show in Evaluation Template';
            DataClassification = CustomerContent;


            trigger OnValidate()
            var
                KVSPSAGLIntegrationCode: Record "KVSPSAG/L Integration Code";
                MaxNumberofCodesErr: Label 'You can only mark 10 codes for display.';
            begin
                if Rec."HISShow in Evaluation Template" then begin
                    KVSPSAGLIntegrationCode.SetRange("HISShow in Evaluation Template", true);
                    KVSPSAGLIntegrationCode.SetFilter(Code, '<>%1', Code); // exclude the actual one!
                    if KVSPSAGLIntegrationCode.Count > 9 then
                        Error(MaxNumberofCodesErr);
                end;
            end;
        }
        field(50601; HISEvaluationafterClInvoice; Boolean)
        {
            Caption = 'Evaluation after Closing Invoice';
            DataClassification = CustomerContent;
        }
        field(50610; "HISPrint in Job Reporting"; Boolean)
        {
            Caption = 'Print in Job Reporting';
            DataClassification = CustomerContent;

            trigger OnValidate()
            begin
                if rec."HISPrint in Job Reporting" and
                   (rec."HISText for Job Reporting" = '')
                then
                    rec."HISText for Job Reporting" := rec.Description;
            end;
        }
        field(50611; "HISText for Job Reporting"; Text[50])
        {
            Caption = 'Text for Job Reporting';
            DataClassification = CustomerContent;

        }
        field(50612; "HISJob Reporting Order"; Integer)
        {
            Caption = 'Job Reporting Order';
            DataClassification = CustomerContent;
        }
    }

    keys
    {
        key(HISReportingOrder; "HISJob Reporting Order") { }
    }
}
