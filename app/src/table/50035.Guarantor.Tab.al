table 50035 HISGuarantor
{
    Caption = 'Guarantor';
    DataClassification = CustomerContent;
    DrillDownPageId = HISGuarantors;
    LookupPageId = HISGuarantors;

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

    trigger OnInsert()
    var
        NoSeries: Codeunit "No. Series";
    begin
        if "No." = '' then begin
            GeneralLedgerSetup.Get();
            GeneralLedgerSetup.TestField("HISGuarantor Nos.");
            "No. Series" := GeneralLedgerSetup."HISGuarantor Nos.";
            if NoSeries.AreRelated("No. Series", xRec."No. Series") then
                "No. Series" := xRec."No. Series";
            "No." := NoSeries.GetNextNo("No. Series", 0D);
        end;
    end;

    var
        GeneralLedgerSetup: Record "General Ledger Setup";

    internal procedure AssistEdit(OldGuarantor: Record HISGuarantor): Boolean
    var
        Guarantor: Record HISGuarantor;
        NoSeries: codeunit "No. Series";
    begin
        Guarantor := Rec;
        GeneralLedgerSetup.Get();
        GeneralLedgerSetup.TestField("HISGuarantor Nos.");
        if NoSeries.LookupRelatedNoSeries(GeneralLedgerSetup."HISGuarantor Nos.", Guarantor."No. Series") then begin
            Guarantor."No." := NoSeries.GetNextNo(Guarantor."No. Series");
            Rec := Guarantor;
            exit(true);
        end;
    end;
}
