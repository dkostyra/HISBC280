table 50035 HISGuarantor
{
    Caption = 'Guarantor';
    DrillDownPageID = Guarantors;
    LookupPageID = Guarantors;

    fields
    {
        field(1; "No."; Code[20])
        {
            Caption = 'No.';
        }
        field(2; Name; Text[100])
        {
            Caption = 'Name';
        }
        field(3; "Insurance No."; Text[50])
        {
            Caption = 'Insurance No.';
        }
        field(4; "Credit Line"; Decimal)
        {
            Caption = 'Credit Line';
        }
        field(5; "Possible Types of Guarantee"; Text[100])
        {
            Caption = 'Possible Types of Guarantee';
        }
        field(6; Conditions; Text[100])
        {
            Caption = 'Conditions';
        }
        field(7; "Request by"; Option)
        {
            Caption = 'Request by';
            OptionCaption = 'Form,Online';
            OptionMembers = Form,Online;
        }
        field(8; "Online Url"; Text[250])
        {
            Caption = 'Online Url';
            ExtendedDatatype = URL;
        }
        field(9; "E-Mail"; Text[80])
        {
            Caption = 'E-Mail';
            ExtendedDatatype = EMail;
        }
        field(10; "No. Series"; Code[10])
        {
            Caption = 'No. Series';
        }
    }

    keys
    {
        key(Key1; "No.")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }

    trigger OnInsert()
    begin
        if "No." = '' then begin
            GLSetup.Get;
            GLSetup.TestField("Guarantor Nos.");
            NoSeriesMgt.InitSeries(GLSetup."Guarantor Nos.", xRec."No. Series", 0D, "No.", "No. Series");
        end;
    end;

    var
        NoSeriesMgt: Codeunit NoSeriesManagement;
        GLSetup: Record "General Ledger Setup";

    [Scope('Internal')]
    procedure AssistEdit(OldGuarantor: Record Guarantor): Boolean
    var
        Guarantor: Record Guarantor;
    begin
        with Guarantor do begin
            Guarantor := Rec;
            GLSetup.Get;
            GLSetup.TestField("Guarantor Nos.");
            if NoSeriesMgt.SelectSeries(GLSetup."Guarantor Nos.", OldGuarantor."No. Series", "No. Series") then begin
                GLSetup.Get;
                GLSetup.TestField("Guarantor Nos.");
                NoSeriesMgt.SetSeries("No.");
                Rec := Guarantor;
                exit(true);
            end;
        end;
    end;
}

