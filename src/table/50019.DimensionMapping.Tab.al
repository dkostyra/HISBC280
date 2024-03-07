table 50019 "HISDimension Mapping"
{
    Caption = 'Dimensionsmapping';
    DataClassification = CustomerContent;
    DrillDownPageId = "HISDimension Mapping List";
    LookupPageId = "HISDimension Mapping List";

    fields
    {
        field(1; Number; Code[20])
        {
            Caption = 'Kennzeichen';
        }
        field(2; Description; Text[50])
        {
            Caption = 'Description';
        }
        field(12; "Job No."; Code[20])
        {
            Caption = 'Projektnr.';
            TableRelation = Job."No.";

            trigger OnValidate()
            var
                rJob: Record Job;
            begin
                if rJob.Get("Job No.") then begin
                    "Job Description" := rJob.Description;
                    "Job Cost Center" := rJob."Global Dimension 1 Code";
                end else begin
                    "Job Description" := '';
                    "Job Cost Center" := '';
                end;
            end;
        }
        field(13; "Job Description"; Text[100])
        {
            Caption = 'Projekt Beschreibung';
        }
        field(14; "Job Cost Center"; Code[20])
        {
            Caption = 'Kostenstelle';
            TableRelation = "Dimension Value".Code where("Global Dimension No." = const(1));
        }
        field(15; "Dimension Code"; Code[20])
        {
            Caption = 'Dimensionscode';
            NotBlank = true;
            TableRelation = Dimension.Code;
        }
        field(16; "Dimension Value Code"; Code[20])
        {
            Caption = 'Dimensionswertcode';
            NotBlank = true;
            TableRelation = "Dimension Value".Code where("Dimension Code" = field("Dimension Code"));
        }
        field(17; "Dimension Value Name"; Text[50])
        {
            CalcFormula = lookup("Dimension Value".Name where("Dimension Code" = field("Dimension Code"),
                                                               Code = field("Dimension Value Code")));
            Caption = 'Dimensionswert Name';
            Editable = false;
            FieldClass = FlowField;
        }
        field(20; "Responsible Type"; Option)
        {
            Caption = 'Verantwortlicher Art';
            OptionCaption = ' ,Kreditor,Debitor,Kontakt,Ressource';
            OptionMembers = " ",Vendor,Customer,Contact,Resource;
        }
        field(21; "Responsible Code"; Code[20])
        {
            Caption = 'Verantwortlicher Code';
            TableRelation = if ("Responsible Type" = const(Vendor)) Vendor."No."
            else
            if ("Responsible Type" = const(Customer)) Customer."No."
            else
            if ("Responsible Type" = const(Resource)) Resource."No."
            else
            if ("Responsible Type" = const(Contact)) Contact."No.";

            trigger OnValidate()
            var
                rContact: Record Contact;
                rCustomer: Record Customer;
                rResource: Record Resource;
                rVendor: Record Vendor;
            begin
                case "Responsible Type" of
                    "Responsible Type"::Vendor:
                        begin
                            rVendor.Get("Responsible Code");
                            "Responsible Name" := rVendor.Name;
                        end;
                    "Responsible Type"::Customer:
                        begin
                            rCustomer.Get("Responsible Code");
                            "Responsible Name" := rCustomer.Name;
                        end;
                    "Responsible Type"::Contact:
                        begin
                            rContact.Get("Responsible Code");
                            "Responsible Name" := rContact.Name;
                        end;
                    "Responsible Type"::Resource:
                        begin
                            rResource.Get("Responsible Code");
                            "Responsible Name" := rResource.Name;
                        end;
                end; // CASE
            end;
        }
        field(22; "Responsible Name"; Text[100])
        {
            Caption = 'Verantwortlicher Name';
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
