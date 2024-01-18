table 50015 "HISEquipment Import"
{

    fields
    {
        field(1; ID; Text[10])
        {
        }
        field(2; P_W; Code[10])
        {
        }
        field(3; WerkzeugTyp; Text[100])
        {
        }
        field(4; Hersteller; Text[80])
        {
        }
        field(5; Herstellermodell; Text[100])
        {
        }
        field(6; SerNr; Text[60])
        {
        }
        field(7; "SerNr Hersteller"; Text[60])
        {
        }
        field(8; Nettopreis; Text[40])
        {
        }
        field(9; Verantwortlich; Text[60])
        {
        }
        field(10; Region; Text[50])
        {
        }
        field(11; von; Text[30])
        {
        }
        field(12; bis; Text[30])
        {
        }
        field(13; Kalibmodus; Text[100])
        {
        }
        field(14; "VDE Prüfung WZ"; Text[30])
        {
        }
        field(15; "Nächste VDE Prüfung"; Text[30])
        {
        }
        field(16; "Letzte PSA Prüfung"; Text[30])
        {
        }
        field(17; "Nächste PSA Prüfung"; Text[30])
        {
        }
        field(18; "Letzte Kalib"; Text[30])
        {
        }
        field(19; "Nächste Kalib"; Text[30])
        {
        }
        field(20; "PM Status berechnet"; Text[50])
        {
        }
        field(21; "PM Status"; Text[50])
        {
        }
        field(22; Bemerkung; Text[100])
        {
        }
        field(23; "Zubehör"; Text[250])
        {
        }
        field(24; Beleg; Text[100])
        {
        }
        field(25; "Beleg Pfad"; Text[100])
        {
        }
        field(26; "Bild Pfad"; Text[120])
        {
        }
        field(27; "Bild Datei"; Text[100])
        {
        }
        field(28; Verliehen; Text[20])
        {
        }
        field(29; Reparatur; Text[20])
        {
        }
        field(30; xBereich; Text[100])
        {
        }
        field(31; xArt; Text[100])
        {
        }
        field(32; xTyp; Text[100])
        {
        }
        field(33; xLfdNr; Text[100])
        {
        }
        field(34; xSerNoAuto; Text[100])
        {
        }
        field(35; Pfad2; Text[120])
        {
        }
        field(36; Dateiname2; Text[100])
        {
        }
        field(37; Pfad3; Text[100])
        {
        }
        field(38; Dateiname3; Text[100])
        {
        }
        field(39; Bereichsname; Text[100])
        {
        }
        field(40; "Beleg Dateiname"; Text[150])
        {
        }
        field(41; Aufbewahrungsort; Text[100])
        {
        }
        field(42; Angelegt; Text[30])
        {
        }
        field(43; NurInterneMessung; Text[100])
        {
        }
        field(44; Beleg2; Text[100])
        {
        }
        field(45; "Bemerkung VDE"; Text[150])
        {
        }
        field(46; "Bemerkung PSA"; Text[150])
        {
        }
        field(47; "Bemerkung Kalib"; Text[150])
        {
        }
    }

    keys
    {
        key(Key1; ID)
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }
}

