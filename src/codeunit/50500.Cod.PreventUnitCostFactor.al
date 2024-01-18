codeunit 50500 "HISPrevent Unit Cost Factor"
{
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 000 2021-12-10  stw     56           created


    trigger OnRun()
    begin
    end;

    [EventSubscriber(ObjectType::Table, 1012, 'OnAfterValidateEvent', 'Unit Cost Factor', false, false)]
    local procedure PreventEnteringUnitCostFactorInJobResourcePrice(var Rec: Record "Job Resource Price"; var xRec: Record "Job Resource Price"; CurrFieldNo: Integer)
    begin
        Rec.TestField("Unit Cost Factor", 0);
    end;

    [EventSubscriber(ObjectType::Table, 1013, 'OnAfterValidateEvent', 'Unit Cost Factor', false, false)]
    local procedure PreventEnteringUnitCostFactorInJobItemPrice(var Rec: Record "Job Item Price"; var xRec: Record "Job Item Price"; CurrFieldNo: Integer)
    begin
        Rec.TestField("Unit Cost Factor", 0);
    end;

    [EventSubscriber(ObjectType::Table, 1014, 'OnAfterValidateEvent', 'Unit Cost Factor', false, false)]
    local procedure PreventEnteringUnitCostFactorInJobGlAccountPrice(var Rec: Record "Job G/L Account Price"; var xRec: Record "Job G/L Account Price"; CurrFieldNo: Integer)
    begin
        Rec.TestField("Unit Cost Factor", 0);
    end;
}

