table 50011 "HISLocation Document Text"
{
    // ---------------------------------------------------------------
    // HÖRMANN INFORMATIONSSYSTEME GmbH
    // ---------------------------------------------------------------
    // No. Update  Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 HIS109  2020-08-12  DAKO    100057653    New Object.

    Caption = 'Location Document Text';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Company Location Code"; Code[10])
        {
            Caption = 'Company Location Code';
        }
        field(2; "Language Code"; Code[10])
        {
            Caption = 'Language Code';
            TableRelation = Language.Code;
        }
        field(3; Standard; Boolean)
        {
            Caption = 'Standard';
        }
        field(100; "Footer Text Left 1"; Text[100])
        {
            Caption = 'Footer Text Left 1';
        }
        field(101; "Footer Text Left 2"; Text[100])
        {
            Caption = 'Footer Text Left 2';
        }
        field(102; "Footer Text Left 3"; Text[100])
        {
            Caption = 'Footer Text Left 3';
        }
        field(103; "Footer Text Left 4"; Text[100])
        {
            Caption = 'Footer Text Left 4';
        }
        field(104; "Footer Text Left 5"; Text[100])
        {
            Caption = 'Footer Text Left 5';
        }
        field(105; "Footer Text Left 6"; Text[100])
        {
            Caption = 'Footer Text Left 6';
        }
        field(106; "Footer Text Left 7"; Text[100])
        {
            Caption = 'Footer Text Left 7';
        }
        field(107; "Footer Text Left 8"; Text[100])
        {
            Caption = 'Footer Text Left 8';
        }
        field(108; "Footer Text Left 9"; Text[100])
        {
            Caption = 'Footer Text Left 9';
        }
        field(110; "Footer Text Center-Left 1"; Text[50])
        {
            Caption = 'Footer Text Center-Left 1';
        }
        field(111; "Footer Text Center-Left 2"; Text[50])
        {
            Caption = 'Footer Text Center-Left 2';
        }
        field(112; "Footer Text Center-Left 3"; Text[50])
        {
            Caption = 'Footer Text Center-Left 3';
        }
        field(113; "Footer Text Center-Left 4"; Text[50])
        {
            Caption = 'Footer Text Center-Left 4';
        }
        field(114; "Footer Text Center-Left 5"; Text[50])
        {
            Caption = 'Footer Text Center-Left 5';
        }
        field(115; "Footer Text Center-Left 6"; Text[50])
        {
            Caption = 'Footer Text Center-Left 6';
        }
        field(116; "Footer Text Center-Left 7"; Text[50])
        {
            Caption = 'Footer Text Center-Left 7';
        }
        field(120; "Footer Text Center-Right 1"; Text[50])
        {
            Caption = 'Footer Text Center-Right 1';
        }
        field(121; "Footer Text Center-Right 2"; Text[50])
        {
            Caption = 'Footer Text Center-Right 2';
        }
        field(122; "Footer Text Center-Right 3"; Text[50])
        {
            Caption = 'Footer Text Center-Right 3';
        }
        field(123; "Footer Text Center-Right 4"; Text[50])
        {
            Caption = 'Footer Text Center-Right 4';
        }
        field(124; "Footer Text Center-Right 5"; Text[50])
        {
            Caption = 'Footer Text Center-Right 5';
        }
        field(125; "Footer Text Center-Right 6"; Text[50])
        {
            Caption = 'Footer Text Center-Right 6';
        }
        field(126; "Footer Text Center-Right 7"; Text[50])
        {
            Caption = 'Footer Text Center-Right 7';
        }
        field(130; "Footer Text Right 1"; Text[150])
        {
            Caption = 'Footer Text Right 1';
        }
        field(131; "Footer Text Right 2"; Text[150])
        {
            Caption = 'Footer Text Right 2';
        }
        field(132; "Footer Text Right 3"; Text[150])
        {
            Caption = 'Footer Text Right 3';
        }
        field(133; "Footer Text Right 4"; Text[150])
        {
            Caption = 'Footer Text Right 4';
        }
        field(134; "Footer Text Right 5"; Text[150])
        {
            Caption = 'Footer Text Right 5';
        }
        field(135; "Footer Text Right 6"; Text[150])
        {
            Caption = 'Footer Text Right 6';
        }
        field(136; "Footer Text Right 7"; Text[150])
        {
            Caption = 'Footer Text Right 7';
        }
        field(137; "Footer Text Right 8"; Text[150])
        {
            Caption = 'Footer Text Right 8';
        }
        field(138; "Footer Text Right 9"; Text[150])
        {
            Caption = 'Footer Text Right 9';
        }
    }

    keys
    {
        key(Key1; "Company Location Code", "Language Code")
        {
            Clustered = true;
        }
    }
}
