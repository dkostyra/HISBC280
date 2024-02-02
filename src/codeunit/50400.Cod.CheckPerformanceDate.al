codeunit 50400 "HISCheck Performance Date"
{
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 000 2021-12-10  stw     537          created


    trigger OnRun()
    begin
    end;

    var
        SalesSetup: Record "Sales & Receivables Setup";
        C_ProceedWithoutEfficiencyPeriodQst: Label 'In %1 %2, no %3 has been entered. Do you want to continue nonetheless?';

    [EventSubscriber(ObjectType::Table, 36, 'OnCheckSalesReleaseRestrictions', '', false, false)]
    local procedure CheckPerformanceDateOnRelease(var Sender: Record "Sales Header")
    begin
        SalesSetup.Get;
        if SalesSetup."HISPerformance Date Necessary" <> SalesSetup."HISPerformance Date Necessary"::Release then begin
            exit;
        end;

        if (Sender."Document Type" in
            [Sender."Document Type"::Invoice,
             Sender."Document Type"::"Credit Memo"]) or
           (Sender.Invoice)
        then begin
            AskUser(Sender);
        end;
    end;

    [EventSubscriber(ObjectType::Table, 36, 'OnCheckSalesPostRestrictions', '', false, false)]
    local procedure CheckPerformanceDateOnPost(var Sender: Record "Sales Header")
    begin
        SalesSetup.Get;
        if SalesSetup."HISPerformance Date Necessary" = SalesSetup."HISPerformance Date Necessary"::No then begin
            exit;
        end;

        // If an order is already released, it should be check on posting^

        if Sender.Invoice then begin
            AskUser(Sender);
        end;
    end;

    local procedure AskUser(SalesHeaderPar: Record "Sales Header")
    begin
        if SalesHeaderPar."KVSPSAEfficiency Period" <> '' then begin
            exit;
        end;

        if Confirm(C_ProceedWithoutEfficiencyPeriodQst, false, SalesHeaderPar."Document Type", SalesHeaderPar."No.", SalesHeaderPar.FieldCaption(SalesHeaderPar."KVSPSAEfficiency Period")) then begin
            exit;
        end;
        SalesHeaderPar.TestField(SalesHeaderPar."KVSPSAEfficiency Period");
    end;
}

