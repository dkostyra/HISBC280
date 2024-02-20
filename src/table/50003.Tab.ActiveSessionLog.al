table 50003 "HISActive Session Log"
{
    // ---------------------------------------------------------------
    // KUMAVISION AG
    // ---------------------------------------------------------------
    // No. Update  Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 KVS014  2019-09-27  dko/stw 802          created

    Caption = 'Active Session Log';
    DataClassification = CustomerContent;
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
            CalcFormula = average("HISActive Session Log"."No. Limited User" where(Date = field(Date),
                                                                                 Company = field(Company),
                                                                                 Identation = const(1)));
            Caption = 'Avg. Limited User';
            Editable = false;
            FieldClass = FlowField;
        }
        field(9; "Avg. Full User"; Decimal)
        {
            CalcFormula = average("HISActive Session Log"."No. Full User" where(Date = field(Date),
                                                                              Company = field(Company),
                                                                              Identation = const(1)));
            Caption = 'Avg. Full User';
            Editable = false;
            FieldClass = FlowField;
        }
        field(10; "Max. Limited User"; Decimal)
        {
            CalcFormula = max("HISActive Session Log"."No. Limited User" where(Date = field("Date Filter"),
                                                                             Company = field(Company),
                                                                             Identation = const(1)));
            Caption = 'Max. Limited User';
            Editable = false;
            FieldClass = FlowField;
        }
        field(11; "Max Full User"; Decimal)
        {
            CalcFormula = max("HISActive Session Log"."No. Full User" where(Date = field("Date Filter"),
                                                                          Company = field(Company),
                                                                          Identation = const(1)));
            Caption = 'Max. Full User';
            Editable = false;
            FieldClass = FlowField;
        }
        field(100; "Date Filter"; Date)
        {
            Caption = 'Datumsfilter';
            FieldClass = FlowFilter;
        }
        field(101; Identation; Integer)
        {
            Caption = 'Identation';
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
            Caption = 'Usage Full User %';
        }
        field(107; "Usage Limited User %"; Decimal)
        {
            Caption = 'Usage Limited User %';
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
}
