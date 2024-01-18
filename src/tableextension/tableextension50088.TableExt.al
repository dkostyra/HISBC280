tableextension 50088 HIStableextension50088 extends "Production Order"
{
    // #1..47
    // 
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-11-09  stw     923          Insert new field "Weight"
    fields
    {
        field(50000; "HISNet Weight"; Decimal)
        {
            CalcFormula = Sum ("Prod. Order Component"."Total Net Weight" WHERE (Status = FIELD (Status),
                                                                                "Prod. Order No." = FIELD ("No.")));
            Caption = 'Net Weight';
            Description = 'KVS001.stw';
            Editable = false;
            FieldClass = FlowField;
        }
    }
}

