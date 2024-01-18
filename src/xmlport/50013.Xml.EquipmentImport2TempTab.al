xmlport 50013 "HISEquipment Import 2 TempTab"
{
    // ---------------------------------------------------------------
    // HÖRMANN INFORMATIONSSYSTEME GmbH
    // ---------------------------------------------------------------
    // No. Update  Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 000 ?       ?           DAKO    ?            ?

    FieldDelimiter = 'None';
    FieldSeparator = ';';
    Format = VariableText;
    TextEncoding = WINDOWS;

    schema
    {
        textelement(Root)
        {
            tableelement("Equipment Import"; "Equipment Import")
            {
                XmlName = 'Equipment';
                fieldelement(ID; "Equipment Import".ID)
                {
                }
                fieldelement(PW; "Equipment Import".P_W)
                {
                }
                fieldelement(WerzeugTyp; "Equipment Import".WerkzeugTyp)
                {
                }
                fieldelement(Hersteller; "Equipment Import".Hersteller)
                {
                }
                fieldelement(Herstellermodell; "Equipment Import".Herstellermodell)
                {
                }
                fieldelement(SerNr; "Equipment Import".SerNr)
                {
                }
                fieldelement(SerNrHersteller; "Equipment Import"."SerNr Hersteller")
                {
                }
                fieldelement(Nettopreis; "Equipment Import".Nettopreis)
                {
                }
                fieldelement(Verantwortlich; "Equipment Import".Verantwortlich)
                {
                }
                fieldelement(Region; "Equipment Import".Region)
                {
                }
                fieldelement(von; "Equipment Import".von)
                {
                }
                fieldelement(bis; "Equipment Import".bis)
                {
                }
                fieldelement(Kalibmodus; "Equipment Import".Kalibmodus)
                {
                }
                fieldelement("VDEPrüfung"; "Equipment Import"."VDE Prüfung WZ")
                {
                }
                fieldelement("NächsteVDEPrüfung"; "Equipment Import"."Nächste VDE Prüfung")
                {
                }
                fieldelement("LetztePSAPrüfung"; "Equipment Import"."Letzte PSA Prüfung")
                {
                }
                fieldelement("NächstePSAPrüfung"; "Equipment Import"."Nächste PSA Prüfung")
                {
                }
                fieldelement(LetzteKalib; "Equipment Import"."Letzte Kalib")
                {
                }
                fieldelement("NächsteKalib"; "Equipment Import"."Nächste Kalib")
                {
                }
                fieldelement(PMStatusBerechnet; "Equipment Import"."PM Status berechnet")
                {
                }
                fieldelement(PMStatus; "Equipment Import"."PM Status")
                {
                }
                fieldelement(Bemerkung; "Equipment Import".Bemerkung)
                {
                }
                fieldelement("Zubehör"; "Equipment Import"."Zubehör")
                {
                }
                fieldelement(Beleg; "Equipment Import".Beleg)
                {
                }
                fieldelement(BelegPfad; "Equipment Import"."Beleg Pfad")
                {
                }
                fieldelement(BildPfad; "Equipment Import"."Bild Pfad")
                {
                }
                fieldelement(BildDatei; "Equipment Import"."Bild Datei")
                {
                }
                fieldelement(Verliehen; "Equipment Import".Verliehen)
                {
                }
                fieldelement(Reparatur; "Equipment Import".Reparatur)
                {
                }
                fieldelement(xBereich; "Equipment Import".xBereich)
                {
                }
                fieldelement(xArt; "Equipment Import".xArt)
                {
                }
                fieldelement(xTyp; "Equipment Import".xTyp)
                {
                }
                fieldelement(xLfd; "Equipment Import".xLfdNr)
                {
                }
                fieldelement(xSerNoAuto; "Equipment Import".xSerNoAuto)
                {
                }
                fieldelement(Pfad2; "Equipment Import".Pfad2)
                {
                }
                fieldelement(Dateiname2; "Equipment Import".Dateiname2)
                {
                }
                fieldelement(Pfad3; "Equipment Import".Pfad3)
                {
                }
                fieldelement(Dateiname3; "Equipment Import".Dateiname3)
                {
                }
                fieldelement(Bereichsname; "Equipment Import".Bereichsname)
                {
                }
                fieldelement(BelegDateiname; "Equipment Import"."Beleg Dateiname")
                {
                }
                fieldelement(Aufbewahrungsort; "Equipment Import".Aufbewahrungsort)
                {
                }
                fieldelement(Angelegt; "Equipment Import".Angelegt)
                {
                }
                fieldelement(NurInterneMessungen; "Equipment Import".NurInterneMessung)
                {
                }
                fieldelement(Beleg2; "Equipment Import".Beleg2)
                {
                }
                fieldelement(BemerkungVDE; "Equipment Import"."Bemerkung VDE")
                {
                }
                fieldelement(BemerkungPSA; "Equipment Import"."Bemerkung PSA")
                {
                }
                fieldelement(BemerkungKalib; "Equipment Import"."Bemerkung Kalib")
                {
                }
            }
        }
    }

    requestpage
    {

        layout
        {
        }

        actions
        {
        }
    }

    trigger OnPostXmlPort()
    begin
        CreateEquipment;
    end;

    local procedure CreateEquipment()
    var
        rEq: Record Equipment;
        rEqEntry: Record "Equipment Check Entry";
        rImport: Record "Equipment Import";
        tTestType: Text[20];
        tDate: Text[20];
        irResource: Record Resource;
        SearchStr: Text[50];
    begin
        if rImport.FindSet then
            repeat
                rEq.Init;
                Evaluate(rEq.ID, rImport.ID);
                rEq.Type := rEq.Type::Equipment;
                rEq.Description := CopyStr(rImport.WerkzeugTyp, 1, 50);
                rEq.Manufacturer := CopyStr(rImport.Hersteller, 1, 50);
                rEq."Serial No." := CopyStr(rImport.SerNr, 1, 30);
                rEq."Serial No. Manufacturer" := CopyStr(rImport."SerNr Hersteller", 1, 30);
                rEq.Model := CopyStr(rImport.Herstellermodell, 1, 30);
                rEq."Tool Type" := CopyStr(rImport.WerkzeugTyp, 1, 30);
                rEq.Accessories := CopyStr(rImport.Zubehör, 1, 250);
                if rImport.NurInterneMessung <> 'FALSCH' then
                    rEq."Only internal use" := true;
                irResource.SetRange(Name, rImport.Verantwortlich);
                if irResource.FindFirst then
                    rEq.Validate(Responsible, irResource."No.")
                else
                    rEq."Responsible Name" := CopyStr(rImport.Verantwortlich, 1, 50);
                rEq.Repository := CopyStr(rImport.Aufbewahrungsort, 1, 50);
                rEq.Region := CopyStr(rImport.Region, 1, 30);
                Evaluate(rEq."Acquisition date", rImport.Angelegt);
                case rImport."PM Status" of
                    'verschrottet':
                        rEq.Status_old := rEq.Status_old::scrapped;
                    'gesperrt':
                        rEq.Status_old := rEq.Status_old::blocked;
                    else
                        if (rEq."Responsible Name" <> '') then
                            rEq.Status_old := rEq.Status_old::"loaned out";
                end;
                SearchStr := rImport.Nettopreis;
                SearchStr := DelChr(SearchStr, '=', 'ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz";:#+?ß!§$%&/()=');
                if StrPos(SearchStr, ' ') <> 0 then
                    SearchStr := CopyStr(SearchStr, 1, StrPos(SearchStr, ' ') - 1);
                if SearchStr <> '' then
                    Evaluate(rEq."Purchase Price", SearchStr);

                rEq."Path to Picture" := rImport."Bild Pfad" + rImport."Bild Datei";
                rEq.Insert;
                tTestType := 'KALIB';
                tDate := rImport."Nächste Kalib";
                if rImport.Kalibmodus <> '' then begin

                    if StrPos(rImport.Kalibmodus, 'DGUV') <> 0 then begin
                        tTestType := 'DGUV V3';
                        tDate := rImport."Nächste VDE Prüfung";
                    end;
                    if StrPos(rImport.Kalibmodus, 'UVV') <> 0 then begin
                        tTestType := 'UVV';
                        if rImport."Nächste VDE Prüfung" <> '' then
                            tDate := rImport."Nächste VDE Prüfung";
                        if rImport."Nächste PSA Prüfung" <> '' then
                            tDate := rImport."Nächste PSA Prüfung";
                    end;
                    if StrPos(rImport.Kalibmodus, 'BGV A3') <> 0 then begin
                        tTestType := 'BGV A3';
                        tDate := rImport."Nächste VDE Prüfung";
                    end;
                    if StrPos(rImport.Kalibmodus, 'BGV D36') <> 0 then begin
                        tTestType := 'BGV D36';
                        tDate := rImport."Nächste VDE Prüfung";
                    end;
                    if StrPos(rImport.Kalibmodus, 'VDE') <> 0 then begin
                        tTestType := 'VDE';
                        tDate := rImport."Nächste VDE Prüfung";
                    end;
                    if StrPos(rImport.Kalibmodus, 'BGV D8') <> 0 then begin
                        tTestType := 'BGV D8';
                        tDate := rImport."Nächste VDE Prüfung";
                    end;
                    if StrPos(rImport.Kalibmodus, 'BGR 198') <> 0 then begin
                        tTestType := 'BGR 198';
                        tDate := rImport."Nächste PSA Prüfung";
                    end;
                end;
                if (tTestType <> '') and (tDate <> '') then begin
                    rEqEntry.Init;
                    rEqEntry.ID := rEq.ID;
                    rEqEntry."Entry Type" := rEqEntry."Entry Type"::test;
                    rEqEntry.Validate("Test Type", tTestType);
                    Evaluate(rEqEntry.Date, tDate);
                    rEqEntry.Open := true;
                    rEqEntry.Insert(true);
                end;
            until rImport.Next = 0;
    end;
}

