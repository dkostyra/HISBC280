table 50046 "HISK-NAV Import PSP"
{

    fields
    {
        field(1; Index; Integer)
        {
            AutoIncrement = false;
            DataClassification = ToBeClassified;
        }
        field(2; Organisationseinheit; Code[10])
        {
            DataClassification = ToBeClassified;
        }
        field(3; Projektnummer; Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(4; Nachtragsnummer; Integer)
        {
            DataClassification = ToBeClassified;
        }
        field(5; Kostenstelle; Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(6; Startdatum; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(7; Enddatum; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(8; "GK-Zuschlag Stunden"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(9; "GK-Zuschlag Material"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(10; "LV-Nr."; Code[10])
        {
            DataClassification = ToBeClassified;
        }
        field(11; Arbeitspaketcode; Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(12; Budgetzeile; Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(13; "Std_Nr."; Integer)
        {
            DataClassification = ToBeClassified;
        }
        field(14; Beschreibung; Text[100])
        {
            DataClassification = ToBeClassified;
        }
        field(15; Menge; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(16; Einstandspreis; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(17; Einstandsbetrag; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(18; Verkaufspreis; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(19; Zuschlagsfaktor; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(20; "Verkaufsbetrag calc"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(21; "Verkaufsbetrag adjust"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(22; Budgetart; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = 'Resource,Item,Account (G/L),Group (Resource)';
            OptionMembers = Resource,Item,"Account (G/L)","Group (Resource)";
        }
        field(100; "Sorting"; Code[10])
        {
            DataClassification = ToBeClassified;
        }
        field(101; "Hierarchy1 Description"; Text[50])
        {
            DataClassification = ToBeClassified;
        }
        field(102; "Hierarchy2 Description"; Text[50])
        {
            DataClassification = ToBeClassified;
        }
        field(103; "Parent Sorting"; Code[10])
        {
            DataClassification = ToBeClassified;
        }
        field(104; DecSort; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(105; IntSortH1; Integer)
        {
            DataClassification = ToBeClassified;
        }
        field(106; IntSortH2; Integer)
        {
            DataClassification = ToBeClassified;
        }
    }

    keys
    {
        key(Key1; Index)
        {
            Clustered = true;
        }
        key(Key2; Arbeitspaketcode, Budgetzeile)
        {
        }
        key(Key3; "Parent Sorting", Sorting)
        {
        }
    }

    fieldgroups
    {
    }
}

