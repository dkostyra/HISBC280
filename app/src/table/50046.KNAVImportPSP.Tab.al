table 50046 "HISK-NAV Import PSP"
{
    Caption = 'K-NAV Import PSP';
    DataClassification = CustomerContent;
    fields
    {
        field(1; Index; Integer)
        {
            AutoIncrement = false;
            Caption = 'Index';
        }
        field(2; Organisationseinheit; Code[10])
        {
            Caption = 'Organisationseinheit';
        }
        field(3; Projektnummer; Code[20])
        {
            Caption = 'Projektnummer';
        }
        field(4; Nachtragsnummer; Code[20])
        {
            Caption = 'Nachtragsnummer';
            TableRelation = HISSupplementNumber.Code;
            ValidateTableRelation = false;
        }
        field(5; Kostenstelle; Code[20])
        {
            Caption = 'Kostenstelle';
        }
        field(6; Startdatum; Date)
        {
            Caption = 'Startdatum';
        }
        field(7; Enddatum; Date)
        {
            Caption = 'Enddatum';
        }
        field(8; "GK-Zuschlag Stunden"; Decimal)
        {
            Caption = 'GK-Zuschlag Stunden';
        }
        field(9; "GK-Zuschlag Material"; Decimal)
        {
            Caption = 'GK-Zuschlag Material';
        }
        field(10; "LV-Nr."; Code[10])
        {
            Caption = 'LV-Nr.';
        }
        field(11; Arbeitspaketcode; Code[20])
        {
            Caption = 'Arbeitspaketcode';
        }
        field(12; Budgetzeile; Code[20])
        {
            Caption = 'Budgetzeile';
        }
        field(13; "Std_Nr."; Integer)
        {
            Caption = 'Std_Nr.';
        }
        field(14; Beschreibung; Text[100])
        {
            Caption = 'Beschreibung';
        }
        field(15; Menge; Decimal)
        {
            Caption = 'Menge';
        }
        field(16; Einstandspreis; Decimal)
        {
            Caption = 'Einstandspreis';
        }
        field(17; Einstandsbetrag; Decimal)
        {
            Caption = 'Einstandsbetrag';
        }
        field(18; Verkaufspreis; Decimal)
        {
            Caption = 'Verkaufspreis';
        }
        field(19; Zuschlagsfaktor; Decimal)
        {
            Caption = 'Zuschlagsfaktor';
        }
        field(20; "Verkaufsbetrag calc"; Decimal)
        {
            Caption = 'Verkaufsbetrag calc';
        }
        field(21; "Verkaufsbetrag adjust"; Decimal)
        {
            Caption = 'Verkaufsbetrag adjust';
        }
        field(22; Budgetart; Enum KVSPSAJobBudgetLineType)
        {
            Caption = 'Budgetart';
        }
        field(23; Projektergebnis; Decimal)
        {
            Caption = 'Projektergebnis';
        }
        field(24; DBI; Decimal)
        {
            Caption = 'DBI';
        }
        field(25; DBII; Decimal)
        {
            Caption = 'DBII';
        }
        field(100; "Sorting"; Code[10])
        {
            Caption = 'Sorting';
        }
        field(101; "Hierarchy1 Description"; Text[50])
        {
            Caption = 'Hierarchy1 Description';
        }
        field(102; "Hierarchy2 Description"; Text[50])
        {
            Caption = 'Hierarchy2 Description';
        }
        field(103; "Parent Sorting"; Code[10])
        {
            Caption = 'Parent Sorting';
        }
        field(104; DecSort; Decimal)
        {
            Caption = 'DecSort';
        }
        field(105; IntSortH1; Integer)
        {
            Caption = 'IntSortH1';
        }
        field(106; IntSortH2; Integer)
        {
            Caption = 'IntSortH2';
        }
        field(107; "Old Import"; Boolean)
        {
            Caption = 'Old Import';
        }
        field(108; IntSortH3; Integer)
        {
            Caption = 'IntSortH3';
        }
        Field(111; "Position No."; Text[10])
        {
            Caption = 'Position No.';
        }
        Field(112; Hierarchy1; Text[50])
        {
            Caption = 'Hierarchy 1';
            FieldClass = FlowField;
            CalcFormula = lookup("KVSPSAWork Package"."HISHierarchy 1" where(Code = field(Arbeitspaketcode)));
        }
        Field(113; Hierarchy2; Text[50])
        {
            Caption = 'Hierarchy 2';
            FieldClass = FlowField;
            CalcFormula = lookup("KVSPSAWork Package"."HISHierarchy 2" where(Code = field(Arbeitspaketcode)));
        }
        Field(114; Indentation; Integer)
        {
            Caption = 'Indentation';
        }
    }

    keys
    {
        key(Key1; Index)
        {
            Clustered = true;
        }
        key(Key2; Arbeitspaketcode, Budgetzeile) { }
        key(Key3; "Parent Sorting", Sorting) { }
        key(Key4; IntSortH1, IntSortH2, IntSortH3, DecSort) { }
        key(key5; "Position No.") { }
        key(Key6; "Hierarchy1 Description", "Hierarchy2 Description") { }
        key(Key7; IntSortH1, IntSortH2, Arbeitspaketcode) { }
        key(Key8; Menge, Einstandsbetrag) { }
    }
}
