table 50045 "HISAudit To-Do"
{
    Caption = 'HISAudit To-Do';
    DataClassification = CustomerContent;
    fields
    {
        field(1; "Entry No."; Integer)
        {
            Caption = 'Entry No.';
        }
        field(2; Description; Text[250])
        {
            Caption = 'Description';
        }
        field(3; "Audit Type Code"; Code[20])
        {
            Caption = 'Audit Type Code';
            TableRelation = "HISAudit Type".Code;
        }
        //field(4; "Audit Type"; Option)
        field(4; "Audit Type"; Enum HISAuditTypes)
        {
            Caption = 'Type';
            // OptionCaption = ' ,Vendor,Customer,Job,Contact';
            // OptionMembers = " ",Vendor,Customer,Job,Contact;
        }
        field(5; "Audit Reference"; Code[20])
        {
            Caption = 'Audit Reference';
            TableRelation = if ("Audit Type" = const(Vendor)) Vendor."No."
            else
            if ("Audit Type" = const(Job)) Job."No."
            else
            if ("Audit Type" = const(Customer)) Customer."No."
            else
            if ("Audit Type" = const(Contact)) Contact."No.";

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
        }
        //field(6; "Document Type"; Option)
        field(6; "Document Type"; Enum HISAuditDocumentTypes)
        {
            Caption = 'Document Type';
            // OptionCaption = ' ,Purchase Rcpt.,Purchase Invoice,Sales Shipment,Sales Invoice,Posted Purch. Invoice,Posted Sales Invoice,Quote';
            // OptionMembers = " ","Purchase Rcpt.","Purchase Invoice","Sales Shipment","Sales Invoice","Posted Purch. Invoice","Posted Sales Invoice",Quote;
        }
        field(7; "Document No."; Code[20])
        {
            Caption = 'Document No.';
            TableRelation = if ("Document Type" = const("Purchase Rcpt."),
                                "Audit Type" = const(Vendor)) "Purch. Rcpt. Header"."No." where("Buy-from Vendor No." = field("Audit Reference"))
            else
            if ("Document Type" = const("Purchase Rcpt."),
                                         "Audit Type" = const(Contact)) "Purch. Rcpt. Header"."No." where("Buy-from Contact No." = field("Audit Reference"))
            else
            if ("Document Type" = const("Posted Purch. Invoice"),
                                                  "Audit Type" = const(Vendor)) "Purch. Inv. Header"."No." where("Buy-from Vendor No." = field("Audit Reference"))
            else
            if ("Document Type" = const("Posted Purch. Invoice"),
                                                           "Audit Type" = const(Contact)) "Purch. Inv. Header"."No." where("HISCompany Contact No." = field("Audit Reference"))
            else
            if ("Document Type" = const("Purchase Invoice"),
                                                                    "Audit Type" = const(Vendor)) "Purchase Header"."No." where("Buy-from Vendor No." = field("Audit Reference"))
            else
            if ("Document Type" = const("Purchase Invoice"),
                                                                             "Audit Type" = const(Contact)) "Purchase Header"."No." where("HISCompany Contact No." = field("Audit Reference"))
            else
            if ("Document Type" = const("Posted Sales Invoice"),
                                                                                      "Audit Type" = const(Customer)) "Sales Invoice Header"."No." where("Sell-to Customer No." = field("Audit Reference"))
            else
            if ("Document Type" = const("Posted Sales Invoice"),
                                                                                               "Audit Type" = const(Contact)) "Sales Invoice Header"."No." where("Sell-to Contact No." = field("Audit Reference"))
            else
            if ("Document Type" = const("Sales Shipment"),
                                                                                                        "Audit Type" = const(Customer)) "Sales Shipment Header"."No." where("Sell-to Customer No." = field("Audit Reference"))
            else
            if ("Document Type" = const("Sales Shipment"),
                                                                                                                 "Audit Type" = const(Contact)) "Sales Shipment Header"."No." where("Sell-to Contact No." = field("Audit Reference"))
            else
            if ("Document Type" = const("Sales Invoice"),
                                                                                                                          "Audit Type" = const(Customer)) "Sales Header"."No." where("Sell-to Customer No." = field("Audit Reference"))
            else
            if ("Document Type" = const("Sales Invoice"),
                                                                                                                                   "Audit Type" = const(Contact)) "Sales Header"."No." where("Sell-to Contact No." = field("Audit Reference"));

            trigger OnValidate()
            var
                Job: Record Job;
                Location: Record Location;
                PurchInvHeader: Record "Purch. Inv. Header";
                PurchRcptHeader: Record "Purch. Rcpt. Header";
                PurchHeader: Record "Purchase Header";
                SalesHeader: Record "Sales Header";
                SalesInvHeader: Record "Sales Invoice Header";
                SalesShipHeader: Record "Sales Shipment Header";
                JobNo: Code[20];
            begin
                if "Document No." <> '' then begin
                    case "Document Type" of
                        "Document Type"::"Posted Purch. Invoice":
                            begin
                                PurchInvHeader.Get("Document No.");
                                case "Audit Type" of
                                    "Audit Type"::Job:

                                        "Audit Reference" := PurchInvHeader."KVSPSAJob No.";
                                    "Audit Type"::Vendor:

                                        "Audit Reference" := PurchInvHeader."Buy-from Vendor No.";
                                    "Audit Type"::Contact:

                                        "Audit Reference" := PurchInvHeader."HISCompany Contact No.";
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

                                        "Audit Reference" := PurchHeader."KVSPSAJob No.";
                                    "Audit Type"::Vendor:

                                        "Audit Reference" := PurchHeader."Buy-from Vendor No.";
                                    "Audit Type"::Contact:

                                        "Audit Reference" := PurchHeader."HISCompany Contact No.";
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

                                        "Audit Reference" := PurchRcptHeader."KVSPSAJob No.";
                                    "Audit Type"::Vendor:

                                        "Audit Reference" := PurchRcptHeader."Buy-from Vendor No.";
                                    "Audit Type"::Contact:

                                        "Audit Reference" := PurchRcptHeader."Buy-from Contact No.";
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

                                        "Audit Reference" := SalesInvHeader."KVSPSAJob No.";
                                    "Audit Type"::Vendor:

                                        "Audit Reference" := SalesInvHeader."Sell-to Customer No.";
                                    "Audit Type"::Contact:

                                        "Audit Reference" := SalesInvHeader."Sell-to Contact No.";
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

                                        "Audit Reference" := SalesHeader."KVSPSAJob No.";
                                    "Audit Type"::Vendor:

                                        "Audit Reference" := SalesHeader."Sell-to Customer No.";
                                    "Audit Type"::Contact:

                                        "Audit Reference" := SalesHeader."Sell-to Contact No.";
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

                                        "Audit Reference" := SalesShipHeader."KVSPSAJob No.";
                                    "Audit Type"::Vendor:

                                        "Audit Reference" := SalesShipHeader."Sell-to Customer No.";
                                    "Audit Type"::Contact:

                                        "Audit Reference" := SalesShipHeader."Sell-to Contact No.";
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
            Caption = 'Date';
        }
        field(25; "Reference Name"; Text[100])
        {
            Caption = 'Reference Name';
            Editable = false;
        }
        field(26; "Responsible Resource No."; Code[20])
        {
            Caption = 'Responsible Resource No.';
            TableRelation = Resource."No.";
        }
        field(30; "Salesperson/Purchaser Code"; Code[20])
        {
            Caption = 'Salesperson/Purchaser Code';
            TableRelation = "Salesperson/Purchaser".Code;
        }
        field(40; "Job No."; Code[20])
        {
            Caption = 'Job No.';
            TableRelation = if ("Audit Type" = const(Customer)) Job."No."
            else
            if ("Audit Type" = const(Contact)) Job."No.";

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
            Description = 'KVS Extend Status with Lost';
            InitValue = Open;
            OptionCaption = 'Planning,Quote,Open,Completed,,,,,Lost';
            OptionMembers = Planning,Quote,Open,Completed,,,,,Lost;
        }
        field(42; "Date Begin"; Date)
        {
            Caption = 'Date Begin';
        }
        field(43; Mandatory; Boolean)
        {
            Caption = 'Mandatory';
        }
        field(50; "Document Date"; Date)
        {
            Caption = 'Document Date';
        }
        field(51; Amount; Decimal)
        {
            Caption = 'Amount';
        }
    }

    keys
    {
        key(Key1; "Entry No.")
        {
            Clustered = true;
        }
    }

    procedure SetResponsible(pJobNo: Code[20])
    var
        rJob: Record Job;
    begin
        if pJobNo = '' then
            exit;
        if rJob.Get(pJobNo) then begin
            Validate("Responsible Resource No.", rJob."Person Responsible");
            Modify();
        end;
    end;
}
