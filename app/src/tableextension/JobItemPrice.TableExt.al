#pragma warning disable AL0432 // TODO: - Delete after New Price Logic is activated
tableextension 50097 HISJobItemPrice extends "Job Item Price"
#pragma warning restore AL0432 // TODO: - Delete after New Price Logic is activated
{
    fields
    {
        modify("Unit Cost Factor")
        {
            trigger OnBeforeValidate()
            begin
                Rec.TestField("Unit Cost Factor", 0);
            end;
        }
    }
}