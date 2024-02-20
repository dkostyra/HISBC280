tableextension 50197 HIStableextension50197 extends "KVSPSAJob Evaluation Book"
{
    // #1..20
    //
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-11-15  stw     195          New Field 90000 "Job No. Filter" Code20
    //
    // ---------------------------------------------------------------
    // HÖRMANN INFORMATIONSSYSTEME GmbH
    // ---------------------------------------------------------------
    // No. Update  Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 HIS104  2020-08-25  DAKO    100057732    New Field "Responsibility Center"
    fields
    {
        field(50000; "HISResponsibility Center"; Code[10])
        {
            CalcFormula = lookup(Job."KVSPSAResponsibility Center" where("No." = field("Job No.")));
            Caption = 'Responsibility Center';
            Description = 'KVS001.stw';
            Editable = false;
            FieldClass = FlowField;
        }
        field(90000; "HISJob No. Filter"; Code[20])
        {
            CalcFormula = lookup("KVSPSAJob Evaluation Book"."Job No." where("Job No." = field("Job No.")));
            Caption = 'Job No. Filter';
            Description = 'KVS001.stw';
            Editable = false;
            FieldClass = FlowField;
        }
    }
}
