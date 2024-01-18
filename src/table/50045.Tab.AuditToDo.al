table 50045 "HISAudit To-Do"
{

    fields
    {
        field(1; "Entry No."; Integer)
        {
            DataClassification = ToBeClassified;
        }
        field(2; Description; Text[250])
        {
            Caption = 'Description';
            DataClassification = ToBeClassified;
        }
        field(3; "Audit Type Code"; Code[20])
        {
            DataClassification = ToBeClassified;
            TableRelation = "HISAudit Type".Code;
        }
        //field(4; "Audit Type"; Option)
        field(4; "Audit Type"; enum HISAuditTypes)
        {
            Caption = 'Type';
            DataClassification = ToBeClassified;
            // OptionCaption = ' ,Vendor,Customer,Job,Contact';
            // OptionMembers = " ",Vendor,Customer,Job,Contact;
        }
        field(5; "Audit Reference"; Code[20])
        {
            Caption = 'Audit Reference';
            DataClassification = ToBeClassified;
            TableRelation = IF ("Audit Type" = CONST(Vendor)) Vendor."No."
            ELSE
            IF ("Audit Type" = CONST(Job)) Job."No."
            ELSE
            IF ("Audit Type" = CONST(Customer)) Customer."No."
            ELSE
            IF ("Audit Type" = CONST(Contact)) Contact."No.";

            trigger OnValidate()
            var
                rCust: Record Customer;
                rVend: Record Vendor;
                rJob: Record Job;
                rCont: Record Contact;
            begin

                if "Audit Reference" = '' then begin
                    "Reference Name" := '';
                end else begin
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
                                "Job Status" := rJob.Status;
                                "Job No." := rJob."No.";
                            end;
                        "Audit Type"::Contact:
                            begin
                                rCont.Get("Audit Reference");
                                "Reference Name" := rCont.Name;
                            end;
                    end; //CASE
                end;
            end;
        }
        //field(6; "Document Type"; Option)
        field(6; "Document Type"; enum HISAuditDocumentTypes)
        {
            Caption = 'Document Type';
            DataClassification = ToBeClassified;
            // OptionCaption = ' ,Purchase Rcpt.,Purchase Invoice,Sales Shipment,Sales Invoice,Posted Purch. Invoice,Posted Sales Invoice,Quote';
            // OptionMembers = " ","Purchase Rcpt.","Purchase Invoice","Sales Shipment","Sales Invoice","Posted Purch. Invoice","Posted Sales Invoice",Quote;
        }
        field(7; "Document No."; Code[20])
        {
            Caption = 'Document No.';
            DataClassification = ToBeClassified;
            TableRelation = IF ("Document Type" = CONST("Purchase Rcpt."),
                                "Audit Type" = CONST(Vendor)) "Purch. Rcpt. Header"."No." WHERE("Buy-from Vendor No." = FIELD("Audit Reference"))
            ELSE
            IF ("Document Type" = CONST("Purchase Rcpt."),
                                         "Audit Type" = CONST(Contact)) "Purch. Rcpt. Header"."No." WHERE("Buy-from Contact No." = FIELD("Audit Reference"))
            ELSE
            IF ("Document Type" = CONST("Posted Purch. Invoice"),
                                                  "Audit Type" = CONST(Vendor)) "Purch. Inv. Header"."No." WHERE("Buy-from Vendor No." = FIELD("Audit Reference"))
            ELSE
            IF ("Document Type" = CONST("Posted Purch. Invoice"),
                                                           "Audit Type" = CONST(Contact)) "Purch. Inv. Header"."No." WHERE("HISCompany Contact No." = FIELD("Audit Reference"))
            ELSE
            IF ("Document Type" = CONST("Purchase Invoice"),
                                                                    "Audit Type" = CONST(Vendor)) "Purchase Header"."No." WHERE("Buy-from Vendor No." = FIELD("Audit Reference"))
            ELSE
            IF ("Document Type" = CONST("Purchase Invoice"),
                                                                             "Audit Type" = CONST(Contact)) "Purchase Header"."No." WHERE("HISCompany Contact No." = FIELD("Audit Reference"))
            ELSE
            IF ("Document Type" = CONST("Posted Sales Invoice"),
                                                                                      "Audit Type" = CONST(Customer)) "Sales Invoice Header"."No." WHERE("Sell-to Customer No." = FIELD("Audit Reference"))
            ELSE
            IF ("Document Type" = CONST("Posted Sales Invoice"),
                                                                                               "Audit Type" = CONST(Contact)) "Sales Invoice Header"."No." WHERE("Sell-to Contact No." = FIELD("Audit Reference"))
            ELSE
            IF ("Document Type" = CONST("Sales Shipment"),
                                                                                                        "Audit Type" = CONST(Customer)) "Sales Shipment Header"."No." WHERE("Sell-to Customer No." = FIELD("Audit Reference"))
            ELSE
            IF ("Document Type" = CONST("Sales Shipment"),
                                                                                                                 "Audit Type" = CONST(Contact)) "Sales Shipment Header"."No." WHERE("Sell-to Contact No." = FIELD("Audit Reference"))
            ELSE
            IF ("Document Type" = CONST("Sales Invoice"),
                                                                                                                          "Audit Type" = CONST(Customer)) "Sales Header"."No." WHERE("Sell-to Customer No." = FIELD("Audit Reference"))
            ELSE
            IF ("Document Type" = CONST("Sales Invoice"),
                                                                                                                                   "Audit Type" = CONST(Contact)) "Sales Header"."No." WHERE("Sell-to Contact No." = FIELD("Audit Reference"));

            trigger OnValidate()
            var
                SalesHeader: Record "Sales Header";
                PurchHeader: Record "Purchase Header";
                PurchInvHeader: Record "Purch. Inv. Header";
                PurchRcptHeader: Record "Purch. Rcpt. Header";
                SalesInvHeader: Record "Sales Invoice Header";
                SalesShipHeader: Record "Sales Shipment Header";
                AuditHeader: Record "HISAudit Header";
                JobNo: Code[20];
                Location: Record Location;
                Job: Record Job;
            begin
                if "Document No." <> '' then begin
                    case "Document Type" of
                        "Document Type"::"Posted Purch. Invoice":
                            begin
                                PurchInvHeader.Get("Document No.");
                                case "Audit Type" of
                                    "Audit Type"::Job:
                                        begin
                                            "Audit Reference" := PurchInvHeader."KVSPSAJob No."
                                        end;
                                    "Audit Type"::Vendor:
                                        begin
                                            "Audit Reference" := PurchInvHeader."Buy-from Vendor No.";
                                        end;
                                    "Audit Type"::Contact:
                                        begin
                                            "Audit Reference" := PurchInvHeader."HISCompany Contact No.";
                                        end;
                                end;  // CASE
                                "Job No." := PurchInvHeader."HISaWF - Project No.";
                                if "Job No." = '' then
                                    JobNo := PurchInvHeader."KVSPSAJob No.";
                                "Salesperson/Purchaser Code" := PurchInvHeader."Purchaser Code";
                                if Location.Get(PurchInvHeader."Location Code") then
                                    if Location."HISResponsible No." <> '' then
                                        "Responsible Resource No." := Location."HISResponsible No.";
                                if "Audit Type" = "Audit Type"::Contact then
                                    if Job.Get("Job No.") then
                                        "Responsible Resource No." := Job."Person Responsible";
                            end;
                        "Document Type"::"Purchase Invoice":
                            begin
                                PurchHeader.Get(PurchHeader."Document Type"::Invoice, "Document No.");
                                case "Audit Type" of
                                    "Audit Type"::Job:
                                        begin
                                            "Audit Reference" := PurchHeader."KVSPSAJob No."
                                        end;
                                    "Audit Type"::Vendor:
                                        begin
                                            "Audit Reference" := PurchHeader."Buy-from Vendor No.";
                                        end;
                                    "Audit Type"::Contact:
                                        begin
                                            "Audit Reference" := PurchHeader."HISCompany Contact No.";
                                        end;
                                end;  // CASE
                                JobNo := PurchHeader."HISaWF - Project No.";
                                if "Job No." = '' then
                                    "Job No." := PurchHeader."KVSPSAJob No.";
                                "Salesperson/Purchaser Code" := PurchHeader."Purchaser Code";

                                if Location.Get(PurchHeader."Location Code") then
                                    if Location."HISResponsible No." <> '' then
                                        "Responsible Resource No." := Location."HISResponsible No.";
                                if "Audit Type" = "Audit Type"::Contact then
                                    if Job.Get("Job No.") then
                                        "Responsible Resource No." := Job."Person Responsible";
                            end;

                        "Document Type"::"Purchase Rcpt.":
                            begin
                                PurchRcptHeader.Get("Document No.");
                                case "Audit Type" of
                                    "Audit Type"::Job:
                                        begin
                                            "Audit Reference" := PurchRcptHeader."KVSPSAJob No."
                                        end;
                                    "Audit Type"::Vendor:
                                        begin
                                            "Audit Reference" := PurchRcptHeader."Buy-from Vendor No.";
                                        end;
                                    "Audit Type"::Contact:
                                        begin
                                            "Audit Reference" := PurchRcptHeader."Buy-from Contact No.";
                                        end;
                                end;  // CASE
                                JobNo := PurchRcptHeader."KVSPSAJob No.";
                                "Salesperson/Purchaser Code" := PurchRcptHeader."Purchaser Code";
                                if Location.Get(PurchRcptHeader."Location Code") then
                                    if Location."HISResponsible No." <> '' then
                                        "Responsible Resource No." := Location."HISResponsible No.";
                                if "Audit Type" = "Audit Type"::Contact then
                                    if Job.Get("Job No.") then
                                        "Responsible Resource No." := Job."Person Responsible";
                            end;
                        "Document Type"::"Posted Sales Invoice":
                            begin
                                SalesInvHeader.Get("Document No.");
                                case "Audit Type" of
                                    "Audit Type"::Job:
                                        begin
                                            "Audit Reference" := SalesInvHeader."KVSPSAJob No."
                                        end;
                                    "Audit Type"::Vendor:
                                        begin
                                            "Audit Reference" := SalesInvHeader."Sell-to Customer No.";
                                        end;
                                    "Audit Type"::Contact:
                                        begin
                                            "Audit Reference" := SalesInvHeader."Sell-to Contact No.";
                                        end;
                                end;  // CASE
                                JobNo := SalesInvHeader."KVSPSAJob No.";
                                "Salesperson/Purchaser Code" := SalesInvHeader."Salesperson Code";
                                if Job.Get("Job No.") then
                                    "Responsible Resource No." := Job."Person Responsible";
                            end;
                        "Document Type"::"Sales Invoice":
                            begin
                                SalesHeader.Get(SalesHeader."Document Type", "Document No.");
                                case "Audit Type" of
                                    "Audit Type"::Job:
                                        begin
                                            "Audit Reference" := SalesHeader."KVSPSAJob No."
                                        end;
                                    "Audit Type"::Vendor:
                                        begin
                                            "Audit Reference" := SalesHeader."Sell-to Customer No.";
                                        end;
                                    "Audit Type"::Contact:
                                        begin
                                            "Audit Reference" := SalesHeader."Sell-to Contact No.";
                                        end;
                                end;  // CASE
                                JobNo := SalesHeader."KVSPSAJob No.";
                                "Salesperson/Purchaser Code" := SalesHeader."Salesperson Code";
                                if Job.Get("Job No.") then
                                    "Responsible Resource No." := Job."Person Responsible";
                            end;

                        "Document Type"::"Sales Shipment":
                            begin
                                SalesShipHeader.Get("Document No.");
                                case "Audit Type" of
                                    "Audit Type"::Job:
                                        begin
                                            "Audit Reference" := SalesShipHeader."KVSPSAJob No."
                                        end;
                                    "Audit Type"::Vendor:
                                        begin
                                            "Audit Reference" := SalesShipHeader."Sell-to Customer No.";
                                        end;
                                    "Audit Type"::Contact:
                                        begin
                                            "Audit Reference" := SalesShipHeader."Sell-to Contact No.";
                                        end;
                                end;  // CASE
                                JobNo := SalesShipHeader."KVSPSAJob No.";
                                "Salesperson/Purchaser Code" := SalesShipHeader."Salesperson Code";
                                if Job.Get("Job No.") then
                                    "Responsible Resource No." := Job."Person Responsible";
                            end;
                    end; // CASE

                    SetResponsible(JobNo);
                end;
            end;
        }
        field(8; "Date"; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(25; "Reference Name"; Text[100])
        {
            Caption = 'Reference Name';
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(26; "Responsible Resource No."; Code[20])
        {
            Caption = 'Responsible Resource No.';
            DataClassification = ToBeClassified;
            TableRelation = Resource."No.";
        }
        field(30; "Salesperson/Purchaser Code"; Code[20])
        {
            Caption = 'Salesperson/Purchaser Code';
            DataClassification = ToBeClassified;
            TableRelation = "Salesperson/Purchaser".Code;
        }
        field(40; "Job No."; Code[20])
        {
            Caption = 'Job No.';
            DataClassification = ToBeClassified;
            TableRelation = IF ("Audit Type" = CONST(Customer)) Job."No."
            ELSE
            IF ("Audit Type" = CONST(Contact)) Job."No.";

            trigger OnValidate()
            var
                Job: Record Job;
            begin
                if Job.Get("Job No.") then
                    "Job Status" := Job.Status;
                SetResponsible("Job No.");
            end;
        }
        field(41; "Job Status"; Option)

        {
            Caption = 'Job Status';
            DataClassification = ToBeClassified;
            Description = 'KVS Extend Status with Lost';
            InitValue = Open;
            OptionCaption = 'Planning,Quote,Open,Completed,,,,,Lost';
            OptionMembers = Planning,Quote,Open,Completed,,,,,Lost;

            trigger OnValidate()
            var
                JobPlanningLine: Record "Job Planning Line";
                JobPlanningLineReserve: Codeunit "Job Planning Line-Reserve";
            begin
            end;
        }
        field(42; "Date Begin"; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(43; Mandatory; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(50; "Document Date"; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(51; Amount; Decimal)
        {
            DataClassification = ToBeClassified;
        }
    }

    keys
    {
        key(Key1; "Entry No.")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }

    procedure SetResponsible(pJobNo: Code[20])
    var
        rJob: Record Job;
    begin
        if pJobNo = '' then
            exit;
        if rJob.Get(pJobNo) then begin
            Validate("Responsible Resource No.", rJob."Person Responsible");
            Modify;
        end;
    end;
}

