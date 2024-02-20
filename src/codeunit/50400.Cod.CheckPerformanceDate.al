codeunit 50400 "HISCheck Performance Date"
{
    var
        SalesSetup: Record "Sales & Receivables Setup";
        C_ProceedWithoutEfficiencyPeriodQst: Label 'In %1 %2, no %3 has been entered. Do you want to continue nonetheless?';

    [EventSubscriber(ObjectType::Table, Database::"Sales Header", 'OnCheckSalesReleaseRestrictions', '', false, false)]
    local procedure CheckPerformanceDateOnRelease(var Sender: Record "Sales Header")
    begin
        SalesSetup.Get();
        if SalesSetup."HISPerformance Date Necessary" <> SalesSetup."HISPerformance Date Necessary"::Release then
            exit;

        if (Sender."Document Type" in
            [Sender."Document Type"::Invoice,
             Sender."Document Type"::"Credit Memo"]) or
           (Sender.Invoice)
        then
            AskUser(Sender);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Sales Header", 'OnCheckSalesPostRestrictions', '', false, false)]
    local procedure CheckPerformanceDateOnPost(var Sender: Record "Sales Header")
    begin
        SalesSetup.Get();
        if SalesSetup."HISPerformance Date Necessary" = SalesSetup."HISPerformance Date Necessary"::No then
            exit;

        // If an order is already released, it should be check on posting^

        if Sender.Invoice then
            AskUser(Sender);
    end;

    local procedure AskUser(SalesHeaderPar: Record "Sales Header")
    begin
        if SalesHeaderPar."KVSPSAEfficiency Period" <> '' then
            exit;

        if Confirm(C_ProceedWithoutEfficiencyPeriodQst, false, SalesHeaderPar."Document Type", SalesHeaderPar."No.", SalesHeaderPar.FieldCaption(SalesHeaderPar."KVSPSAEfficiency Period")) then
            exit;
        SalesHeaderPar.TestField(SalesHeaderPar."KVSPSAEfficiency Period");
    end;
}
