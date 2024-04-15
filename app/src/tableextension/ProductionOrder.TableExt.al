tableextension 50088 "HISProduction Order" extends "Production Order"
{
    fields
    {
        field(50000; "HISNet Weight"; Decimal)
        {
            CalcFormula = sum("Prod. Order Component"."HISTotal Net Weight" where(Status = field(Status),
                                                                                "Prod. Order No." = field("No.")));
            Caption = 'Net Weight';

            Editable = false;
            FieldClass = FlowField;
        }
    }
}
