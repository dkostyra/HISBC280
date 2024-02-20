codeunit 50500 "HISPrevent Unit Cost Factor"
{
    [EventSubscriber(ObjectType::Table, Database::"Job Resource Price", 'OnAfterValidateEvent', 'Unit Cost Factor', false, false)]
    local procedure PreventEnteringUnitCostFactorInJobResourcePrice(var Rec: Record "Job Resource Price"; var xRec: Record "Job Resource Price"; CurrFieldNo: Integer)
    begin
        Rec.TestField("Unit Cost Factor", 0);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Job Item Price", 'OnAfterValidateEvent', 'Unit Cost Factor', false, false)]
    local procedure PreventEnteringUnitCostFactorInJobItemPrice(var Rec: Record "Job Item Price"; var xRec: Record "Job Item Price"; CurrFieldNo: Integer)
    begin
        Rec.TestField("Unit Cost Factor", 0);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Job G/L Account Price", 'OnAfterValidateEvent', 'Unit Cost Factor', false, false)]
    local procedure PreventEnteringUnitCostFactorInJobGlAccountPrice(var Rec: Record "Job G/L Account Price"; var xRec: Record "Job G/L Account Price"; CurrFieldNo: Integer)
    begin
        Rec.TestField("Unit Cost Factor", 0);
    end;
}
