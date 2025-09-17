codeunit 50101 HISExtSalesLine
{
    [EventSubscriber(ObjectType::Table, Database::"Sales Line", OnValidateNoOnCopyFromTempSalesLine, '', false, false)]
    local procedure KeepAdvanceEntryNoOnValidateNoOnCopyFromTempSalesLine(var SalesLine: Record "Sales Line"; var TempSalesLine: Record "Sales Line" temporary)
    begin
        SalesLine."KVSADVEntry No. Advance Entry" := TempSalesLine."KVSADVEntry No. Advance Entry";
        SalesLine."KVSADVEntry No. Planning Entry" := TempSalesLine."KVSADVEntry No. Planning Entry";
    end;

    [EventSubscriber(ObjectType::Table, Database::"Sales Line", OnValidateTypeOnCopyFromTempSalesLine, '', false, false)]
    local procedure KeepAdvanceEntryNoOnValidateTypeOnCopyFromTempSalesLine(var SalesLine: Record "Sales Line"; var TempSalesLine: Record "Sales Line" temporary)
    begin
        SalesLine."KVSADVEntry No. Advance Entry" := TempSalesLine."KVSADVEntry No. Advance Entry";
        SalesLine."KVSADVEntry No. Planning Entry" := TempSalesLine."KVSADVEntry No. Planning Entry";
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::KVSKBASalesLib, OnBeforeCheckPrintLineInTabSalesLine, '', false, false)]
    local procedure SkipPrintLineCheckOnBeforeCheckPrintLineInTabSalesLine(var IsHandled: Boolean)
    var
        SalesSetup: Record "Sales & Receivables Setup";
    begin
        SalesSetup.SetLoadFields(HISAllownottoprintSalesLines);
        SalesSetup.Get();
        if SalesSetup.HISAllownottoprintSalesLines then
            IsHandled := true;
    end;
}
