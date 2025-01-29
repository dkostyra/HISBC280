// TODO HIS Reisekosten Zur Zeit ist Comsol Modul im Einsatz, soll jedoch durch Continia Modul abgelöst werden

codeunit 50001 "HISTravel Expenses Mgt."
{
    internal procedure TEFixRates(var CRKPartAccountVar: Record "CRK Part Account")
    var
        TravelExpensesFixRate: Page "HISTravel Expenses fix rate";
    begin
        if (CRKPartAccountVar."Departure Date" = 0D) or
           (CRKPartAccountVar."Arrival Date" = 0D)
        then
            exit;

        Clear(TravelExpensesFixRate);
        TravelExpensesFixRate.Parameter(CRKPartAccountVar."Departure Date",
                                CRKPartAccountVar."Arrival Date",
                                CRKPartAccountVar."Account No.",
                                CRKPartAccountVar."Part Account No.",
                                CRKPartAccountVar."Travel-Type");
        TravelExpensesFixRate.Berechnung(false);
        Commit();
        TravelExpensesFixRate.RunModal();
        TravelExpensesFixRate.Parameter(CRKPartAccountVar."Departure Date",
                                CRKPartAccountVar."Arrival Date",
                                CRKPartAccountVar."Account No.",
                                CRKPartAccountVar."Part Account No.",
                                CRKPartAccountVar."Travel-Type");
        TravelExpensesFixRate.Abspeichern();
        Clear(TravelExpensesFixRate);
    end;

    [EventSubscriber(ObjectType::Table, Database::"CRK Part Account", OnAfterInsertEvent, '', false, false)]
    local procedure SetCountryCodeOnTEPartAccount(var Rec: Record "CRK Part Account"; RunTrigger: Boolean)
    var
        CRKSetupLoc: Record "CRK Setup";
    begin
        if Rec.IsTemporary or not RunTrigger then
            exit;
        CRKSetupLoc.Get();
        Rec."Country Code" := CRKSetupLoc."Country Code";
    end;
}
