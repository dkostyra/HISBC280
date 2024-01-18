table 72000 "HISnew_PC"
{

    fields
    {
        field(1; Projekt; Code[20])
        {
            DataClassification = ToBeClassified;
            TableRelation = Job."No.";
        }
        field(2; Projektname; Text[50])
        {
            DataClassification = ToBeClassified;
        }
        field(3; Projektleiter; Text[30])
        {
            DataClassification = ToBeClassified;
        }
        field(4; Kunde; Text[50])
        {
            DataClassification = ToBeClassified;
        }
        field(5; Auftragswert; Decimal)
        {
            CalcFormula = Sum ("PSA Job Account Entry"."Total Price (LCY)" WHERE ("Job No." = FIELD (Projekt),
                                                                                 "Sales Job Account No." = FILTER ('1100' .. '1109')));
            FieldClass = FlowField;
        }
        field(6; Standort; Code[10])
        {
            DataClassification = ToBeClassified;
        }
        field(7; Schlussgerechnet; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(8; Schlussrechnungsdatum; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(9; "Erebnis erw. in NT"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(10; "Ergebnis %"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(11; sssssss; Text[30])
        {
            DataClassification = ToBeClassified;
        }
        field(12; Anzahlungen; Decimal)
        {
            CalcFormula = Sum ("Job Ledger Entry"."Total Price (LCY)" WHERE ("Job No." = FIELD (Projekt),
                                                                            "Entry Type" = CONST (Sale),
                                                                            "Job Account No." = CONST ('9030')));
            FieldClass = FlowField;
        }
        field(13; Selbstkosten; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(14; "Forecast SK mit Obligo"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(15; "SK ohne Obligo"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(16; "gebuchtes Bestellobligo"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(17; "IST Material o. MGK"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(18; "PLAN Material o. MGK"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(19; "IST Fremdleistung"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(20; "PLAN Fremdleistungen"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(21; "IST Löhne o. FGK"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(22; "PLAN Löhne o. FGK"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(23; "IST Reisekosten"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(24; "IST MGK"; Decimal)
        {
            CalcFormula = Sum ("Job Ledger Entry"."Overhead Level 1 (LCY)" WHERE ("Job No." = FIELD (Projekt),
                                                                                 "Entry Type" = CONST (Usage),
                                                                                 "Job Account No." = CONST ('3530')));
            FieldClass = FlowField;
        }
        field(25; "PLAN MGK"; Decimal)
        {
            CalcFormula = Sum ("PSA Job Account Entry"."Overhead Level 1 (LCY)" WHERE ("Job No." = FIELD (Projekt),
                                                                                      "Job Account No." = FILTER ('3530')));
            FieldClass = FlowField;
        }
        field(26; "IST FGK"; Decimal)
        {
            CalcFormula = Sum ("Job Ledger Entry"."Overhead Level 1 (LCY)" WHERE ("Job No." = FIELD (Projekt),
                                                                                 "Entry Type" = CONST (Usage),
                                                                                 "Job Account No." = FILTER ('2411' | '2511' | '2611' | '2621' | '2711' | '2721' | '2731' | '2811' | '2812' | '2821' | '2831' | '2750' .. '2752')));
            FieldClass = FlowField;
        }
        field(27; "PLAN FGK"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(28; "IST GK FL"; Decimal)
        {
            CalcFormula = Sum ("Job Ledger Entry"."Overhead Level 1 (LCY)" WHERE ("Job No." = FIELD (Projekt),
                                                                                 "Entry Type" = CONST (Usage),
                                                                                 "Job Account No." = FILTER ('3030' | '3031')));
            FieldClass = FlowField;
        }
        field(29; "PLAN GK FL"; Decimal)
        {
            FieldClass = FlowField;
        }
        field(30; "IST HK"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(31; "PLAN HK"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
    }

    keys
    {
        key(Key1; Projekt)
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }

    trigger OnInsert()
    var
        l_job: Record Job;
    begin
        /*
        IF l_job.GET(Projekt) THEN
          BEGIN
            Kundenname              := l_job."Sell-to Customer No.";
            Projektleiter           := l_job."Project Manager";
            Beschreibung            := l_job.Description;
            Errichtungsdatum        := l_job."Creation Date";
        //    Status                  := l_job.Status;
            Startdatum              := l_job."Starting Date";
            Enddatum                := l_job."Ending Date";
            KSt                     := l_job."Global Dimension 1 Code";
            KTr                     := l_job."Global Dimension 2 Code";
        //    gesperrt                := l_job.Blocked;
            "Korrigiert am"         := l_job."Last Date Modified";
            "Verk. an Debitor Nr."  := l_job."Sell-to Customer No.";
            "Verk. an Name"         := l_job."Sell-to Name";
            Angebotswert            := l_job."Quote Value (LCY)";
            //MODIFY;
          END
          */

    end;
}

