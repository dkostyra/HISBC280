table 50024 "HISAudit Header"
{
    // HIS.DAKO: New Field "Salesperson/Purchaser Code"

    Caption = 'Audit Header';
    DrillDownPageID = "HISAudit List";
    LookupPageID = "HISAudit List";

    fields
    {
        field(1; "No."; Integer)
        {
            AutoIncrement = true;
            Caption = 'No.';

            trigger OnValidate()
            begin
                TestField(Status, Status::Open);
            end;
        }
        field(2; Description; Text[250])
        {
            Caption = 'Description';

            trigger OnValidate()
            begin
                TestField(Status, Status::Open);
            end;
        }
        field(3; "Audit Type Code"; Code[20])
        {
            Caption = 'Audit Type Code';
            TableRelation = "HISAudit Type".Code;

            trigger OnValidate()
            var
                AuditType: Record "HISAudit Type";
                AuditCode: Record "HISAudit Code";
                AuditLine: Record "HISAudit Line";
            begin
                if not IsTemporary then begin
                    TestField(Status, Status::Open);
                    AuditLine.SetRange("Audit No.", "No.");
                    if AuditLine.FindFirst then
                        if not Confirm(Text001, true, "No.") then
                            exit;
                    AuditLine.DeleteAll;
                    AuditLine.Reset;
                    if AuditType.Get("Audit Type Code") then begin
                        "Audit Type" := AuditType.Type;
                        "Relevant to Assessment" := AuditType."Relevant to Assessment";
                        //"Audit Reference" := '';
                        Optional := AuditType.Optional;
                        AuditCode.SetRange("Audit Type", AuditType.Code);
                        if AuditCode.FindSet then
                            repeat
                                AuditLine.Init;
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
                                AuditLine.Insert;
                            until AuditCode.Next = 0;
                    end;
                end;
            end;
        }
        //field(4; "Audit Type"; Option)
        field(4; "Audit Type"; enum HISAuditTypes)
        {
            Caption = 'Audit Type';
            // OptionCaption = ' ,Vendor,Customer,Job,Contact';
            // OptionMembers = " ",Vendor,Customer,Job,Contact;

            trigger OnValidate()
            begin
                if not IsTemporary then begin
                    TestField(Status, Status::Open);
                    if "Audit Type" <> xRec."Audit Type" then
                        Validate("Audit Reference", '');
                end;
            end;
        }
        field(5; "Audit Reference"; Code[20])
        {
            Caption = 'Audit Reference';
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
                TestField(Status, Status::Open);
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
        field(6; "Document Type"; Option)
        {
            Caption = 'Document Type';
            OptionCaption = ' ,Purchase Rcpt.,Purchase Invoice,Sales Shipment,Sales Invoice,Posted Purch. Invoice,Posted Sales Invoice,Quote,Purchase Order';
            OptionMembers = " ","Purchase Rcpt.","Purchase Invoice","Sales Shipment","Sales Invoice","Posted Purch. Invoice","Posted Sales Invoice",Quote,"Purchase Order";

            trigger OnValidate()
            begin
                TestField(Status, Status::Open);
                if "Document Type" <> xRec."Document Type" then
                    "Document No." := '';
                if "Audit Type" = "Audit Type"::Customer then
                    if "Document Type" in ["Document Type"::"Posted Purch. Invoice", "Document Type"::"Purchase Invoice", "Document Type"::"Purchase Rcpt.", "Document Type"::Quote, "Document Type"::"Purchase Order"] then
                        Error(Text004, Format("Document Type"));
                if "Audit Type" = "Audit Type"::Vendor then
                    if "Document Type" in ["Document Type"::"Posted Sales Invoice", "Document Type"::"Sales Invoice", "Document Type"::"Sales Shipment"] then
                        Error(Text005, Format("Document Type"));
            end;
        }
        field(7; "Document No."; Code[20])
        {
            Caption = 'Document No.';
            TableRelation = IF ("Document Type" = CONST("Purchase Rcpt."),
                                "Audit Type" = CONST(Vendor)) "Purch. Rcpt. Header"."No." WHERE("Buy-from Vendor No." = FIELD("Audit Reference"))
            ELSE
            IF ("Document Type" = CONST("Purchase Rcpt."),
                                         "Audit Type" = CONST(Contact)) "Purch. Rcpt. Header"."No."
            ELSE
            IF ("Document Type" = CONST("Posted Purch. Invoice"),
                                                  "Audit Type" = CONST(Vendor)) "Purch. Inv. Header"."No." WHERE("Buy-from Vendor No." = FIELD("Audit Reference"))
            ELSE
            IF ("Document Type" = CONST("Posted Purch. Invoice"),
                                                           "Audit Type" = CONST(Contact)) "Purch. Inv. Header"."No."
            ELSE
            IF ("Document Type" = CONST("Purchase Invoice"),
                                                                    "Audit Type" = CONST(Vendor)) "Purchase Header"."No." WHERE("Buy-from Vendor No." = FIELD("Audit Reference"))
            ELSE
            IF ("Document Type" = CONST("Purchase Invoice"),
                                                                             "Audit Type" = CONST(Contact)) "Purchase Header"."No."
            ELSE
            IF ("Document Type" = CONST("Posted Sales Invoice"),
                                                                                      "Audit Type" = CONST(Customer)) "Sales Invoice Header"."No." WHERE("Sell-to Customer No." = FIELD("Audit Reference"))
            ELSE
            IF ("Document Type" = CONST("Posted Sales Invoice"),
                                                                                               "Audit Type" = CONST(Contact)) "Sales Invoice Header"."No."
            ELSE
            IF ("Document Type" = CONST("Sales Shipment"),
                                                                                                        "Audit Type" = CONST(Customer)) "Sales Shipment Header"."No." WHERE("Sell-to Customer No." = FIELD("Audit Reference"))
            ELSE
            IF ("Document Type" = CONST("Sales Shipment"),
                                                                                                                 "Audit Type" = CONST(Contact)) "Sales Shipment Header"."No."
            ELSE
            IF ("Document Type" = CONST("Sales Invoice"),
                                                                                                                          "Audit Type" = CONST(Customer)) "Sales Header"."No." WHERE("Sell-to Customer No." = FIELD("Audit Reference"))
            ELSE
            IF ("Document Type" = CONST("Sales Invoice"),
                                                                                                                                   "Audit Type" = CONST(Contact)) "Sales Header"."No."
            ELSE
            IF ("Document Type" = CONST(Quote),
                                                                                                                                            "Audit Type" = CONST(Vendor)) "Purchase Header"."No." WHERE("Buy-from Vendor No." = FIELD("Audit Reference"),
                                                                                                                                                                                                       "Document Type" = CONST(Quote))
            ELSE
            IF ("Document Type" = CONST(Quote),
                                                                                                                                                                                                                "Audit Type" = CONST(Customer)) "Sales Header"."No." WHERE("Sell-to Customer No." = FIELD("Audit Reference"),
                                                                                                                                                                                                                                                                          "Document Type" = CONST(Quote))
            ELSE
            IF ("Document Type" = CONST(Quote),
                                                                                                                                                                                                                                                                                   "Audit Type" = CONST(Contact)) "Purchase Header"."No." WHERE("Document Type" = CONST(Quote))
            ELSE
            IF ("Document Type" = CONST("Purchase Order"),
                                                                                                                                                                                                                                                                                            "Audit Type" = CONST(Contact)) "Purchase Header"."No." WHERE("Document Type" = CONST(Order))
            ELSE
            IF ("Document Type" = CONST("Purchase Order"),
                                                                                                                                                                                                                                                                                                     "Audit Type" = CONST(Vendor)) "Purchase Header"."No." WHERE("Buy-from Vendor No." = FIELD("Audit Reference"),
                                                                                                                                                                                                                                                                                                                                                                "Document Type" = CONST(Order));
            //This property is currently not supported
            //TestTableRelation = false;
            ValidateTableRelation = false;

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
                Contact: Record Contact;
            begin
                //IF "Audit Type" = "Audit Type"::Contact THEN
                //  ERROR(Text006);

                TestField(Status, Status::Open);
                TestField("Audit Type");

                if "Document No." <> '' then begin
                    AuditHeader.SetRange("Document Type", "Document Type");
                    AuditHeader.SetRange("Document No.", "Document No.");
                    AuditHeader.SetFilter("No.", '<>%1', "No.");
                    AuditHeader.SetFilter("Audit Type Code", '<>%1', "Audit Type Code");
                    if AuditHeader.FindFirst then begin
                        if GuiAllowed then
                            Message(Text003, "Document Type", "Document No.");
                    end;
                end;
                if "Document No." <> '' then begin
                    case "Document Type" of
                        "Document Type"::"Posted Purch. Invoice":
                            begin
                                PurchInvHeader.Get("Document No.");
                                PurchInvHeader.CalcFields(Amount);
                                if (not IsTemporary) and ("Audit Reference" = '') then begin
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
                        "Document Type"::"Purchase Invoice":
                            begin
                                PurchHeader.Get(PurchHeader."Document Type"::Invoice, "Document No.");
                                PurchHeader.CalcFields(Amount);
                                if (not IsTemporary) and ("Audit Reference" = '') then begin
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

                        "Document Type"::Quote:
                            begin
                                PurchHeader.Get(PurchHeader."Document Type"::Quote, "Document No.");
                                PurchHeader.CalcFields(Amount);
                                if (not IsTemporary) and ("Audit Reference" = '') then begin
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
                        "Document Type"::"Purchase Order":
                            begin
                                PurchHeader.Get(PurchHeader."Document Type"::Order, "Document No.");
                                PurchHeader.CalcFields(Amount);
                                if (not IsTemporary) and ("Audit Reference" = '') then begin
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

                        "Document Type"::"Purchase Rcpt.":
                            begin
                                PurchRcptHeader.Get("Document No.");
                                if (not IsTemporary) and ("Audit Reference" = '') then begin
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
                        "Document Type"::"Posted Sales Invoice":
                            begin
                                SalesInvHeader.Get("Document No.");
                                SalesInvHeader.CalcFields(Amount);
                                if (not IsTemporary) and ("Audit Reference" = '') then begin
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
                        "Document Type"::"Sales Invoice":
                            begin
                                SalesHeader.Get(SalesHeader."Document Type"::Invoice, "Document No.");
                                SalesHeader.CalcFields(Amount);
                                if (not IsTemporary) and ("Audit Reference" = '') then begin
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

                        "Document Type"::"Sales Shipment":
                            begin
                                SalesShipHeader.Get("Document No.");
                                if (not IsTemporary) and ("Audit Reference" = '') then begin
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
            Editable = false;
        }
        field(10; Status; Option)
        {
            Caption = 'Status';
            Editable = false;
            OptionCaption = 'Open,Released';
            OptionMembers = Open,Released;

            trigger OnValidate()
            var
                AuditHeader: Record "HISAudit Header";
                AuditLine: Record "HISAudit Line";
                AuditCode: Record "HISAudit Code";
                dRating: Decimal;
                dAverage: Decimal;
                dSumProd: Decimal;
                dWeight: Decimal;
                iCount: Integer;
            begin
                if Status = Status::Released then begin
                    TestField("Audit Reference");
                    TestField(Description);
                    if "Document Type" <> 0 then
                        TestField("Document No.");
                    AuditLine.SetRange("Audit No.", "No.");
                    if AuditLine.FindSet then begin
                        repeat
                            if AuditLine."Relevant to Assessment" then begin
                                AuditCode.Get(AuditLine."Audit Code", "Audit Type Code");
                                if AuditLine.Percent < AuditCode."Treshold Value" then
                                    AuditLine.TestField(Comment);
                                if AuditCode."YesNo Question" then
                                    AuditLine.TestField("Yes-No");
                                dRating += AuditLine.Percent;
                                dSumProd += AuditLine."Weightning Value";
                                dWeight += AuditLine."Weightning Factor";
                                iCount += 1;
                            end;
                        until AuditLine.Next = 0;
                        if (dWeight = 0) and (iCount <> 0) then begin
                            Rating := Round(dRating / iCount, 0.01);
                        end else begin
                            if dWeight <> 0 then
                                Rating := (dSumProd * 100) / dWeight
                            else
                                Rating := 0;
                        end;
                    end else
                        Error(Text002, "No.");

                    AuditHeader.SetRange("Audit Reference", "Audit Reference");
                    AuditHeader.SetRange("Audit Type", "Audit Type");
                    AuditHeader.SetRange("Audit Type Code", "Audit Type Code");
                    AuditHeader.SetFilter("No.", '<>%1', "No.");
                    if AuditHeader.FindSet then
                        repeat
                            dAverage += AuditHeader.Rating;
                        until AuditHeader.Next = 0;
                    dAverage += Rating;
                    "Average Rating" := dAverage / (AuditHeader.Count + 1);
                    SendAlertMail;
                end;
            end;
        }
        field(11; Rating; Decimal)
        {
            Caption = 'Rating';
            Editable = false;
            FieldClass = Normal;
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
            DataClassification = ToBeClassified;
        }
        field(40; "Job No."; Code[20])
        {
            Caption = 'Job No.';
            DataClassification = ToBeClassified;
            TableRelation = Job."No.";

            trigger OnValidate()
            var
                Job: Record Job;
            begin
                if Job.Get("Job No.") then begin
                    "Job Status" := Job.Status;
                    SetResponsible("Job No.");
                end;
            end;
        }
        field(41; "Job Status"; Option)
        {
            Caption = 'Job Status';
            DataClassification = ToBeClassified;
            Description = 'KVS Extend Status with Lost';
            InitValue = Open;
            OptionCaption = 'Planning,Quote,Open,Completed,,,,,Lost,not available';
            OptionMembers = Planning,Quote,Open,Completed,,,,,Lost,"not available";

            trigger OnValidate()
            var
                JobPlanningLine: Record "Job Planning Line";
                JobPlanningLineReserve: Codeunit "Job Planning Line-Reserve";
            begin
            end;
        }
        field(42; "Begin Date"; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(43; Mandatory; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(45; "Job Description"; Text[100])
        {
            CalcFormula = Lookup(Job.Description WHERE("No." = FIELD("Job No.")));
            Caption = 'Job Description';
            FieldClass = FlowField;
        }
        field(50; "Document Date"; Date)
        {
            Caption = 'Reference Date';
            DataClassification = ToBeClassified;
        }
        field(51; Amount; Decimal)
        {
            Caption = 'Amount';
            DataClassification = ToBeClassified;
        }
        field(60; "Contact No."; Code[20])
        {
            Caption = 'Contact No.';
            DataClassification = ToBeClassified;
            TableRelation = Contact."No.";
        }
        field(61; "Contact Name"; Text[100])
        {
            Caption = 'Contact Name';
            DataClassification = ToBeClassified;
        }
        field(70; "Purchase Order Type"; Code[10])
        {
            Caption = 'Purchase Order Type';
            DataClassification = ToBeClassified;
            TableRelation = KVSKBAPurchaseOrderType;
        }
    }

    keys
    {
        key(Key1; "No.")
        {
            Clustered = true;
        }
        key(Key2; "Audit Type Code", "Audit Type", "Audit Reference")
        {
        }
    }

    fieldgroups
    {
    }

    trigger OnDelete()
    var
        rAuditLine: Record "HISAudit Line";
    begin
        TestField(Status, Status::Open);
        rAuditLine.SetRange("Audit No.", "No.");
        rAuditLine.DeleteAll;
    end;

    trigger OnInsert()
    begin
        "User ID" := UserId;
        Date := Today;
    end;

    var
        Text001: Label 'Audit Lines for Audit %1 already exist. Do you want to replace the Audit Lines?';
        Text002: Label 'No Audit Lines found for Audit %1.';
        Text003: Label 'Note: Audit for %1 %2 already exists.';
        Text004: Label '%1 not allowed for Customers';
        Text005: Label '%1 not allowed for Vendors';
        Text006: Label 'It is not possible to assign a Document to a Contact.';

    procedure TestStatusOpen()
    begin
        TestField(Status, Status::Open);
    end;

    local procedure SendAlertMail()
    var
        cMail: Codeunit "SMTP Mail";
        MessageText: Text[250];
        AuditType: Record "HISAudit Type";
        AuditLine: Record "HISAudit Line";
        AuditCode: Record "HISAudit Code";
        SendMail: Boolean;
        tSubject: Text[250];
        txtSubject: Label 'Audit %1 for %2 %3 treshold undercut (%4)';
        txtBody: Label 'Audit %1 for %2 %3 treshold undercut, rated by %4 with total rating %5 (%6)';
        tBody: Text[250];
        irCust: Record Customer;
        irVend: Record Vendor;
        irJob: Record Job;
        tDescription: Text[80];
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
        until AuditLine.Next = 0;
        if not SendMail then
            exit;
        if "Audit Type" = "Audit Type"::Vendor then begin
            irVend.Get("Audit Reference");
            tDescription := irVend.Name;
        end;
        if "Audit Type" = "Audit Type"::Customer then begin
            irCust.Get("Audit Reference");
            tDescription := irCust.Name;
        end;
        if "Audit Type" = "Audit Type"::Job then begin
            irJob.Get("Audit Reference");
            tDescription := irJob.Description;
        end;
        tSubject := StrSubstNo(txtSubject, "No.", Format("Audit Type"), "Audit Reference", tDescription);
        tBody := StrSubstNo(txtBody, "No.", Format("Audit Type"), "Audit Reference", "User ID", Round(Rating, 0.01), tDescription);
        cMail.CreateMessage('NAV System', 'NoReply@hoermann-gruppe.com', AuditType."Mail Recipient", tSubject, tBody, true);

        cMail.AppendBody('<br>');
        cMail.AppendBody('<table Border = "1">');
        cMail.AppendBody('<tr>');
        cMail.AppendBody('<th> Frage </th>');
        cMail.AppendBody('<th> Bewertung </th>');
        cMail.AppendBody('<th> Bemerkung </th>');
        cMail.AppendBody('</tr>');

        AuditLine.FindSet(false);
        repeat
            //cMail.AppendBody(STRSUBSTNO('%1 (%2)',AuditLine.Question,AuditLine.Percent));
            cMail.AppendBody('<tr>');
            cMail.AppendBody('<td>' + Format(AuditLine.Question) + '</td>');
            cMail.AppendBody('<td>' + Format(AuditLine.Rating) + '</td>');
            cMail.AppendBody('<td>' + Format(AuditLine.Comment) + '</td>');
            cMail.AppendBody('</tr>');
        until AuditLine.Next = 0;
        cMail.AppendBody('</table>');
        cMail.AppendBody('<br>');
        cMail.AppendBody('<a href=' + GetUrl(CurrentClientType, CompanyName, OBJECTTYPE::Page, 50033, Rec) + '>' + 'Link zu NAV</a>');
        cMail.AppendBody('<hr>');
        cMail.Send;
        "Mail sent" := true;
        "Sending Date Time" := CurrentDateTime;
        Modify;
    end;

    procedure GetPostedDocNo() DocNo: Code[20]
    var
        irPurchInvHeader: Record "Purch. Inv. Header";
        irSalesInvHeader: Record "Sales Invoice Header";
        irPurchRcptLine: Record "Purch. Rcpt. Line";
        irSalesShptLine: Record "Sales Shipment Line";
        irPurchInvLine: Record "Purch. Inv. Line";
        irSalesInvLine: Record "Sales Invoice Line";
    begin
        // Purchase Rcpt.,Purchase Invoice,Sales Shipment,Sales Invoice,Posted Purch. Invoice,Posted Sales Invoice
        if "Document Type" = "Document Type"::"Purchase Invoice" then begin
            irPurchInvHeader.SetRange("Pre-Assigned No.", "Document No.");
            if irPurchInvHeader.FindLast then
                DocNo := irPurchInvHeader."No.";
        end;
        if "Document Type" = "Document Type"::"Sales Invoice" then begin
            irSalesInvHeader.SetRange("Pre-Assigned No.", "Document No.");
            if irSalesInvHeader.FindLast then
                DocNo := irSalesInvHeader."No.";
        end;
        if "Document Type" = "Document Type"::"Purchase Rcpt." then begin
            irPurchRcptLine.SetRange("Document No.", "Document No.");
            irPurchRcptLine.SetFilter("Qty. Invoiced (Base)", '>%1', 0);
            if irPurchRcptLine.FindFirst then begin
                irPurchInvLine.SetRange("Order No.", irPurchRcptLine."Order No.");
                irPurchInvLine.SetRange("Order Line No.", irPurchRcptLine."Order Line No.");
                if irPurchInvLine.FindFirst then
                    DocNo := irPurchInvLine."Document No.";
            end;
        end;
        if "Document Type" = "Document Type"::"Sales Shipment" then begin
            irSalesShptLine.SetRange("Document No.", "Document No.");
            irSalesShptLine.SetFilter("Qty. Invoiced (Base)", '>%1', 0);
            if irSalesShptLine.FindFirst then begin
                irSalesInvLine.SetRange("Order No.", irSalesShptLine."Order No.");
                irSalesInvLine.SetRange("Order Line No.", irSalesShptLine."Order Line No.");
                if irSalesInvLine.FindFirst then
                    DocNo := irSalesInvLine."Document No.";
            end;
        end;

        if "Document Type" in ["Document Type"::"Posted Purch. Invoice", "Document Type"::"Posted Sales Invoice"] then
            DocNo := "Document No.";
    end;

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

    local procedure IsOnlyBoolean(): Boolean
    var
        AuditCode: Record "HISAudit Code";
    begin
        AuditCode.SetRange(Code, "Audit Type Code");
        AuditCode.SetRange("YesNo Question", false);
        if AuditCode.FindFirst then
            exit(false)
        else
            exit(true);
    end;
}

