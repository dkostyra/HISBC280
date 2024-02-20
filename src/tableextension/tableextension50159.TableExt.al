tableextension 50159 HIStableextension50159 extends KVSPSAPostedJobEvalTemplHdr
{
    // #1..13
    //
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-11-15  stw     187          new fields:
    //                                       50600 Job Description (Text100)
    //                                       50601 - 50610 Value 1 - Value 10 (Decimal)
    //                                       50611 - 50620 Value Type 1 - Value Type 10 (Code20)
    //                         195          New Field 90000 "Job No. Filter" Code20
    //
    // ---------------------------------------------------------------
    // HÖRMANN INFORMATIONSSYSTEME GmbH
    // ---------------------------------------------------------------
    // No. Update  Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 HIS104  2020-07-31  DAKO    100057732    New Field "Responsibility Center"
    fields
    {
        field(50000; "HISResponsibility Center"; Code[10])
        {
            CalcFormula = lookup(Job."KVSPSAResponsibility Center" where("No." = field("Job No.")));
            Caption = 'Responsibility Center';
            Description = 'HIS104.dako';
            Editable = false;
            FieldClass = FlowField;
            TableRelation = "Responsibility Center";
        }
        field(50600; "HISJob Description"; Text[100])
        {
            CalcFormula = lookup(Job.Description where("No." = field("Job No.")));
            Caption = 'Job Description';
            Description = 'KVS001.stw';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50601; "HISValue 1"; Decimal)
        {
            BlankZero = true;
            Caption = 'Value 1';
            DataClassification = CustomerContent;
            Description = 'KVS001.stw';
            Editable = false;
        }
        field(50602; "HISValue 2"; Decimal)
        {
            BlankZero = true;
            Caption = 'Value 2';
            DataClassification = CustomerContent;
            Description = 'KVS001.stw';
            Editable = false;
        }
        field(50603; "HISValue 3"; Decimal)
        {
            BlankZero = true;
            Caption = 'Value 3';
            DataClassification = CustomerContent;
            Description = 'KVS001.stw';
            Editable = false;
        }
        field(50604; "HISValue 4"; Decimal)
        {
            BlankZero = true;
            Caption = 'Value 4';
            DataClassification = CustomerContent;
            Description = 'KVS001.stw';
            Editable = false;
        }
        field(50605; "HISValue 5"; Decimal)
        {
            BlankZero = true;
            Caption = 'Value 5';
            DataClassification = CustomerContent;
            Description = 'KVS001.stw';
            Editable = false;
        }
        field(50606; "HISValue 6"; Decimal)
        {
            BlankZero = true;
            Caption = 'Value 6';
            DataClassification = CustomerContent;
            Description = 'KVS001.stw';
            Editable = false;
        }
        field(50607; "HISValue 7"; Decimal)
        {
            BlankZero = true;
            Caption = 'Value 7';
            DataClassification = CustomerContent;
            Description = 'KVS001.stw';
            Editable = false;
        }
        field(50608; "HISValue 8"; Decimal)
        {
            BlankZero = true;
            Caption = 'Value 8';
            DataClassification = CustomerContent;
            Description = 'KVS001.stw';
            Editable = false;
        }
        field(50609; "HISValue 9"; Decimal)
        {
            BlankZero = true;
            Caption = 'Value 9';
            DataClassification = CustomerContent;
            Description = 'KVS001.stw';
            Editable = false;
        }
        field(50610; "HISValue 10"; Decimal)
        {
            BlankZero = true;
            Caption = 'Value 10';
            DataClassification = CustomerContent;
            Description = 'KVS001.stw';
            Editable = false;
        }
        field(50611; "HISValue Type 1"; Code[20])
        {
            Caption = 'Value Type 1';
            DataClassification = CustomerContent;
            Description = 'KVS001.stw';
            Editable = false;
            TableRelation = "KVSPSAG/L Integration Code".Code;
        }
        field(50612; "HISValue Type 2"; Code[20])
        {
            Caption = 'Value Type 2';
            DataClassification = CustomerContent;
            Description = 'KVS001.stw';
            Editable = false;
            TableRelation = "KVSPSAG/L Integration Code".Code;
        }
        field(50613; "HISValue Type 3"; Code[20])
        {
            Caption = 'Value Type 3';
            DataClassification = CustomerContent;
            Description = 'KVS001.stw';
            Editable = false;
            TableRelation = "KVSPSAG/L Integration Code".Code;
        }
        field(50614; "HISValue Type 4"; Code[20])
        {
            Caption = 'Value Type 4';
            DataClassification = CustomerContent;
            Description = 'KVS001.stw';
            Editable = false;
            TableRelation = "KVSPSAG/L Integration Code".Code;
        }
        field(50615; "HISValue Type 5"; Code[20])
        {
            Caption = 'Value Type 5';
            DataClassification = CustomerContent;
            Description = 'KVS001.stw';
            Editable = false;
            TableRelation = "KVSPSAG/L Integration Code".Code;
        }
        field(50616; "HISValue Type 6"; Code[20])
        {
            Caption = 'Value Type 6';
            DataClassification = CustomerContent;
            Description = 'KVS001.stw';
            Editable = false;
            TableRelation = "KVSPSAG/L Integration Code".Code;
        }
        field(50617; "HISValue Type 7"; Code[20])
        {
            Caption = 'Value Type 7';
            DataClassification = CustomerContent;
            Description = 'KVS001.stw';
            Editable = false;
            TableRelation = "KVSPSAG/L Integration Code".Code;
        }
        field(50618; "HISValue Type 8"; Code[20])
        {
            Caption = 'Value Type 8';
            DataClassification = CustomerContent;
            Description = 'KVS001.stw';
            Editable = false;
            TableRelation = "KVSPSAG/L Integration Code".Code;
        }
        field(50619; "HISValue Type 9"; Code[20])
        {
            Caption = 'Value Type 9';
            DataClassification = CustomerContent;
            Description = 'KVS001.stw';
            Editable = false;
            TableRelation = "KVSPSAG/L Integration Code".Code;
        }
        field(50620; "HISValue Type 10"; Code[20])
        {
            Caption = 'Value Type 10';
            DataClassification = CustomerContent;
            Description = 'KVS001.stw';
            Editable = false;
            TableRelation = "KVSPSAG/L Integration Code".Code;
        }
        field(90000; "HISJob No. Filter"; Code[20])
        {
            CalcFormula = lookup(KVSPSAPostedJobEvalTemplHdr."Job No." where("Job No." = field("Job No.")));
            Caption = 'Job No. Filter';
            Description = 'KVS001.stw';
            Editable = false;
            FieldClass = FlowField;
        }
    }
}
