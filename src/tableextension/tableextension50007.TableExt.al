tableextension 50007 HIStableextension50007 extends "Cust. Ledger Entry"
{
    // #1..121
    //
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-11-04  stw     195          New Field 90000 "Job No. Filter" (Code20)
    fields
    {
        field(50000; "HISDue Date adjusted"; Date)
        {
            Caption = 'Due Date adjusted';
            DataClassification = CustomerContent;
            Description = 'HIS';
        }
        field(90000; "HISJob No. Filter"; Code[20])
        {
            CalcFormula = lookup("Cust. Ledger Entry"."KVSPSAJob No." where("KVSPSAJob No." = field("KVSPSAJob No.")));
            Caption = 'HISJob No. Filter';
            Description = 'KVS001.stw (for EasySec)';
            Editable = false;
            FieldClass = FlowField;
        }
    }
}
