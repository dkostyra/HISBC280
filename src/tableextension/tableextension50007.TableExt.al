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
            DataClassification = ToBeClassified;
            Description = 'HIS';
        }
        field(90000; "HISJob No. Filter"; Code[20])
        {
            CalcFormula = Lookup("Cust. Ledger Entry"."KVSPSAJob No." WHERE("KVSPSAJob No." = FIELD("KVSPSAJob No.")));
            Description = 'KVS001.stw (for EasySec)';
            Editable = false;
            FieldClass = FlowField;
        }
    }
}

