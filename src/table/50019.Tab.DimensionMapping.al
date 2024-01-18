table 50019 "HISDimension Mapping"
{
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2020-03-19  stw     1085         Created By Customer

    Caption = 'Dimensionsmapping';
    DrillDownPageID = "Dimension Mapping List";
    LookupPageID = "Dimension Mapping List";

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
            TableRelation = "Dimension Value".Code WHERE ("Global Dimension No." = CONST (1));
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
            TableRelation = "Dimension Value".Code WHERE ("Dimension Code" = FIELD ("Dimension Code"));
        }
        field(17; "Dimension Value Name"; Text[50])
        {
            CalcFormula = Lookup ("Dimension Value".Name WHERE ("Dimension Code" = FIELD ("Dimension Code"),
                                                               Code = FIELD ("Dimension Value Code")));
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
            TableRelation = IF ("Responsible Type" = CONST (Vendor)) Vendor."No."
            ELSE
            IF ("Responsible Type" = CONST (Customer)) Customer."No."
            ELSE
            IF ("Responsible Type" = CONST (Resource)) Resource."No."
            ELSE
            IF ("Responsible Type" = CONST (Contact)) Contact."No.";

            trigger OnValidate()
            var
                rVendor: Record Vendor;
                rCustomer: Record Customer;
                rContact: Record Contact;
                rResource: Record Resource;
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

    fieldgroups
    {
    }
}

