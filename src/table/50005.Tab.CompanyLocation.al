table 50005 "HISCompany Location"
{
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-11-10  stw     906         Created
    //                         910         Insert new fields
    //                                       50 "Footer Logo" (BLOB)
    //                                       100..136 for Footer Text (Text50)
    // 
    // ---------------------------------------------------------------
    // HÖRMANN INFORMATIONSSYSTEME GmbH
    // ---------------------------------------------------------------
    // No. Update  Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 HIS057  2020-06-02  DAKO    HIS057       Footer Text Right Size 150
    // 002 HIS092  2020-06-22  DAKO    HIS092       Footer Text Left 8/9  and right 8/9 added.
    // 003 HIS     2023-11-07  DAKO                 New Field "VAT Registration No."

    Caption = 'Company Location';

    fields
    {
        field(1; "Code"; Code[10])
        {
            Caption = 'Code';
            NotBlank = true;
        }
        field(10; Name; Text[50])
        {
            Caption = 'Name';
        }
        field(11; "Name 2"; Text[50])
        {
            Caption = 'Name 2';
        }
        field(12; Address; Text[50])
        {
            Caption = 'Address';
        }
        field(13; "Address 2"; Text[50])
        {
            Caption = 'Address 2';
        }
        field(14; City; Text[30])
        {
            Caption = 'City';
            TableRelation = IF ("Country/Region Code" = CONST ('')) "Post Code".City
            ELSE
            IF ("Country/Region Code" = FILTER (<> '')) "Post Code".City WHERE ("Country/Region Code" = FIELD ("Country/Region Code"));
            //This property is currently not supported
            //TestTableRelation = false;
            ValidateTableRelation = false;

            trigger OnValidate()
            begin
                PostCode.ValidateCity(City, "Post Code", County, "Country/Region Code", (CurrFieldNo <> 0) and GuiAllowed);
            end;
        }
        field(15; "Phone No."; Text[30])
        {
            Caption = 'Phone No.';
            ExtendedDatatype = PhoneNo;
        }
        field(16; "Fax No."; Text[30])
        {
            Caption = 'Fax No.';
        }
        field(17; "Post Code"; Code[20])
        {
            Caption = 'Post Code';
            TableRelation = IF ("Country/Region Code" = CONST ('')) "Post Code"
            ELSE
            IF ("Country/Region Code" = FILTER (<> '')) "Post Code" WHERE ("Country/Region Code" = FIELD ("Country/Region Code"));
            //This property is currently not supported
            //TestTableRelation = false;
            ValidateTableRelation = false;

            trigger OnValidate()
            begin
                PostCode.ValidatePostCode(City, "Post Code", County, "Country/Region Code", (CurrFieldNo <> 0) and GuiAllowed);
            end;
        }
        field(18; "E-Mail"; Text[80])
        {
            Caption = 'E-Mail';
            ExtendedDatatype = EMail;
        }
        field(19; "Home Page"; Text[90])
        {
            Caption = 'Home Page';
            ExtendedDatatype = URL;
        }
        field(20; "Country/Region Code"; Code[10])
        {
            Caption = 'Country/Region Code';
            TableRelation = "Country/Region";
        }
        field(21; "Letter Short Address"; Text[90])
        {
            Caption = 'Letter Short Address';
        }
        field(22; County; Text[30])
        {
            Caption = 'County';
        }
        field(50; "Footer Logo"; BLOB)
        {
            Caption = 'Footer Logo';
            SubType = Bitmap;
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
            Description = 'HIS';
        }
        field(108; "Footer Text Left 9"; Text[100])
        {
            Caption = 'Footer Text Left 9';
            Description = 'HIS';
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
            Description = 'HIS';
        }
        field(138; "Footer Text Right 9"; Text[150])
        {
            Caption = 'Footer Text Right 9';
            Description = 'HIS';
        }
        field(50000; "VAT Registration No."; Text[20])
        {
            Caption = 'VAT Registration No.';
            DataClassification = ToBeClassified;
            Description = 'HIS';
        }
    }

    keys
    {
        key(Key1; "Code")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }

    var
        PostCode: Record "Post Code";
}

