tableextension 50223 HIStableextension50223 extends KVSKBADocumentTextTranslation
{
    // #1..31
    // 
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-11-16  stw     66           New Fields added: 50000 - 500012 Text50-150
    // 
    // ---------------------------------------------------------------
    // HÖRMANN INFORMATIONSSYSTEME GmbH
    // ---------------------------------------------------------------
    // No. Update  Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 HIS057  2020-02-04  DAKO    100049561    Some fields enlarged from 50 to 100
    fields
    {
        modify("Footer Text Left 1")
        {

            //Unsupported feature: Property Modification (Data type) on ""Footer Text Left 1"(Field 10)".

            Description = 'HIS Incr. from 50 to 100';
        }
        modify("Footer Text Left 2")
        {

            //Unsupported feature: Property Modification (Data type) on ""Footer Text Left 2"(Field 11)".

            Description = 'HIS Incr. from 50 to 100';
        }
        modify("Footer Text Left 3")
        {

            //Unsupported feature: Property Modification (Data type) on ""Footer Text Left 3"(Field 12)".

            Description = 'HIS Incr. from 50 to 100';
        }
        modify("Footer Text Left 4")
        {

            //Unsupported feature: Property Modification (Data type) on ""Footer Text Left 4"(Field 13)".

            Description = 'HIS Incr. from 50 to 100';
        }
        modify("Footer Text Right 1")
        {

            //Unsupported feature: Property Modification (Data type) on ""Footer Text Right 1"(Field 40)".

            Description = 'HIS Incr. from 50 to 150';
        }
        modify("Footer Text Right 2")
        {

            //Unsupported feature: Property Modification (Data type) on ""Footer Text Right 2"(Field 41)".

            Description = 'HIS Incr. from 50 to 150';
        }
        modify("Footer Text Right 3")
        {

            //Unsupported feature: Property Modification (Data type) on ""Footer Text Right 3"(Field 42)".

            Description = 'HIS Incr. from 50 to 150';
        }
        modify("Footer Text Right 4")
        {

            //Unsupported feature: Property Modification (Data type) on ""Footer Text Right 4"(Field 43)".

            Description = 'HIS Incr. from 50 to 150';
        }
        field(50000; "HISFooter Text Left 5"; Text[100])
        {
            Caption = 'Footer Text Left 5';
            DataClassification = CustomerContent;
            Description = 'HIS';
        }
        field(50001; "HISFooter Text Left 6"; Text[100])
        {
            Caption = 'Footer Text Left 6';
            DataClassification = CustomerContent;
            Description = 'HIS';
        }
        field(50002; "HISFooter Text Left 7"; Text[100])
        {
            Caption = 'Footer Text Left 7';
            DataClassification = CustomerContent;
            Description = 'HIS';
        }
        field(50003; "HISFooter Text Right 5"; Text[150])
        {
            Caption = 'Footer Text Right 5';
            DataClassification = CustomerContent;
            Description = 'HIS';
        }
        field(50004; "HISFooter Text Right 6"; Text[150])
        {
            Caption = 'Footer Text Right 6';
            DataClassification = CustomerContent;
            Description = 'HIS';
        }
        field(50005; "HISFooter Text Right 7"; Text[150])
        {
            Caption = 'Footer Text Right 7';
            DataClassification = CustomerContent;
            Description = 'HIS';
        }
        field(50006; "HISFooter Text Center 1"; Text[50])
        {
            Caption = 'Footer Text Center 1';
            DataClassification = CustomerContent;
        }
        field(50007; "HISFooter Text Center 2"; Text[50])
        {
            Caption = 'Footer Text Center 2';
            DataClassification = CustomerContent;
        }
        field(50008; "HISFooter Text Center 3"; Text[50])
        {
            Caption = 'Footer Text Center 3';
            DataClassification = CustomerContent;
        }
        field(50009; "HISFooter Text Center 4"; Text[50])
        {
            Caption = 'Footer Text Center 4';
            DataClassification = CustomerContent;
        }
        field(50010; "HISFooter Text Center 5"; Text[50])
        {
            Caption = 'Footer Text Center 5';
            DataClassification = CustomerContent;
        }
        field(50011; "HISFooter Text Center 6"; Text[50])
        {
            Caption = 'Footer Text Center 6';
            DataClassification = CustomerContent;
        }
        field(50012; "HISFooter Text Center 7"; Text[60])
        {
            Caption = 'Footer Text Center 7';
            DataClassification = CustomerContent;
        }
    }
}

