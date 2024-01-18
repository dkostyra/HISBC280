table 50003 "HISActive Session Log"
{
    // ---------------------------------------------------------------
    // KUMAVISION AG
    // ---------------------------------------------------------------
    // No. Update  Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 KVS014  2019-09-27  dko/stw 802          created

    Caption = 'Active Session Log';
    DataPerCompany = false;

    fields
    {
        field(1; "Entry No."; Integer)
        {
            AutoIncrement = true;
            Caption = 'Entry No.';
        }
        field(2; Company; Text[50])
        {
            Caption = 'Company';
        }
        field(3; "No. Limited User"; Decimal)
        {
            Caption = 'No. Limited User';
        }
        field(4; "No. Full User"; Decimal)
        {
            Caption = 'No. Full User';
        }
        field(5; "Date and Time"; DateTime)
        {
            Caption = 'Date and Time';
        }
        field(6; "Date"; Date)
        {
            Caption = 'Date';
        }
        field(7; "Time"; Time)
        {
            Caption = 'Time';
        }
        field(8; "Avg. Limited User"; Decimal)
        {
            CalcFormula = Average ("Active Session Log"."No. Limited User" WHERE (Date = FIELD (Date),
                                                                                 Company = FIELD (Company),
                                                                                 Identation = CONST (1)));
            Caption = 'Avg. Limited User';
            Editable = false;
            FieldClass = FlowField;
        }
        field(9; "Avg. Full User"; Decimal)
        {
            CalcFormula = Average ("Active Session Log"."No. Full User" WHERE (Date = FIELD (Date),
                                                                              Company = FIELD (Company),
                                                                              Identation = CONST (1)));
            Caption = 'Avg. Full User';
            FieldClass = FlowField;
        }
        field(10; "Max. Limited User"; Decimal)
        {
            CalcFormula = Max ("Active Session Log"."No. Limited User" WHERE (Date = FIELD ("Date Filter"),
                                                                             Company = FIELD (Company),
                                                                             Identation = CONST (1)));
            Caption = 'Max. Limited User';
            FieldClass = FlowField;
        }
        field(11; "Max Full User"; Decimal)
        {
            CalcFormula = Max ("Active Session Log"."No. Full User" WHERE (Date = FIELD ("Date Filter"),
                                                                          Company = FIELD (Company),
                                                                          Identation = CONST (1)));
            Caption = 'Max. Full User';
            FieldClass = FlowField;
        }
        field(100; "Date Filter"; Date)
        {
            Caption = 'Datumsfilter';
            FieldClass = FlowFilter;
        }
        field(101; Identation; Integer)
        {
        }
        field(102; "Company Code"; Code[10])
        {
            Caption = 'Company Code';
        }
        field(103; "Link to Database"; Text[250])
        {
            Caption = 'Link to Database';
        }
        field(104; "No. of licensed full User"; Integer)
        {
            Caption = 'No. of licensed full User';
        }
        field(105; "No of licensed limited User"; Integer)
        {
            Caption = 'No of licensed limited User';
        }
        field(106; "Usage Full User %"; Decimal)
        {
        }
        field(107; "Usage Limited User %"; Decimal)
        {
        }
    }

    keys
    {
        key(Key1; "Entry No.")
        {
            Clustered = true;
        }
        key(Key2; Company, Date)
        {
        }
        key(Key3; "Company Code", Date)
        {
        }
    }

    fieldgroups
    {
    }
}

