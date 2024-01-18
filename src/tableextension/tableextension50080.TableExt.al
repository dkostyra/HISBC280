tableextension 50080 HIStableextension50080 extends "Contact Mailing Group"
{
    // HIS.DAKO  2023-09-26  New Fields 50000..50014
    fields
    {
        field(50000; "HISE-Mail"; Text[100])
        {
            CalcFormula = Lookup (Contact."E-Mail" WHERE ("No." = FIELD ("Contact No.")));
            Caption = 'E-Mail';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50001; HISAddress; Text[100])
        {
            CalcFormula = Lookup (Contact.Address WHERE ("No." = FIELD ("Contact No.")));
            Caption = 'Address';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50002; "HISAddress 2"; Text[100])
        {
            CalcFormula = Lookup (Contact."Address 2" WHERE ("No." = FIELD ("Contact No.")));
            Caption = 'Address 2';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50003; "HISPost Code"; Code[20])
        {
            CalcFormula = Lookup (Contact."Post Code" WHERE ("No." = FIELD ("Contact No.")));
            Caption = 'Post Code';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50004; HISCity; Text[30])
        {
            CalcFormula = Lookup (Contact.City WHERE ("No." = FIELD ("Contact No.")));
            Caption = 'City';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50005; "HISFirst Name"; Text[30])
        {
            CalcFormula = Lookup (Contact."First Name" WHERE ("No." = FIELD ("Contact No.")));
            Caption = 'First Name';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50006; HISSurname; Text[30])
        {
            CalcFormula = Lookup (Contact.Surname WHERE ("No." = FIELD ("Contact No.")));
            Caption = 'Surname';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50007; "HISJob Title"; Text[30])
        {
            CalcFormula = Lookup (Contact."Job Title" WHERE ("No." = FIELD ("Contact No.")));
            Caption = 'Job Title';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50008; "HISPhone No."; Text[30])
        {
            CalcFormula = Lookup (Contact."Phone No." WHERE ("No." = FIELD ("Contact No.")));
            Caption = 'Phone No.';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50009; "HISMobile Phone No."; Text[30])
        {
            CalcFormula = Lookup (Contact."Mobile Phone No." WHERE ("No." = FIELD ("Contact No.")));
            Caption = 'Mobile Phone No.';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50010; "HISCountry/Region Code"; Code[10])
        {
            CalcFormula = Lookup (Contact."Country/Region Code" WHERE ("No." = FIELD ("Contact No.")));
            Caption = 'Country/Region Code';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50011; "HISLanguage Code"; Code[10])
        {
            CalcFormula = Lookup (Contact."Language Code" WHERE ("No." = FIELD ("Contact No.")));
            Caption = 'Language Code';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50012; "HISSalesperson Code"; Code[20])
        {
            CalcFormula = Lookup (Contact."Salesperson Code" WHERE ("No." = FIELD ("Contact No.")));
            Caption = 'Salesperson Code';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50013; "HISSalesperson Name"; Text[80])
        {
            Caption = 'Salesperson Name';
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(50014; "HISResource blocked"; Boolean)
        {
            CalcFormula = Lookup (Contact.Blocked WHERE ("No." = FIELD ("Contact No.")));
            Caption = 'Resource blocked';
            Editable = false;
            FieldClass = FlowField;
        }
    }
}

