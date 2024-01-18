tableextension 50293 HIStableextension50293 extends "CRK Detailed Ledger Entry"
{
    fields
    {
        field(82; "HISBranch No."; Code[20])
        {
            Caption = 'Branch No.';
            Description = 'aus Mitarbeiter';
        }
        field(147; HISCertifiable; Boolean)
        {
            Caption = 'Certifiable';
        }
        field(4000; "HISStaff Car"; Code[20])
        {
            Caption = 'Staff Car';
        }
        field(4010; "HISDrive Type"; Option)
        {
            Caption = 'Drive Type';
            OptionCaption = 'Business,Private,Commuting';
            OptionMembers = Business,Private,Commuting;
        }
        field(4020; "HISStaff Car Description"; Text[50])
        {
            Caption = 'Staff Car Description';
        }
        field(4030; HISKilometers; Decimal)
        {
            Caption = 'Kilometers';
        }
        field(4040; "HISTachometer Departure"; Decimal)
        {
            Caption = 'Tachometer Departure';
        }
        field(4050; "HISTachometer Arrival"; Decimal)
        {
            Caption = 'Tachometer Arrival';
        }
    }
    keys
    {
        key(Key1; "Employee No.", "TE Account No.", "Entry Type", "Posting Date")
        {
        }
        key(Key2; "Employee No.", "TE Account No.", "Entry Type", "Pay Date")
        {
        }
    }
}

