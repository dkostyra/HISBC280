codeunit 50001 "HISTravel Expenses Mgt."
{
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 000 2021-12-10  stw     217          Created


    trigger OnRun()
    begin
    end;

    [EventSubscriber(ObjectType::Table, 5050255, 'OnAfterInsertEvent', '', false, false)]
    local procedure SetCountryCodeOnTEPartAccount(var Rec: Record "CRK Part Account"; RunTrigger: Boolean)
    var
        CRKSetupLoc: Record "CRK Setup";
    begin
        if Rec.IsTemporary or not RunTrigger then begin
            exit;
        end;
        CRKSetupLoc.Get;
        Rec."Country Code" := CRKSetupLoc."Country Code";
    end;

    [Scope('Internal')]
    procedure TEFixRates(var CRKPartAccountVar: Record "CRK Part Account")
    var
        TEFixRatesLoc: Page "Travel Expenses fix rate";
    begin
        if (CRKPartAccountVar."Departure Date" = 0D) or
           (CRKPartAccountVar."Arrival Date" = 0D)
        then
            exit;

        Clear(TEFixRatesLoc);
        TEFixRatesLoc.Parameter(CRKPartAccountVar."Departure Date",
                                CRKPartAccountVar."Arrival Date",
                                CRKPartAccountVar."Account No.",
                                CRKPartAccountVar."Part Account No.",
                                CRKPartAccountVar."Travel-Type");
        TEFixRatesLoc.Berechnung(false);
        Commit;
        TEFixRatesLoc.RunModal;
        TEFixRatesLoc.Parameter(CRKPartAccountVar."Departure Date",
                                CRKPartAccountVar."Arrival Date",
                                CRKPartAccountVar."Account No.",
                                CRKPartAccountVar."Part Account No.",
                                CRKPartAccountVar."Travel-Type");
        TEFixRatesLoc.Abspeichern;
        Clear(TEFixRatesLoc);
    end;
}

