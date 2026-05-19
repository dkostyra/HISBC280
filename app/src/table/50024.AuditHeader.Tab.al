table 50024 "HISAudit Header"
{
    Caption = 'Audit Header';
    DataClassification = CustomerContent;
    DrillDownPageId = "HISAudit List";
    LookupPageId = "HISAudit List";

    fields
    {
        field(1; "No."; Integer)
        {
            AutoIncrement = true;
            Caption = 'No.';

            trigger OnValidate()
            begin
                TestStatusOpen();
            end;
        }
        field(2; Description; Text[250])
        {
            Caption = 'Description';

            trigger OnValidate()
            begin
                TestStatusOpen();
            end;
        }
        field(3; "Audit Type Code"; Code[20])
        {
            Caption = 'Audit Type Code';
            TableRelation = "HISAudit Type".Code;

            trigger OnValidate()
            var
                AuditCode: Record "HISAudit Code";
                AuditLine: Record "HISAudit Line";
                AuditType: Record "HISAudit Type";
            begin
                if not IsTemporary then begin
                    TestStatusOpen();
                    AuditLine.SetRange("Audit No.", "No.");
                    if AuditLine.FindFirst() then
                        if not Confirm(Text001, true, "No.") then
                            exit;
                    AuditLine.DeleteAll();
                    AuditLine.Reset();
                    if AuditType.Get("Audit Type Code") then begin
                        "Audit Type" := AuditType.Type;
                        "Relevant to Assessment" := AuditType."Relevant to Assessment";
                        //"Audit Reference" := '';
                        Optional := AuditType.Optional;
                        AuditCode.SetRange("Audit Type", AuditType.Code);
                        if AuditCode.FindSet() then
                            repeat
                                AuditLine.Init();
                                AuditLine."Audit No." := "No.";
                                AuditLine."Audit Type" := AuditCode."Audit Type";
                                AuditLine."Audit Code" := AuditCode.Code;
                                AuditLine.Question := AuditCode.Question;
                                AuditLine."Relevant to Assessment" := AuditCode."Relevant to Assessment";
                                AuditLine."Relevance definable" := AuditCode."Relevance definable";
                                AuditLine."Weightning Factor" := AuditCode."Weightning Factor";
                                AuditLine.Validate(Rating, AuditCode."Average Assesment");
                                if ((AuditCode."School Rating") and (AuditLine.Rating = AuditCode."Min. Value")) or
                                   ((not AuditCode."School Rating") and (AuditLine.Rating = AuditCode."Max. Value")) then
                                    AuditLine."Full Points" := true;
                                AuditLine.Insert();
                            until AuditCode.Next() = 0;
                    end;
                end;
            end;
        }
        field(4; "Audit Type"; Enum HISAuditType)
        {
            Caption = 'Audit Type';

            trigger OnValidate()
            begin
                if not IsTemporary then begin
                    TestStatusOpen();
                    if "Audit Type" <> xRec."Audit Type" then
                        Validate("Audit Reference", '');
                end;
            end;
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
                Contact: Record Contact;
                Customer: Record Customer;
                Job: Record Job;
                Vendor: Record Vendor;
            begin
                TestStatusOpen();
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
                                Rec."Job Status" := Job.Status;
                                Rec."Job No." := Job."No.";
                            end;
                        "Audit Type"::Contact:
                            begin
                                Contact.Get("Audit Reference");
                                "Reference Name" := Contact.Name;
                            end;
                    end; //CASE
            end;
        }
        field(6; "Document Type"; Enum HISAuditDocumentType)
        {
            Caption = 'Document Type';
            trigger OnValidate()
            begin
                TestStatusOpen();
                if "Document Type" <> xRec."Document Type" then
                    "Document No." := '';
                if "Audit Type" = "Audit Type"::Customer then
                    if "Document Type" in [Enum::HISAuditDocumentType::"Posted Purch. Invoice", Enum::HISAuditDocumentType::"Purchase Invoice", Enum::HISAuditDocumentType::"Purchase Rcpt.", Enum::HISAuditDocumentType::Quote, Enum::HISAuditDocumentType::"Purchase Order"] then
                        Error(Text004, Format("Document Type"));
                if "Audit Type" = "Audit Type"::Vendor then
                    if "Document Type" in [Enum::HISAuditDocumentType::"Posted Sales Invoice", Enum::HISAuditDocumentType::"Sales Invoice", Enum::HISAuditDocumentType::"Sales Shipment"] then
                        Error(Text005, Format("Document Type"));
            end;
        }
        field(7; "Document No."; Code[20])
        {
            Caption = 'Document No.';
            TableRelation = if ("Document Type" = const("Purchase Rcpt."), "Audit Type" = const(Vendor)) "Purch. Rcpt. Header"."No." where("Buy-from Vendor No." = field("Audit Reference"))
            else
            if ("Document Type" = const("Purchase Rcpt."), "Audit Type" = const(Contact)) "Purch. Rcpt. Header"."No."
            else
            if ("Document Type" = const("Posted Purch. Invoice"), "Audit Type" = const(Vendor)) "Purch. Inv. Header"."No." where("Buy-from Vendor No." = field("Audit Reference"))
            else
            if ("Document Type" = const("Posted Purch. Invoice"), "Audit Type" = const(Contact)) "Purch. Inv. Header"."No."
            else
            if ("Document Type" = const("Purchase Invoice"), "Audit Type" = const(Vendor)) "Purchase Header"."No." where("Buy-from Vendor No." = field("Audit Reference"))
            else
            if ("Document Type" = const("Purchase Invoice"), "Audit Type" = const(Contact)) "Purchase Header"."No."
            else
            if ("Document Type" = const("Posted Sales Invoice"), "Audit Type" = const(Customer)) "Sales Invoice Header"."No." where("Sell-to Customer No." = field("Audit Reference"))
            else
            if ("Document Type" = const("Posted Sales Invoice"), "Audit Type" = const(Contact)) "Sales Invoice Header"."No."
            else
            if ("Document Type" = const("Sales Shipment"), "Audit Type" = const(Customer)) "Sales Shipment Header"."No." where("Sell-to Customer No." = field("Audit Reference"))
            else
            if ("Document Type" = const("Sales Shipment"), "Audit Type" = const(Contact)) "Sales Shipment Header"."No."
            else
            if ("Document Type" = const("Sales Invoice"), "Audit Type" = const(Customer)) "Sales Header"."No." where("Sell-to Customer No." = field("Audit Reference"))
            else
            if ("Document Type" = const("Sales Invoice"), "Audit Type" = const(Contact)) "Sales Header"."No."
            else
            if ("Document Type" = const(Quote), "Audit Type" = const(Vendor)) "Purchase Header"."No." where("Buy-from Vendor No." = field("Audit Reference"), "Document Type" = const(Quote))
            else
            if ("Document Type" = const(Quote), "Audit Type" = const(Customer)) "Sales Header"."No." where("Sell-to Customer No." = field("Audit Reference"), "Document Type" = const(Quote))
            else
            if ("Document Type" = const(Quote), "Audit Type" = const(Contact)) "Purchase Header"."No." where("Document Type" = const(Quote))
            else
            if ("Document Type" = const("Purchase Order"), "Audit Type" = const(Contact)) "Purchase Header"."No." where("Document Type" = const(Order))
            else
            if ("Document Type" = const("Purchase Order"), "Audit Type" = const(Vendor)) "Purchase Header"."No." where("Buy-from Vendor No." = field("Audit Reference"), "Document Type" = const(Order));
            ValidateTableRelation = false;

            trigger OnValidate()
            var
                Contact: Record Contact;
                //AuditHeader: Record "HISAudit Header";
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
                TestStatusOpen();
                TestField("Audit Type");
                /*
                                if "Document No." <> '' then begin
                                    AuditHeader.SetRange("Document Type", "Document Type");
                                    AuditHeader.SetRange("Document No.", "Document No.");
                                    AuditHeader.SetFilter("No.", '<>%1', "No.");
                                    AuditHeader.SetFilter("Audit Type Code", '<>%1', "Audit Type Code");
                                    if not AuditHeader.IsEmpty then
                                        if GuiAllowed then
                                            Message(Text003, "Document Type", "Document No.");
                                end;
                */
                if "Document No." <> '' then begin
                    case "Document Type" of
                        Enum::HISAuditDocumentType::"Posted Purch. Invoice":
                            begin
                                PurchInvHeader.Get("Document No.");
                                PurchInvHeader.CalcFields(Amount);
                                if (not IsTemporary) and ("Audit Reference" = '') then begin
                                    case "Audit Type" of
                                        "Audit Type"::Job:

                                            "Audit Reference" := PurchInvHeader."KVSPSAJob No.";
                                        "Audit Type"::Vendor:

                                            "Audit Reference" := PurchInvHeader."Buy-from Vendor No.";
                                        "Audit Type"::Contact:
                                            begin
                                                if PurchInvHeader."HISCompany Contact No." = '' then
                                                    if Contact.Get(PurchInvHeader."Buy-from Contact No.") then
                                                        if Contact.Type = Contact.Type::Person then
                                                            PurchInvHeader."HISCompany Contact No." := Contact."Company No."
                                                        else
                                                            PurchInvHeader."HISCompany Contact No." := Contact."No.";
                                                "Audit Reference" := PurchInvHeader."HISCompany Contact No.";
                                            end;
                                    end;  // CASE
                                    "Job No." := PurchInvHeader."HISaWF - Project No.";
                                    if "Job No." = '' then
                                        JobNo := PurchInvHeader."KVSPSAJob No.";
                                end;
                                Amount := PurchInvHeader.Amount;
                                "Document Date" := PurchInvHeader."Document Date";
                                "Salesperson/Purchaser Code" := PurchInvHeader."Purchaser Code";
                                if Location.Get(PurchInvHeader."Location Code") then
                                    if Location."HISResponsible No." <> '' then
                                        "Responsible Resource No." := Location."HISResponsible No.";
                                if "Audit Type" = "Audit Type"::Contact then
                                    if Job.Get("Job No.") then
                                        "Responsible Resource No." := Job."Person Responsible";
                            end;
                        Enum::HISAuditDocumentType::"Purchase Invoice":
                            begin
                                PurchHeader.Get(Enum::"Purchase Document Type"::Invoice, "Document No.");
                                PurchHeader.CalcFields(Amount);
                                if (not IsTemporary) and ("Audit Reference" = '') then begin
                                    case "Audit Type" of
                                        "Audit Type"::Job:

                                            "Audit Reference" := PurchHeader."KVSPSAJob No.";
                                        "Audit Type"::Vendor:

                                            "Audit Reference" := PurchHeader."Buy-from Vendor No.";
                                        "Audit Type"::Contact:
                                            begin
                                                if PurchHeader."HISCompany Contact No." = '' then
                                                    if Contact.Get(PurchHeader."Buy-from Contact No.") then
                                                        if Contact.Type = Contact.Type::Person then
                                                            PurchHeader."HISCompany Contact No." := Contact."Company No."
                                                        else
                                                            PurchHeader."HISCompany Contact No." := Contact."No.";
                                                "Audit Reference" := PurchHeader."HISCompany Contact No.";
                                            end;
                                    end;  // CASE
                                    JobNo := PurchHeader."HISaWF - Project No.";
                                    if "Job No." = '' then
                                        "Job No." := PurchHeader."KVSPSAJob No.";
                                end;
                                Amount := PurchHeader.Amount;
                                "Document Date" := PurchHeader."Document Date";
                                "Salesperson/Purchaser Code" := PurchHeader."Purchaser Code";

                                if Location.Get(PurchHeader."Location Code") then
                                    if Location."HISResponsible No." <> '' then
                                        "Responsible Resource No." := Location."HISResponsible No.";
                                if "Audit Type" = "Audit Type"::Contact then
                                    if Job.Get("Job No.") then
                                        "Responsible Resource No." := Job."Person Responsible";
                            end;

                        Enum::HISAuditDocumentType::Quote:
                            begin
                                PurchHeader.Get(Enum::"Purchase Document Type"::Quote, "Document No.");
                                PurchHeader.CalcFields(Amount);
                                if (not IsTemporary) and ("Audit Reference" = '') then begin
                                    case "Audit Type" of
                                        "Audit Type"::Job:

                                            "Audit Reference" := PurchHeader."KVSPSAJob No.";
                                        "Audit Type"::Vendor:

                                            "Audit Reference" := PurchHeader."Buy-from Vendor No.";
                                        "Audit Type"::Contact:
                                            begin
                                                if PurchHeader."HISCompany Contact No." = '' then
                                                    if Contact.Get(PurchHeader."Buy-from Contact No.") then
                                                        if Contact.Type = Contact.Type::Person then
                                                            PurchHeader."HISCompany Contact No." := Contact."Company No."
                                                        else
                                                            PurchHeader."HISCompany Contact No." := Contact."No.";
                                                "Audit Reference" := PurchHeader."HISCompany Contact No.";
                                            end;
                                    end;  // CASE
                                    JobNo := PurchHeader."HISaWF - Project No.";
                                    if "Job No." = '' then
                                        "Job No." := PurchHeader."KVSPSAJob No.";
                                end;
                                Amount := PurchHeader.Amount;
                                "Document Date" := PurchHeader."Document Date";
                                "Salesperson/Purchaser Code" := PurchHeader."Purchaser Code";

                                if Location.Get(PurchHeader."Location Code") then
                                    if Location."HISResponsible No." <> '' then
                                        "Responsible Resource No." := Location."HISResponsible No.";
                                if "Audit Type" = "Audit Type"::Contact then
                                    if Job.Get("Job No.") then
                                        "Responsible Resource No." := Job."Person Responsible";
                            end;
                        Enum::HISAuditDocumentType::"Purchase Order":
                            begin
                                PurchHeader.Get(Enum::"Purchase Document Type"::Order, "Document No.");
                                PurchHeader.CalcFields(Amount);
                                if (not IsTemporary) and ("Audit Reference" = '') then begin
                                    case "Audit Type" of
                                        "Audit Type"::Job:

                                            "Audit Reference" := PurchHeader."KVSPSAJob No.";
                                        "Audit Type"::Vendor:

                                            "Audit Reference" := PurchHeader."Buy-from Vendor No.";
                                        "Audit Type"::Contact:
                                            begin
                                                if PurchHeader."HISCompany Contact No." = '' then
                                                    if Contact.Get(PurchHeader."Buy-from Contact No.") then
                                                        if Contact.Type = Contact.Type::Person then
                                                            PurchHeader."HISCompany Contact No." := Contact."Company No."
                                                        else
                                                            PurchHeader."HISCompany Contact No." := Contact."No.";
                                                "Audit Reference" := PurchHeader."HISCompany Contact No.";
                                            end;
                                    end;  // CASE
                                    JobNo := PurchHeader."HISaWF - Project No.";
                                    if "Job No." = '' then
                                        "Job No." := PurchHeader."KVSPSAJob No.";
                                end;
                                Amount := PurchHeader.Amount;
                                "Document Date" := PurchHeader."Document Date";
                                "Salesperson/Purchaser Code" := PurchHeader."Purchaser Code";

                                if Location.Get(PurchHeader."Location Code") then
                                    if Location."HISResponsible No." <> '' then
                                        "Responsible Resource No." := Location."HISResponsible No.";
                                if "Audit Type" = "Audit Type"::Contact then
                                    if Job.Get("Job No.") then
                                        "Responsible Resource No." := Job."Person Responsible";
                            end;

                        Enum::HISAuditDocumentType::"Purchase Rcpt.":
                            begin
                                PurchRcptHeader.Get("Document No.");
                                if (not IsTemporary) and ("Audit Reference" = '') then begin
                                    case "Audit Type" of
                                        "Audit Type"::Job:

                                            "Audit Reference" := PurchRcptHeader."KVSPSAJob No.";
                                        "Audit Type"::Vendor:

                                            "Audit Reference" := PurchRcptHeader."Buy-from Vendor No.";
                                        "Audit Type"::Contact:
                                            begin
                                                if Contact.Get(PurchRcptHeader."Buy-from Contact No.") then
                                                    if Contact.Type = Contact.Type::Person then
                                                        PurchRcptHeader."Buy-from Contact No." := Contact."Company No.";
                                                "Audit Reference" := PurchRcptHeader."Buy-from Contact No.";
                                            end;
                                    end;  // CASE
                                    JobNo := PurchRcptHeader."KVSPSAJob No.";
                                end;
                                "Salesperson/Purchaser Code" := PurchRcptHeader."Purchaser Code";
                                "Document Date" := PurchRcptHeader."Document Date";
                                if Location.Get(PurchRcptHeader."Location Code") then
                                    if Location."HISResponsible No." <> '' then
                                        "Responsible Resource No." := Location."HISResponsible No.";
                                if "Audit Type" = "Audit Type"::Contact then
                                    if Job.Get("Job No.") then
                                        "Responsible Resource No." := Job."Person Responsible";
                            end;
                        Enum::HISAuditDocumentType::"Posted Sales Invoice":
                            begin
                                SalesInvHeader.Get("Document No.");
                                SalesInvHeader.CalcFields(Amount);
                                if (not IsTemporary) and ("Audit Reference" = '') then begin
                                    case "Audit Type" of
                                        "Audit Type"::Job:

                                            "Audit Reference" := SalesInvHeader."KVSPSAJob No.";
                                        "Audit Type"::Vendor:

                                            "Audit Reference" := SalesInvHeader."Sell-to Customer No.";
                                        "Audit Type"::Contact:
                                            begin
                                                if Contact.Get(SalesInvHeader."Sell-to Contact No.") then
                                                    if Contact.Type = Contact.Type::Person then
                                                        SalesInvHeader."Sell-to Contact No." := Contact."Company No.";
                                                "Audit Reference" := SalesInvHeader."Sell-to Contact No.";
                                            end;
                                    end;  // CASE
                                    JobNo := SalesInvHeader."KVSPSAJob No.";
                                end;
                                Amount := SalesInvHeader.Amount;
                                "Document Date" := SalesInvHeader."Document Date";
                                "Salesperson/Purchaser Code" := SalesInvHeader."Salesperson Code";
                                if Job.Get("Job No.") then
                                    "Responsible Resource No." := Job."Person Responsible";
                            end;
                        Enum::HISAuditDocumentType::"Sales Invoice":
                            begin
                                SalesHeader.Get(Enum::"Sales Document Type"::Invoice, "Document No.");
                                SalesHeader.CalcFields(Amount);
                                if (not IsTemporary) and ("Audit Reference" = '') then begin
                                    case "Audit Type" of
                                        "Audit Type"::Job:

                                            "Audit Reference" := SalesHeader."KVSPSAJob No.";
                                        "Audit Type"::Vendor:

                                            "Audit Reference" := SalesHeader."Sell-to Customer No.";
                                        "Audit Type"::Contact:
                                            begin
                                                if Contact.Get(SalesHeader."Sell-to Contact No.") then
                                                    if Contact.Type = Contact.Type::Person then
                                                        SalesHeader."Sell-to Contact No." := Contact."Company No.";
                                                "Audit Reference" := SalesHeader."Sell-to Contact No.";
                                            end;
                                    end;  // CASE
                                    JobNo := SalesHeader."KVSPSAJob No.";
                                end;
                                Amount := SalesHeader.Amount;
                                "Document Date" := SalesHeader."Document Date";
                                "Salesperson/Purchaser Code" := SalesHeader."Salesperson Code";
                                if Job.Get("Job No.") then
                                    "Responsible Resource No." := Job."Person Responsible";
                            end;

                        Enum::HISAuditDocumentType::"Sales Shipment":
                            begin
                                SalesShipHeader.Get("Document No.");
                                if (not IsTemporary) and ("Audit Reference" = '') then begin
                                    case "Audit Type" of
                                        "Audit Type"::Job:

                                            "Audit Reference" := SalesShipHeader."KVSPSAJob No.";
                                        "Audit Type"::Vendor:

                                            "Audit Reference" := SalesShipHeader."Sell-to Customer No.";
                                        "Audit Type"::Contact:
                                            begin
                                                if Contact.Get(SalesShipHeader."Sell-to Contact No.") then
                                                    if Contact.Type = Contact.Type::Person then
                                                        SalesShipHeader."Sell-to Contact No." := Contact."Company No.";
                                                "Audit Reference" := SalesShipHeader."Sell-to Contact No.";
                                            end;
                                    end;  // CASE
                                    JobNo := SalesShipHeader."KVSPSAJob No.";
                                end;
                                "Document Date" := SalesShipHeader."Document Date";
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
            Editable = false;
        }
        field(9; "User ID"; Code[50])
        {
            Caption = 'User ID';
            DataClassification = EndUserIdentifiableInformation;
            Editable = false;
            TableRelation = User."User Name";
            ValidateTableRelation = false;
        }
        field(10; Status; Enum HISAuditStatus)
        {
            Caption = 'Status';
            Editable = false;

            trigger OnValidate()
            var
                AuditCode: Record "HISAudit Code";
                AuditHeader: Record "HISAudit Header";
                AuditLine: Record "HISAudit Line";
                AverageRating: Decimal;
                SumPercent: Decimal;
                SumWeightFactor: Decimal;
                SumWeightningValue: Decimal;
                NoOfAuditLines: Integer;
            begin
                if Status = Status::Released then begin
                    TestField("Audit Reference");
                    TestField(Description);
                    if "Document Type" <> Enum::HISAuditDocumentType::Empty then
                        TestField("Document No.");
                    AuditLine.SetRange("Audit No.", "No.");
                    if AuditLine.FindSet() then begin
                        repeat
                            if AuditLine."Relevant to Assessment" then begin
                                AuditCode.Get(AuditLine."Audit Code", "Audit Type Code");
                                if AuditLine.Percent < AuditCode."Treshold Value" then
                                    AuditLine.TestField(Comment);
                                if AuditCode."YesNo Question" then
                                    AuditLine.TestField("Yes-No");
                                SumPercent += AuditLine.Percent;
                                SumWeightningValue += AuditLine."Weightning Value";
                                SumWeightFactor += AuditLine."Weightning Factor";
                                NoOfAuditLines += 1;
                            end;
                            AuditLine.TestField(Rating);
                        until AuditLine.Next() = 0;
                        if (SumWeightFactor = 0) and (NoOfAuditLines <> 0) then
                            Rating := Round(SumPercent / NoOfAuditLines, 0.01)
                        else
                            if SumWeightFactor <> 0 then
                                Rating := (SumWeightningValue * 100) / SumWeightFactor
                            else
                                Rating := 0;
                    end else
                        Error(Text002, "No.");

                    AuditHeader.SetRange("Audit Reference", "Audit Reference");
                    AuditHeader.SetRange("Audit Type", "Audit Type");
                    AuditHeader.SetRange("Audit Type Code", "Audit Type Code");
                    AuditHeader.SetFilter("No.", '<>%1', "No.");
                    if AuditHeader.FindSet() then
                        repeat
                            AverageRating += AuditHeader.Rating;
                        until AuditHeader.Next() = 0;
                    AverageRating += Rating;
                    "Average Rating" := AverageRating / (AuditHeader.Count + 1);
                    "School Grade" := CalculateSchoolGrade(Rating);
                    SendAlertMail();
                end;
            end;
        }
        field(11; Rating; Decimal)
        {
            Caption = 'Rating';
            Editable = false;
            FieldClass = Normal;
        }
        field(13; "School Grade"; Decimal)
        {
            Caption = 'School Grade';
            Editable = false;
        }
        field(12; "Relevant to Assessment"; Boolean)
        {
            Caption = 'Relevant to Assessment';
            Editable = false;
        }
        field(15; "Average Rating"; Decimal)
        {
            Caption = 'Average Rating';
            Editable = false;
        }
        field(20; "Mail sent"; Boolean)
        {
            Caption = 'Mail sent';
            Editable = false;
        }
        field(21; "Sending Date Time"; DateTime)
        {
            Caption = 'Sending Date/Time';
            Editable = false;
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
        field(31; Optional; Boolean)
        {
            Caption = 'Optional';
        }
        field(40; "Job No."; Code[20])
        {
            Caption = 'Job No.';
            TableRelation = Job."No.";

            trigger OnValidate()
            var
                Job: Record Job;
            begin
                if Job.Get("Job No.") then begin
                    Rec."Job Status" := Job.Status;
                    SetResponsible("Job No.");
                end;
            end;
        }
        field(41; "Job Status"; Enum "Job Status")
        {
            Caption = 'Job Status';
            Description = 'KVS Extend Status with Lost';
            InitValue = Open;
        }
        field(42; "Begin Date"; Date)
        {
            Caption = 'Begin Date';
        }
        field(43; Mandatory; Boolean)
        {
            Caption = 'Mandatory';
        }
        field(44; IgnoreJobStatus; Boolean)
        {
            Caption = 'Ignore Job Status';
        }
        field(45; "Job Description"; Text[100])
        {
            CalcFormula = lookup(Job.Description where("No." = field("Job No.")));
            Caption = 'Job Description';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50; "Document Date"; Date)
        {
            Caption = 'Reference Date';
        }
        field(51; Amount; Decimal)
        {
            Caption = 'Amount';
        }
        field(60; "Contact No."; Code[20])
        {
            Caption = 'Contact No.';
            TableRelation = Contact."No.";
        }
        field(61; "Contact Name"; Text[100])
        {
            Caption = 'Contact Name';
        }
        field(70; "Purchase Order Type"; Code[10])
        {
            Caption = 'Purchase Order Type';
            TableRelation = KVSKBAPurchaseOrderType;
        }
        field(71; Rated; boolean)
        {
            Caption = 'Rated';
            trigger OnValidate()
            begin
                if Rated then begin
                    RatedBy := GetRatedBy();
                    RatedAt := Today;
                end;
            end;

        }
        field(72; RatedBy; Code[20])
        {
            Caption = 'Rated by';
        }
        field(73; RatedAt; Date)
        {
            Caption = 'Rated At';
        }
        field(80; "Responsibility Center"; Code[10])
        {
            Caption = 'Responsibility Center';
            TableRelation = "Responsibility Center".Code;
        }

    }

    keys
    {
        key(Key1; "No.")
        {
            Clustered = true;
        }
        key(Key2; "Audit Type Code", "Audit Type", "Audit Reference", "Responsibility Center") { }
        key(Key3; "Audit Type", "Audit Reference", "Relevant to Assessment", Date, Optional, Status)
        {
            MaintainSqlIndex = false;
            SumIndexFields = Rating;
        }
        key(Key4; Date)
        {

        }
    }

    trigger OnInsert()
    begin
        "User ID" := CopyStr(UserId, 1, MaxStrLen("User ID"));
        Date := Today;
    end;

    trigger OnDelete()
    var
        AuditLine: Record "HISAudit Line";
    begin
        TestStatusOpen();
        AuditLine.SetRange("Audit No.", "No.");
        AuditLine.DeleteAll();
    end;

    var
        Text001: Label 'Audit Lines for Audit %1 already exist. Do you want to replace the Audit Lines?';
        Text002: Label 'No Audit Lines found for Audit %1.';
        Text004: Label '%1 not allowed for Customers';
        Text005: Label '%1 not allowed for Vendors';

    procedure GetPostedDocNo() DocNo: Code[20]
    var
        PurchInvHeader: Record "Purch. Inv. Header";
        PurchInvLine: Record "Purch. Inv. Line";
        PurchRcptLine: Record "Purch. Rcpt. Line";
        SalesInvHeader: Record "Sales Invoice Header";
        SalesInvLine: Record "Sales Invoice Line";
        SalesShptLine: Record "Sales Shipment Line";
    begin

        if "Document Type" = Enum::HISAuditDocumentType::"Purchase Invoice" then begin
            PurchInvHeader.SetRange("Pre-Assigned No.", "Document No.");
            if PurchInvHeader.FindLast() then
                DocNo := PurchInvHeader."No.";
        end;
        if "Document Type" = Enum::HISAuditDocumentType::"Sales Invoice" then begin
            SalesInvHeader.SetRange("Pre-Assigned No.", "Document No.");
            if SalesInvHeader.FindLast() then
                DocNo := SalesInvHeader."No.";
        end;
        if "Document Type" = Enum::HISAuditDocumentType::"Purchase Rcpt." then begin
            PurchRcptLine.SetRange("Document No.", "Document No.");
            PurchRcptLine.SetFilter("Qty. Invoiced (Base)", '>%1', 0);
            if PurchRcptLine.FindFirst() then begin
                PurchInvLine.SetRange("Order No.", PurchRcptLine."Order No.");
                PurchInvLine.SetRange("Order Line No.", PurchRcptLine."Order Line No.");
                if PurchInvLine.FindFirst() then
                    DocNo := PurchInvLine."Document No.";
            end;
        end;
        if "Document Type" = Enum::HISAuditDocumentType::"Sales Shipment" then begin
            SalesShptLine.SetRange("Document No.", "Document No.");
            SalesShptLine.SetFilter("Qty. Invoiced (Base)", '>%1', 0);
            if SalesShptLine.FindFirst() then begin
                SalesInvLine.SetRange("Order No.", SalesShptLine."Order No.");
                SalesInvLine.SetRange("Order Line No.", SalesShptLine."Order Line No.");
                if SalesInvLine.FindFirst() then
                    DocNo := SalesInvLine."Document No.";
            end;
        end;

        if "Document Type" in [Enum::HISAuditDocumentType::"Posted Purch. Invoice", Enum::HISAuditDocumentType::"Posted Sales Invoice"] then
            DocNo := "Document No.";
    end;

    procedure SetResponsible(JobNumber: Code[20])
    var
        Job: Record Job;
    begin
        if JobNumber = '' then
            exit;
        if Job.Get(JobNumber) then begin
            Validate("Responsible Resource No.", Job."Person Responsible");
            Modify();
        end;
    end;

    procedure TestStatusOpen()
    begin
        TestField(Status, Enum::HISAuditStatus::Open);
    end;

    local procedure SendAlertMail()
    var
        Customer: Record Customer;
        AuditCode: Record "HISAudit Code";
        AuditLine: Record "HISAudit Line";
        AuditType: Record "HISAudit Type";
        Job: Record Job;
        Vendor: Record Vendor;
        eMail: Codeunit Email;
        //cMail: Codeunit "SMTP Mail";
        Mail: Codeunit "Email Message";
        SendMail: Boolean;
        BodyLabel: Label 'Audit %1 for %2 %3 treshold undercut, rated by %4 with total rating %5 (%6)';
        SubjectLabel: Label 'Audit %1 for %2 %3 treshold undercut (%4)';
        DescriptionVar: Text[100];
        Body: Text[250];
        Subject: Text[250];
    begin
        if "Mail sent" then
            exit;
        if not AuditType.Get("Audit Type Code") then
            exit;
        AuditLine.SetRange("Audit No.", "No.");
        if not AuditLine.FindSet(false) then
            exit;
        SendMail := false;
        repeat
            AuditCode.Get(AuditLine."Audit Code", "Audit Type Code");
            if AuditLine.Percent < AuditCode."Treshold Value" then
                SendMail := true;
        until AuditLine.Next() = 0;
        if not SendMail then
            exit;
        if "Audit Type" = "Audit Type"::Vendor then begin
            Vendor.Get("Audit Reference");
            DescriptionVar := Vendor.Name;
        end;
        if "Audit Type" = "Audit Type"::Customer then begin
            Customer.Get("Audit Reference");
            DescriptionVar := Customer.Name;
        end;
        if "Audit Type" = "Audit Type"::Job then begin
            Job.Get("Audit Reference");
            DescriptionVar := Job.Description;
        end;
        Subject := StrSubstNo(SubjectLabel, "No.", Format("Audit Type"), "Audit Reference", DescriptionVar);
        Body := StrSubstNo(BodyLabel, "No.", Format("Audit Type"), "Audit Reference", "User ID", Round(Rating, 0.01), DescriptionVar);
        //Mail.CreateMessage('NAV System', 'NoReply@hoermann-gruppe.com', AuditType."Mail Recipient", tSubject, tBody, true);
        Mail.Create(AuditType."Mail Recipient", Subject, Body);

        Mail.AppendToBody('<br>');
        Mail.AppendToBody('<table Border = "1">');
        Mail.AppendToBody('<tr>');
        Mail.AppendToBody('<th> Frage </th>');
        Mail.AppendToBody('<th> Bewertung </th>');
        Mail.AppendToBody('<th> Bemerkung </th>');
        Mail.AppendToBody('</tr>');

        AuditLine.FindSet(false);
        repeat
            //Mail.AppendToBody(STRSUBSTNO('%1 (%2)',AuditLine.Question,AuditLine.Percent));
            Mail.AppendToBody('<tr>');
            Mail.AppendToBody('<td>' + Format(AuditLine.Question) + '</td>');
            Mail.AppendToBody('<td>' + Format(AuditLine.Rating) + '</td>');
            Mail.AppendToBody('<td>' + Format(AuditLine.Comment) + '</td>');
            Mail.AppendToBody('</tr>');
        until AuditLine.Next() = 0;
        Mail.AppendToBody('</table>');
        Mail.AppendToBody('<br>');
        Mail.AppendToBody('<a href=' + GetUrl(CurrentClientType, CompanyName, ObjectType::Page, 50033, Rec) + '>' + 'Link zu NAV</a>');
        Mail.AppendToBody('<hr>');
        eMail.Send(Mail);

        "Mail sent" := true;
        "Sending Date Time" := CurrentDateTime;
        Modify();
    end;

    local procedure GetRatedBy(): Code[20]
    var
        UserSetup: record "User Setup";
    begin
        UserSetup.Get(UserID);
        Exit(UserSetup."KVSPSAResource No.");
    end;

    local procedure CalculateSchoolGrade(PercentValue: Decimal): Decimal
    var
        AuditLine: Record "HISAudit Line";
        SumRating: Decimal;
        NoOfLines: Integer;
    begin
        AuditLine.SetRange("Audit No.", "No.");
        AuditLine.SetRange("Relevant to Assessment", true);
        if AuditLine.FindSet() then begin
            repeat
                SumRating += AuditLine.Rating;
                NoOfLines += 1;
            until AuditLine.Next() = 0;
            if NoOfLines > 0 then
                exit(SumRating / NoOfLines);
        end;
        exit(0);
    end;
}
