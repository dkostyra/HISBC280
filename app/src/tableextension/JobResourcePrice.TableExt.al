#pragma warning disable AL0432 // TODO: - Delete after New Price Logic is activated
tableextension 50076 "HISJobResourcePrice" extends "Job Resource Price"
#pragma warning restore AL0432 // TODO: - Delete after New Price Logic is activated
{
    fields
    {
        modify("Unit Cost Factor")
        {
            trigger onbeforeValidate()
            begin
                Rec.TEstfield("unit cost Factor", 0);
            end;
        }
    }
}

