table 50029 "HISAudit Sequence Setup"
{
    Caption = 'Audit Sequence Setup';
    DataClassification = CustomerContent;

    fields
    {
        //field(1; "Audit Type"; Option)
        field(1; "Audit Type"; Enum HISAuditTypes)
        {
            Caption = 'Audit Type';
            // OptionCaption = ' ,Vendor,Customer,Job,Contact';
            // OptionMembers = " ",Vendor,Customer,Job,Contact;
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
                rCont: Record Contact;
                rCust: Record Customer;
                rJob: Record Job;
                rVend: Record Vendor;
            begin
                if "Audit Reference" = '' then
                    "Reference Name" := ''
                else
                    case "Audit Type" of
                        "Audit Type"::Customer:
                            begin
                                rCust.Get("Audit Reference");
                                "Reference Name" := rCust.Name;
                            end;
                        "Audit Type"::Vendor:
                            begin
                                rVend.Get("Audit Reference");
                                "Reference Name" := rVend.Name;
                            end;
                        "Audit Type"::Job:
                            begin
                                rJob.Get("Audit Reference");
                                "Reference Name" := rJob.Description;
                            end;
                        "Audit Type"::Contact:
                            begin
                                rCont.Get("Audit Reference");
                                "Reference Name" := rCont.Name;
                            end;
                    end; //CASE
            end;
        }
        field(3; "Reference Name"; Text[100])
        {
            Caption = 'Reference Name';
        }
        field(10; "Audit Period"; Enum HISAuditPeriods)
        {
            Caption = 'Audit Period';
            // OptionCaption = 'Year,Month,Week,Always,Quarter,Once';
            // OptionMembers = Year,Month,Week,Always,Quarter,Once;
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
            //This property is currently not supported
            //TestTableRelation = false;
            ValidateTableRelation = false;
        }
    }

    keys
    {
        key(Key1; "Audit Type", "Audit Type Code", "Audit Reference")
        {
            Clustered = true;
        }
        key(Key2; "Starting Date")
        {
        }
    }
}
