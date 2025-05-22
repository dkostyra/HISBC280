codeunit 50155 HISKVSGAEBEventSub
{
    [EventSubscriber(ObjectType::Report, Report::"KVSGAEB MapDocLines", OnAfterInsertMappingToDocLines, '', false, false)]
    local procedure OnAfterInsertMappingToDocLines(var DocLinesVar: Record "KVSGAEB Document Lines")
    begin
        DocLinesVar.AutomaticCalcBOMList(true);
    end;

    [EventSubscriber(ObjectType::Table, Database::"KVSGAEB Document Header", OnBeforeTestCustomer, '', false, false)]
    local procedure OnBeforeTestCustomer(var DocumentHeader: Record "KVSGAEB Document Header"; var IsHandled: Boolean)
    begin
        if DocumentHeader.IsTemporary then
            exit;

        IsHandled := IsHandled or (DocumentHeader."HISSell-to Contact No." <> '');
    end;

    [EventSubscriber(ObjectType::Table, Database::"KVSGAEB Document Header", OnAfterFinishTransferSalesLines, '', false, false)]
    local procedure OnAfterFinishTransferSalesLines(var SalesHeaderVar: Record "Sales Header")
    var
        GAEBQuote: Record "KVSGAEB Document Header";
    begin
        GAEBQuote.SetRange("related Quote", SalesHeaderVar."No.");
        if not GAEBQuote.FindFirst() then
            exit;
        if GAEBQuote."HISSell-to Contact No." <> '' then
            GAEBQuote.TestField("HISSell-to Customer Templ. Code");

        SalesHeaderVar.Validate("Sell-to Customer Templ. Code", GAEBQuote."HISSell-to Customer Templ. Code");
        SalesHeaderVar.Validate("Sell-to Contact No.", GAEBQuote."HISSell-to Contact No.");
    end;
}