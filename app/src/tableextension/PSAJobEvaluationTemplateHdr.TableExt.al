tableextension 50157 HISPSAJobEvaluationTemplateHdr extends KVSPSAJobEvaluationTemplateHdr
{
    fields
    {
        field(50000; "HISResponsibility Center"; Code[10])
        {
            CalcFormula = lookup(Job."KVSPSAResponsibility Center" where("No." = field("Job No.")));
            Caption = 'Responsibility Center';
            Editable = false;
            FieldClass = FlowField;
            TableRelation = "Responsibility Center";
        }
        field(50600; "HISJob Description"; Text[100])
        {
            CalcFormula = lookup(Job.Description where("No." = field("Job No.")));
            Caption = 'Job Description';

            Editable = false;
            FieldClass = FlowField;
        }
        field(50601; "HISValue 1"; Decimal)
        {
            BlankZero = true;
            Caption = 'Value 1';
            CaptionClass = GetCaptionClass(1);
            DataClassification = CustomerContent;

            Editable = false;
        }
        field(50602; "HISValue 2"; Decimal)
        {
            BlankZero = true;
            Caption = 'Value 2';
            CaptionClass = GetCaptionClass(2);
            DataClassification = CustomerContent;

            Editable = false;
        }
        field(50603; "HISValue 3"; Decimal)
        {
            BlankZero = true;
            Caption = 'Value 3';
            CaptionClass = GetCaptionClass(3);
            DataClassification = CustomerContent;

            Editable = false;
        }
        field(50604; "HISValue 4"; Decimal)
        {
            BlankZero = true;
            Caption = 'Value 4';
            CaptionClass = GetCaptionClass(4);
            DataClassification = CustomerContent;

            Editable = false;
        }
        field(50605; "HISValue 5"; Decimal)
        {
            BlankZero = true;
            Caption = 'Value 5';
            CaptionClass = GetCaptionClass(5);
            DataClassification = CustomerContent;

            Editable = false;
        }
        field(50606; "HISValue 6"; Decimal)
        {
            BlankZero = true;
            Caption = 'Value 6';
            CaptionClass = GetCaptionClass(6);
            DataClassification = CustomerContent;

            Editable = false;
        }
        field(50607; "HISValue 7"; Decimal)
        {
            BlankZero = true;
            Caption = 'Value 7';
            CaptionClass = GetCaptionClass(7);
            DataClassification = CustomerContent;

            Editable = false;
        }
        field(50608; "HISValue 8"; Decimal)
        {
            BlankZero = true;
            Caption = 'Value 8';
            CaptionClass = GetCaptionClass(8);
            DataClassification = CustomerContent;

            Editable = false;
        }
        field(50609; "HISValue 9"; Decimal)
        {
            BlankZero = true;
            Caption = 'Value 9';
            CaptionClass = GetCaptionClass(9);
            DataClassification = CustomerContent;

            Editable = false;
        }
        field(50610; "HISValue 10"; Decimal)
        {
            BlankZero = true;
            Caption = 'Value 10';
            CaptionClass = GetCaptionClass(10);
            DataClassification = CustomerContent;

            Editable = false;
        }
        field(50611; "HISValue Type 1"; Code[20])
        {
            Caption = 'Value Type 1';
            DataClassification = CustomerContent;

            Editable = false;
            TableRelation = "KVSPSAG/L Integration Code";
        }
        field(50612; "HISValue Type 2"; Code[20])
        {
            Caption = 'Value Type 2';
            DataClassification = CustomerContent;

            Editable = false;
            TableRelation = "KVSPSAG/L Integration Code";
        }
        field(50613; "HISValue Type 3"; Code[20])
        {
            Caption = 'Value Type 3';
            DataClassification = CustomerContent;

            Editable = false;
            TableRelation = "KVSPSAG/L Integration Code";
        }
        field(50614; "HISValue Type 4"; Code[20])
        {
            Caption = 'Value Type 4';
            DataClassification = CustomerContent;

            Editable = false;
            TableRelation = "KVSPSAG/L Integration Code";
        }
        field(50615; "HISValue Type 5"; Code[20])
        {
            Caption = 'Value Type 5';
            DataClassification = CustomerContent;

            Editable = false;
            TableRelation = "KVSPSAG/L Integration Code";
        }
        field(50616; "HISValue Type 6"; Code[20])
        {
            Caption = 'Value Type 6';
            DataClassification = CustomerContent;

            Editable = false;
            TableRelation = "KVSPSAG/L Integration Code";
        }
        field(50617; "HISValue Type 7"; Code[20])
        {
            Caption = 'Value Type 7';
            DataClassification = CustomerContent;

            Editable = false;
            TableRelation = "KVSPSAG/L Integration Code";
        }
        field(50618; "HISValue Type 8"; Code[20])
        {
            Caption = 'Value Type 8';
            DataClassification = CustomerContent;

            Editable = false;
            TableRelation = "KVSPSAG/L Integration Code";
        }
        field(50619; "HISValue Type 9"; Code[20])
        {
            Caption = 'Value Type 9';
            DataClassification = CustomerContent;

            Editable = false;
            TableRelation = "KVSPSAG/L Integration Code";
        }
        field(50620; "HISValue Type 10"; Code[20])
        {
            Caption = 'Value Type 10';
            DataClassification = CustomerContent;

            Editable = false;
            TableRelation = "KVSPSAG/L Integration Code";
        }

    }

    local procedure GetCaptionClass(ValueNumber: Integer): Text
    var
        KVSPSAGLIntegrationCode: Record "KVSPSAG/L Integration Code";
        i: Integer;
    begin
        i := 0;
        KVSPSAGLIntegrationCode.SetRange("HISShow in Evaluation Template", true);
        if not KVSPSAGLIntegrationCode.FindSet(false) then
            exit;
        if ValueNumber = 1 then
            exit(KVSPSAGLIntegrationCode.Description);
        i := KVSPSAGLIntegrationCode.Next(ValueNumber - 1);
        if i <> 0 then
            exit(KVSPSAGLIntegrationCode.Description);
    end;
}
