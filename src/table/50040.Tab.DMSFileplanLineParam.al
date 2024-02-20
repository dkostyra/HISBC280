table 50040 "HISDMS Fileplan Line Param"
{
    Caption = 'HISDMS Fileplan Line Param';
    DataClassification = CustomerContent;
    // ---------------------------------------------------------------
    // KUMAVISION Projekt SQ Products AG
    // ---------------------------------------------------------------
    // No.         Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 000         2019-03-29  KHA     133          Create Page

    fields
    {
        field(1; "Table Id"; Integer)
        {
            Caption = 'Table Id';
        }
        field(2; Template; Text[250])
        {
            Caption = 'Template';
        }
        field(10; TextField1; Text[250])
        {
            Caption = 'TextField1';
        }
        field(11; TextField2; Text[250])
        {
            Caption = 'TextField2';
        }
        field(12; TextField3; Text[250])
        {
            Caption = 'TextField3';
        }
        field(13; TextField4; Text[250])
        {
            Caption = 'TextField4';
        }
        field(20; IntField1; Integer)
        {
            Caption = 'IntField1';
        }
        field(21; IntField2; Integer)
        {
            Caption = 'IntField2';
        }
        field(30; OptionField1; Option)
        {
            Caption = 'OptionField1';
            OptionCaption = '0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20';
            OptionMembers = "0","1","2","3","4","5","6","7","8","9","10","11","12","13","14","15","16","17","18","19","20";
        }
        field(31; OptionField2; Option)
        {
            Caption = 'OptionField2';
            OptionCaption = '0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20';
            OptionMembers = "0","1","2","3","4","5","6","7","8","9","10","11","12","13","14","15","16","17","18","19","20";
        }
        field(40; BoolField1; Boolean)
        {
            Caption = 'BoolField1';
        }
        field(41; BoolField2; Boolean)
        {
            Caption = 'BoolField2';
        }
    }

    keys
    {
        key(Key1; "Table Id")
        {
            Clustered = true;
        }
    }
}
