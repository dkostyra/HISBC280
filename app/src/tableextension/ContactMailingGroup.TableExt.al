tableextension 50080 "HISContact Mailing Group" extends "Contact Mailing Group"
{
    fields
    {
        field(50000; "HISE-Mail"; Text[100])
        {
            CalcFormula = lookup(Contact."E-Mail" where("No." = field("Contact No.")));
            Caption = 'E-Mail';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50001; HISAddress; Text[100])
        {
            CalcFormula = lookup(Contact.Address where("No." = field("Contact No.")));
            Caption = 'Address';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50002; "HISAddress 2"; Text[100])
        {
            CalcFormula = lookup(Contact."Address 2" where("No." = field("Contact No.")));
            Caption = 'Address 2';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50003; "HISPost Code"; Code[20])
        {
            CalcFormula = lookup(Contact."Post Code" where("No." = field("Contact No.")));
            Caption = 'Post Code';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50004; HISCity; Text[30])
        {
            CalcFormula = lookup(Contact.City where("No." = field("Contact No.")));
            Caption = 'City';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50005; "HISFirst Name"; Text[30])
        {
            CalcFormula = lookup(Contact."First Name" where("No." = field("Contact No.")));
            Caption = 'First Name';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50006; HISSurname; Text[30])
        {
            CalcFormula = lookup(Contact.Surname where("No." = field("Contact No.")));
            Caption = 'Surname';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50007; "HISJob Title"; Text[30])
        {
            CalcFormula = lookup(Contact."Job Title" where("No." = field("Contact No.")));
            Caption = 'Job Title';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50008; "HISPhone No."; Text[30])
        {
            CalcFormula = lookup(Contact."Phone No." where("No." = field("Contact No.")));
            Caption = 'Phone No.';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50009; "HISMobile Phone No."; Text[30])
        {
            CalcFormula = lookup(Contact."Mobile Phone No." where("No." = field("Contact No.")));
            Caption = 'Mobile Phone No.';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50010; "HISCountry/Region Code"; Code[10])
        {
            CalcFormula = lookup(Contact."Country/Region Code" where("No." = field("Contact No.")));
            Caption = 'Country/Region Code';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50011; "HISLanguage Code"; Code[10])
        {
            CalcFormula = lookup(Contact."Language Code" where("No." = field("Contact No.")));
            Caption = 'Language Code';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50012; "HISSalesperson Code"; Code[20])
        {
            CalcFormula = lookup(Contact."Salesperson Code" where("No." = field("Contact No.")));
            Caption = 'Salesperson Code';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50013; "HISSalesperson Name"; Text[50])
        {
            CalcFormula = lookup("Salesperson/Purchaser".Name where(Code = field("HISSalesperson Code")));
            Caption = 'Salesperson Name';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50014; "HISResource blocked"; Boolean)
        {
            CalcFormula = lookup(Contact.HISBlocked where("No." = field("Contact No.")));
            Caption = 'Resource blocked';
            Editable = false;
            FieldClass = FlowField;
        }
    }
}
