table 50029 "HISAudit Sequence Setup"
{
    Caption = 'Audit Sequence Setup';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Audit Type"; Enum HISAuditType)
        {
            Caption = 'Audit Type';
        }
        field(2; "Audit Reference"; Code[20])
        {
            Caption = 'Audit Reference';
            NotBlank = false;
            TableRelation = if ("Audit Type" = const(Vendor)) Vendor."No."
            else
            if ("Audit Type" = const(Job)) Job."No."
            else
            if ("Audit Type" = const(Customer)) Customer."No."
            else
            if ("Audit Type" = const(Contact)) Contact."No." where(Type = const(Company));

            trigger OnValidate()
            var
                Contact: Record Contact;
                Customer: Record Customer;
                Job: Record Job;
                Vendor: Record Vendor;
            begin
                if "Audit Reference" = '' then
                    "Reference Name" := ''
                else
                    case "Audit Type" of
                        "Audit Type"::Customer:
                            begin
                                Customer.Get("Audit Reference");
                                "Reference Name" := Customer.Name;
                            end;
                        "Audit Type"::Vendor:
                            begin
                                Vendor.Get("Audit Reference");
                                "Reference Name" := Vendor.Name;
                            end;
                        "Audit Type"::Job:
                            begin
                                Job.Get("Audit Reference");
                                "Reference Name" := Job.Description;
                            end;
                        "Audit Type"::Contact:
                            begin
                                Contact.Get("Audit Reference");
                                "Reference Name" := Contact.Name;
                            end;
                    end; //CASE
            end;
        }
        field(3; "Reference Name"; Text[100])
        {
            Caption = 'Reference Name';
        }
        field(10; "Audit Period"; Enum HISAuditPeriod)
        {
            Caption = 'Audit Period';
        }
        field(11; "No. of Audits in Period"; Integer)
        {
            Caption = 'No. of Audits in Period';
        }
        field(12; "Min. Net Amount"; Decimal)
        {
            Caption = 'Min. Net Amount';
        }
        field(20; "Starting Date"; Date)
        {
            Caption = 'Starting Date';
        }
        field(21; "Ending Date"; Date)
        {
            Caption = 'Ending Date';
        }
        field(40; "Audit Type Code"; Code[20])
        {
            Caption = 'Audit Type Code';
            TableRelation = "HISAudit Type".Code where(Type = field("Audit Type"));
            ValidateTableRelation = false;
        }
        field(50; "Responsibility Center"; Code[10])
        {
            Caption = 'Responsibility Center';
            TableRelation = "Responsibility Center".Code;
        }
        field(51; "Calculated Purchase Amount"; Decimal)
        {
            Caption = 'Calculated Purchase Amount';
            Editable = false;
        }
    }

    keys
    {
        key(Key1; "Audit Type", "Audit Type Code", "Audit Reference", "Responsibility Center")
        {
            Clustered = true;
        }
        key(Key2; "Starting Date") { }
    }
}
