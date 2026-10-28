table 50019 "HISDimension Mapping"
{
    Caption = 'Dimension Mapping';
    DataClassification = CustomerContent;
    DrillDownPageId = "HISDimension Mapping List";
    LookupPageId = "HISDimension Mapping List";

    fields
    {
        field(1; Number; Code[20])
        {
            Caption = 'Number';
        }
        field(2; Description; Text[50])
        {
            Caption = 'Description';
        }
        field(12; "Job No."; Code[20])
        {
            Caption = 'Job No.';
            TableRelation = Job."No.";

            trigger OnValidate()
            var
                Job: Record Job;
            begin
                if Job.Get("Job No.") then begin
                    "Job Description" := Job.Description;
                    "Job Cost Center" := Job."Global Dimension 1 Code";
                end else begin
                    "Job Description" := '';
                    "Job Cost Center" := '';
                end;
            end;
        }
        field(13; "Job Description"; Text[100])
        {
            Caption = 'Job Description';
        }
        field(14; "Job Cost Center"; Code[20])
        {
            Caption = 'Job Cost Center';
            TableRelation = "Dimension Value".Code where("Global Dimension No." = const(1));
        }
        field(15; "Dimension Code"; Code[20])
        {
            Caption = 'Dimension Code';
            NotBlank = true;
            TableRelation = Dimension.Code;
        }
        field(16; "Dimension Value Code"; Code[20])
        {
            Caption = 'Dimension Value Code';
            NotBlank = true;
            TableRelation = "Dimension Value".Code where("Dimension Code" = field("Dimension Code"));
        }
        field(17; "Dimension Value Name"; Text[50])
        {
            CalcFormula = lookup("Dimension Value".Name where("Dimension Code" = field("Dimension Code"),
                                                               Code = field("Dimension Value Code")));
            Caption = 'Dimension Value Name';
            Editable = false;
            FieldClass = FlowField;
        }
        field(20; "Responsible Type"; Option)
        {
            Caption = 'Responsible Type';
            OptionCaption = ' ,Kreditor,Debitor,Kontakt,Ressource';
            OptionMembers = " ",Vendor,Customer,Contact,Resource;
        }
        field(21; "Responsible Code"; Code[20])
        {
            Caption = 'Responsible Code';
            TableRelation = if ("Responsible Type" = const(Vendor)) Vendor."No."
            else
            if ("Responsible Type" = const(Customer)) Customer."No."
            else
            if ("Responsible Type" = const(Resource)) Resource."No."
            else
            if ("Responsible Type" = const(Contact)) Contact."No.";

            trigger OnValidate()
            var
                Contact: Record Contact;
                Customer: Record Customer;
                Resource: Record Resource;
                Vendor: Record Vendor;
            begin
                if rec."Responsible Code" = '' then begin
                    "Responsible Name" := '';
                    exit;
                end;
                case "Responsible Type" of
                    "Responsible Type"::Vendor:
                        begin
                            Vendor.Get("Responsible Code");
                            "Responsible Name" := Vendor.Name;
                        end;
                    "Responsible Type"::Customer:
                        begin
                            Customer.Get("Responsible Code");
                            "Responsible Name" := Customer.Name;
                        end;
                    "Responsible Type"::Contact:
                        begin
                            Contact.Get("Responsible Code");
                            "Responsible Name" := Contact.Name;
                        end;
                    "Responsible Type"::Resource:
                        begin
                            Resource.Get("Responsible Code");
                            "Responsible Name" := Resource.Name;
                        end;
                end; // CASE
            end;
        }
        field(22; "Responsible Name"; Text[100])
        {
            Caption = 'Responsible Name';
        }
    }

    keys
    {
        key(Key1; "Dimension Code", "Dimension Value Code")
        {
            Clustered = true;
        }
    }
}
