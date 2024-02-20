table 50015 "HISEquipment Import"
{
    Caption = 'HISEquipment Import';
    DataClassification = CustomerContent;
    fields
    {
        field(1; ID; Text[10])
        {
            Caption = 'ID';
        }
        field(2; P_W; Code[10])
        {
            Caption = 'P_W';
        }
        field(3; WerkzeugTyp; Text[100])
        {
            Caption = 'WerkzeugTyp';
        }
        field(4; Hersteller; Text[80])
        {
            Caption = 'Hersteller';
        }
        field(5; Herstellermodell; Text[100])
        {
            Caption = 'Herstellermodell';
        }
        field(6; SerNr; Text[60])
        {
            Caption = 'SerNr';
        }
        field(7; "SerNr Hersteller"; Text[60])
        {
            Caption = 'SerNr Hersteller';
        }
        field(8; Nettopreis; Text[40])
        {
            Caption = 'Nettopreis';
        }
        field(9; Verantwortlich; Text[60])
        {
            Caption = 'Verantwortlich';
        }
        field(10; Region; Text[50])
        {
            Caption = 'Region';
        }
        field(11; von; Text[30])
        {
            Caption = 'von';
        }
        field(12; bis; Text[30])
        {
            Caption = 'bis';
        }
        field(13; Kalibmodus; Text[100])
        {
            Caption = 'Kalibmodus';
        }
        field(14; "VDE Prüfung WZ"; Text[30])
        {
            Caption = 'VDE Prüfung WZ';
        }
        field(15; "Nächste VDE Prüfung"; Text[30])
        {
            Caption = 'Nächste VDE Prüfung';
        }
        field(16; "Letzte PSA Prüfung"; Text[30])
        {
            Caption = 'Letzte PSA Prüfung';
        }
        field(17; "Nächste PSA Prüfung"; Text[30])
        {
            Caption = 'Nächste PSA Prüfung';
        }
        field(18; "Letzte Kalib"; Text[30])
        {
            Caption = 'Letzte Kalib';
        }
        field(19; "Nächste Kalib"; Text[30])
        {
            Caption = 'Nächste Kalib';
        }
        field(20; "PM Status berechnet"; Text[50])
        {
            Caption = 'PM Status berechnet';
        }
        field(21; "PM Status"; Text[50])
        {
            Caption = 'PM Status';
        }
        field(22; Bemerkung; Text[100])
        {
            Caption = 'Bemerkung';
        }
        field(23; "Zubehör"; Text[250])
        {
            Caption = 'Zubehör';
        }
        field(24; Beleg; Text[100])
        {
            Caption = 'Beleg';
        }
        field(25; "Beleg Pfad"; Text[100])
        {
            Caption = 'Beleg Pfad';
        }
        field(26; "Bild Pfad"; Text[120])
        {
            Caption = 'Bild Pfad';
        }
        field(27; "Bild Datei"; Text[100])
        {
            Caption = 'Bild Datei';
        }
        field(28; Verliehen; Text[20])
        {
            Caption = 'Verliehen';
        }
        field(29; Reparatur; Text[20])
        {
            Caption = 'Reparatur';
        }
        field(30; xBereich; Text[100])
        {
            Caption = 'xBereich';
        }
        field(31; xArt; Text[100])
        {
            Caption = 'xArt';
        }
        field(32; xTyp; Text[100])
        {
            Caption = 'xTyp';
        }
        field(33; xLfdNr; Text[100])
        {
            Caption = 'xLfdNr';
        }
        field(34; xSerNoAuto; Text[100])
        {
            Caption = 'xSerNoAuto';
        }
        field(35; Pfad2; Text[120])
        {
            Caption = 'Pfad2';
        }
        field(36; Dateiname2; Text[100])
        {
            Caption = 'Dateiname2';
        }
        field(37; Pfad3; Text[100])
        {
            Caption = 'Pfad3';
        }
        field(38; Dateiname3; Text[100])
        {
            Caption = 'Dateiname3';
        }
        field(39; Bereichsname; Text[100])
        {
            Caption = 'Bereichsname';
        }
        field(40; "Beleg Dateiname"; Text[150])
        {
            Caption = 'Beleg Dateiname';
        }
        field(41; Aufbewahrungsort; Text[100])
        {
            Caption = 'Aufbewahrungsort';
        }
        field(42; Angelegt; Text[30])
        {
            Caption = 'Angelegt';
        }
        field(43; NurInterneMessung; Text[100])
        {
            Caption = 'NurInterneMessung';
        }
        field(44; Beleg2; Text[100])
        {
            Caption = 'Beleg2';
        }
        field(45; "Bemerkung VDE"; Text[150])
        {
            Caption = 'Bemerkung VDE';
        }
        field(46; "Bemerkung PSA"; Text[150])
        {
            Caption = 'Bemerkung PSA';
        }
        field(47; "Bemerkung Kalib"; Text[150])
        {
            Caption = 'Bemerkung Kalib';
        }
    }

    keys
    {
        key(Key1; ID)
        {
            Clustered = true;
        }
    }
}
