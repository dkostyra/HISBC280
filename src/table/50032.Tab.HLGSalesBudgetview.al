table 50032 "HISHLG Sales Budget view"
{
    Caption = 'HISHLG Sales Budget view';
    DataClassification = CustomerContent;
    fields
    {
        field(1; "Job No."; Code[20])
        {
            Caption = 'Job No.';
            Editable = false;
            NotBlank = true;
            TableRelation = Job;
        }
        field(5; Type; Option)
        {
            CalcFormula = lookup("KVSPSA Job Budget Line".Type where("Job No." = field("Job No."),
                                                                   "Job Budget Name" = field("Job Budget Name"),
                                                                   "Version No." = field("Version No."),
                                                                   "PSP Line No." = field("PSP Line No."),
                                                                   "Line No." = field("Line No.")));
            Caption = 'Type';
            Editable = false;
            FieldClass = FlowField;
            OptionCaption = 'Resource,Item,Account (G/L),Group (Resource)';
            OptionMembers = Resource,Item,"Account (G/L)","Group (Resource)";
        }
        field(6; "No."; Code[20])
        {
            CalcFormula = lookup("KVSPSA Job Budget Line"."No." where("Job No." = field("Job No."),
                                                                    "Job Budget Name" = field("Job Budget Name"),
                                                                    "Version No." = field("Version No."),
                                                                    "PSP Line No." = field("PSP Line No."),
                                                                    "Line No." = field("Line No.")));
            Caption = 'No.';
            Editable = false;
            FieldClass = FlowField;
        }
        field(7; "Starting Date"; Date)
        {
            CalcFormula = lookup("KVSPSA Job Budget Line"."Starting Date" where("Job No." = field("Job No."),
                                                                              "Job Budget Name" = field("Job Budget Name"),
                                                                              "Version No." = field("Version No."),
                                                                              "PSP Line No." = field("PSP Line No."),
                                                                              "Line No." = field("Line No.")));
            Caption = 'Starting Date';
            Editable = false;
            FieldClass = FlowField;
        }
        field(8; Description; Text[100])
        {
            CalcFormula = lookup("KVSPSA Job Budget Line".Description where("Job No." = field("Job No."),
                                                                          "Job Budget Name" = field("Job Budget Name"),
                                                                          "Version No." = field("Version No."),
                                                                          "PSP Line No." = field("PSP Line No."),
                                                                          "Line No." = field("Line No.")));
            Caption = 'Description';
            Editable = false;
            FieldClass = FlowField;
        }
        field(10; "Direct Unit Cost (LCY)"; Decimal)
        {
            AutoFormatType = 2;
            CalcFormula = lookup("KVSPSA Job Budget Line"."Direct Unit Cost (LCY)" where("Job No." = field("Job No."),
                                                                                       "Job Budget Name" = field("Job Budget Name"),
                                                                                       "Version No." = field("Version No."),
                                                                                       "PSP Line No." = field("PSP Line No."),
                                                                                       "Line No." = field("Line No.")));
            Caption = 'Direct Unit Cost (LCY)';
            Editable = false;
            FieldClass = FlowField;
        }
        field(11; "Unit Cost (LCY)"; Decimal)
        {
            AutoFormatType = 2;
            CalcFormula = lookup("KVSPSA Job Budget Line"."Unit Cost (LCY)" where("Job No." = field("Job No."),
                                                                                "Job Budget Name" = field("Job Budget Name"),
                                                                                "Version No." = field("Version No."),
                                                                                "PSP Line No." = field("PSP Line No."),
                                                                                "Line No." = field("Line No.")));
            Caption = 'Unit Cost (LCY)';
            Editable = false;
            FieldClass = FlowField;
        }
        field(12; "Total Cost (LCY)"; Decimal)
        {
            AutoFormatType = 1;
            CalcFormula = sum("KVSPSA Job Budget Entry"."Total Cost (LCY)" where("Job No." = field("Job No."),
                                                                               "Job Budget Name" = field("Job Budget Name"),
                                                                               "Version No." = field("Version No."),
                                                                               "PSP Line No." = field("PSP Line No."),
                                                                               "Line No." = field("Line No."),
                                                                               Date = field("Date Filter"),
                                                                               "Sales Budget" = const(false)));
            Caption = 'Total Cost (LCY)';
            Editable = false;
            FieldClass = FlowField;
        }
        field(13; "Unit Price (LCY)"; Decimal)
        {
            AutoFormatType = 2;
            CalcFormula = lookup("KVSPSA Job Budget Line"."Unit Price (LCY)" where("Job No." = field("Job No."),
                                                                                 "Job Budget Name" = field("Job Budget Name"),
                                                                                 "Version No." = field("Version No."),
                                                                                 "PSP Line No." = field("PSP Line No."),
                                                                                 "Line No." = field("Line No.")));
            Caption = 'Unit Price (LCY)';
            Editable = false;
            FieldClass = FlowField;
        }
        field(22; "Date Filter"; Date)
        {
            Caption = 'Date Filter';
            FieldClass = FlowFilter;
        }
        field(27; "Job Budget Name"; Code[10])
        {
            Caption = 'Job Budget Name';
            Editable = false;
            TableRelation = "KVSPSA Job Budget Name";
        }
        field(28; "Version No."; Code[20])
        {
            Caption = 'Version No.';
            Editable = false;
        }
        field(29; "PSP Line No."; Integer)
        {
            Caption = 'PSP Line No.';
            Editable = false;
            TableRelation = "KVSPSAJobPSPLine"."Line No." where("Job No." = field("Job No."),
                                                                 "Job Budget Name" = field("Job Budget Name"),
                                                                 "Version No." = field("Version No."));
        }
        field(30; "Line No."; Integer)
        {
            Caption = 'Line No.';
            Editable = false;
            TableRelation = "KVSPSA Job Budget Line"."Line No." where("Job No." = field("Job No."),
                                                                    "Job Budget Name" = field("Job Budget Name"),
                                                                    "Version No." = field("Version No."),
                                                                    "PSP Line No." = field("PSP Line No."));
        }
        field(31; "Work Package Code"; Code[20])
        {
            CalcFormula = lookup("KVSPSA Job Budget Line"."Work Package Code" where("Job No." = field("Job No."),
                                                                                  "Job Budget Name" = field("Job Budget Name"),
                                                                                  "Version No." = field("Version No."),
                                                                                  "PSP Line No." = field("PSP Line No."),
                                                                                  "Line No." = field("Line No.")));
            Caption = 'Work Package Code';
            Editable = false;
            FieldClass = FlowField;
        }
        field(43; "Shortcut Dimension 1 Code"; Code[20])
        {
            CalcFormula = lookup("KVSPSA Job Budget Line"."Shortcut Dimension 1 Code" where("Job No." = field("Job No."),
                                                                                          "Job Budget Name" = field("Job Budget Name"),
                                                                                          "Version No." = field("Version No."),
                                                                                          "PSP Line No." = field("PSP Line No."),
                                                                                          "Line No." = field("Line No.")));
            Caption = 'Shortcut Dimension 1 Code';
            CaptionClass = '1,2,1';
            Editable = false;
            FieldClass = FlowField;
        }
        field(44; "Shortcut Dimension 2 Code"; Code[20])
        {
            CalcFormula = lookup("KVSPSA Job Budget Line"."Shortcut Dimension 2 Code" where("Job No." = field("Job No."),
                                                                                          "Job Budget Name" = field("Job Budget Name"),
                                                                                          "Version No." = field("Version No."),
                                                                                          "PSP Line No." = field("PSP Line No."),
                                                                                          "Line No." = field("Line No.")));
            Caption = 'Shortcut Dimension 2 Code';
            CaptionClass = '1,2,2';
            Editable = false;
            FieldClass = FlowField;
        }
        field(78; "Qty. in Requ.-Lines (Base)"; Decimal)
        {
            CalcFormula = sum("Requisition Line"."Net Quantity (Base)" where("KVSPSAJob No." = field("Job No."),
                                                                              "KVSPSAWork Package Code" = field("Work Package Code"),
                                                                              "KVSPSABudget Line No." = field("Line No.")));
            Caption = 'Qty. in Requ.-Lines (Base)';
            DecimalPlaces = 0 : 5;
            Editable = false;
            FieldClass = FlowField;
        }
        field(100; "Unit of Measure Code"; Code[10])
        {
            CalcFormula = lookup("KVSPSA Job Budget Line"."Unit of Measure Code" where("Job No." = field("Job No."),
                                                                                     "Job Budget Name" = field("Job Budget Name"),
                                                                                     "Version No." = field("Version No."),
                                                                                     "PSP Line No." = field("PSP Line No."),
                                                                                     "Line No." = field("Line No.")));
            Caption = 'Unit of Measure Code';
            Editable = false;
            FieldClass = FlowField;
        }
        field(110; "Invoicing Quantity (Base)"; Decimal)
        {
            CalcFormula = sum("KVSPSA Job Budget Entry"."Quantity (Base)" where("Job No." = field("Job No."),
                                                                              "Job Budget Name" = field("Job Budget Name"),
                                                                              "Version No." = field("Version No."),
                                                                              "PSP Line No." = field("PSP Line No."),
                                                                              "Line No." = field("Line No."),
                                                                              Date = field("Date Filter"),
                                                                              "Sales Budget" = const(true)));
            Caption = 'Invoicing Quantity (Base)';
            DecimalPlaces = 0 : 5;
            Editable = false;
            FieldClass = FlowField;
        }
        field(320; "Description 2"; Text[50])
        {
            CalcFormula = lookup("KVSPSA Job Budget Line"."Description 2" where("Job No." = field("Job No."),
                                                                              "Job Budget Name" = field("Job Budget Name"),
                                                                              "Version No." = field("Version No."),
                                                                              "PSP Line No." = field("PSP Line No."),
                                                                              "Line No." = field("Line No.")));
            Caption = 'Description 2';
            Editable = false;
            FieldClass = FlowField;
        }
        field(506; "Purchase By Vendor"; Code[20])
        {
            CalcFormula = lookup("KVSPSA Job Budget Line"."Purchase By Vendor" where("Job No." = field("Job No."),
                                                                                   "Job Budget Name" = field("Job Budget Name"),
                                                                                   "Version No." = field("Version No."),
                                                                                   "PSP Line No." = field("PSP Line No."),
                                                                                   "Line No." = field("Line No.")));
            Caption = 'Purchase By Vendor';
            Editable = false;
            FieldClass = FlowField;
        }
        field(605; "To-Do No."; Code[20])
        {
            CalcFormula = lookup("KVSPSA Job Budget Line"."To-Do No." where("Job No." = field("Job No."),
                                                                          "Job Budget Name" = field("Job Budget Name"),
                                                                          "Version No." = field("Version No."),
                                                                          "PSP Line No." = field("PSP Line No."),
                                                                          "Line No." = field("Line No.")));
            Caption = 'To-Do No.';
            Editable = false;
            FieldClass = FlowField;
        }
        field(614; "Estimated Amt to Compl. (LCY)"; Decimal)
        {
            BlankZero = true;
            CalcFormula = lookup("KVSPSA Job Budget Line"."Estimated Amt to Compl. (LCY)" where("Job No." = field("Job No."),
                                                                                              "Job Budget Name" = field("Job Budget Name"),
                                                                                              "Version No." = field("Version No."),
                                                                                              "PSP Line No." = field("PSP Line No."),
                                                                                              "Line No." = field("Line No.")));
            Caption = 'Estimated Amount to Compl. (LCY)';
            Description = 'gesch. Gesamtbetrag';
            Editable = false;
            FieldClass = FlowField;
        }
        field(1027; "Unit Price (ICY)"; Decimal)
        {
            AutoFormatType = 2;
            CalcFormula = lookup("KVSPSA Job Budget Line"."Unit Price (ICY)" where("Job No." = field("Job No."),
                                                                                 "Job Budget Name" = field("Job Budget Name"),
                                                                                 "Version No." = field("Version No."),
                                                                                 "PSP Line No." = field("PSP Line No."),
                                                                                 "Line No." = field("Line No.")));
            Caption = 'Unit Price';
            Description = 'Invoice Currency';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50010; "Vendor Item No."; Text[30])
        {
            CalcFormula = lookup("KVSPSA Job Budget Line"."HISVendor Item No." where("Job No." = field("Job No."),
                                                                                "Job Budget Name" = field("Job Budget Name"),
                                                                                "Version No." = field("Version No."),
                                                                                "PSP Line No." = field("PSP Line No."),
                                                                                "Line No." = field("Line No.")));
            Caption = 'Vendor Item No.';
            Description = 'HIS150.DAKO';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50700; "Purch. Quote No."; Code[20])
        {
            CalcFormula = max("Purchase Line"."Document No." where("KVSPSATo-Do No." = field("To-Do No."),
                                                                    "Document Type" = const(Quote),
                                                                    "Job No." = field("Job No."),
                                                                    "KVSPSAWork Package Code" = field("Work Package Code")));
            Caption = 'Purch. Quote No.';
            Description = 'EA-Nummer';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50701; "Requested Receipt Date"; Date)
        {
            CalcFormula = lookup("Purchase Header"."Requested Receipt Date" where("Document Type" = const(Quote),
                                                                                   "No." = field("Purch. Quote No.")));
            Caption = 'Requested Receipt Date';
            Description = 'Gewünschtes WE-Datum';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50702; "Ship-to Vendor Addr. Code"; Code[10])
        {
            CalcFormula = lookup("Purchase Header"."HISShip-to Vendor Address Code" where("Document Type" = const(Quote),
                                                                                        "No." = field("Purch. Quote No.")));
            Caption = 'Ship-to Vendor Addr. Code';
            Description = 'Lief-an Kreditoradresse';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50703; "Ship-to Customer Addr. Code"; Code[10])
        {
            CalcFormula = lookup("Purchase Header"."HISShip-toCustomerAddress Code" where("Document Type" = const(Quote), "No." = field("Purch. Quote No.")));
            Caption = 'Ship-to Customer Addr. Code';
            Description = 'Lief-an Debitoradresse';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50704; "Ship-to Job Address"; Code[10])
        {
            CalcFormula = lookup("Purchase Header"."Ship-to Code" where("Document Type" = const(Quote),
                                                                         "No." = field("Purch. Quote No.")));
            Caption = 'Ship-to Job Address';
            Description = 'Lief-an Adresse';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50705; "Lead Time"; DateFormula)
        {
            Caption = 'Lead Time';
            Description = 'Beschaffungszeit';
            Editable = false;
        }
        field(50706; "Delivery offer valid until"; Date)
        {
            Caption = 'Delivery offer valid until';
            Description = 'Lieferangebot gültig bis';
            Editable = false;
        }
        field(50710; "Purch. Order No."; Code[10])
        {
            CalcFormula = max("Purchase Line"."Document No." where("KVSPSATo-Do No." = field("To-Do No."),
                                                                    "Document Type" = const(Order),
                                                                    "Job No." = field("Job No."),
                                                                    "KVSPSAWork Package Code" = field("Work Package Code")));
            Caption = 'Purch. Order No.';
            Description = 'EB-Nummer';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50711; "Remain. Order Quantity (Base)"; Decimal)
        {
            CalcFormula = sum("Purchase Line"."Outstanding Quantity" where("Document Type" = const(Order),
                                                                            "Document No." = field("Purch. Order No."),
                                                                            "KVSPSATo-Do No." = field("To-Do No.")));
            Caption = 'Remain. Order Quantity (Base)';
            Description = 'Restmenge in Bestellung';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50712; "Vendor Order No."; Text[35])
        {
            CalcFormula = lookup("Purchase Header"."Vendor Order No." where("Document Type" = const(Order),
                                                                             "No." = field("Purch. Order No.")));
            Caption = 'Vendor Order No.';
            Description = 'Lieferanten AB-Nummer';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50713; "Promised Receipt Date"; Date)
        {
            CalcFormula = lookup("Purchase Header"."Promised Receipt Date" where("Document Type" = const(Order),
                                                                                  "No." = field("Purch. Order No.")));
            Caption = 'Promised Receipt Date';
            Description = 'Zugesagtes WE-Datum';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50720; "Purch. Invoice No."; Code[20])
        {
            CalcFormula = max("Purch. Inv. Line"."Document No." where("KVSPSATo-Do No." = field("To-Do No."),
                                                                       "Job No." = field("Job No."),
                                                                       "KVSPSAWork Package Code" = field("Work Package Code")));
            Caption = 'Purch. Invoice No.';
            Description = 'RG Nummer des Lieferanten';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50721; "Invoiced Quantity (Base)"; Decimal)
        {
            CalcFormula = sum("Purch. Inv. Line"."Quantity (Base)" where("Document No." = field("Purch. Invoice No."),
                                                                          "KVSPSATo-Do No." = field("To-Do No.")));
            Caption = 'Invoiced Quantity (Base)';
            Description = 'Verbrauch (Basis)';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50722; "Purchase Amount (LCY)"; Decimal)
        {
            CalcFormula = sum("Purch. Inv. Line".Amount where("Document No." = field("Purch. Invoice No."),
                                                               "KVSPSATo-Do No." = field("To-Do No.")));
            Caption = 'Purchase Amount (LCY)';
            Description = 'Verbr. Einstandsbetrag (MW)';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50723; "Sales Amount (LCY)"; Decimal)
        {
            CalcFormula = sum("KVSPSA Job Budget Entry"."Total Price (LCY)" where("Job No." = field("Job No."),
                                                                                "Job Budget Name" = field("Job Budget Name"),
                                                                                "Version No." = field("Version No."),
                                                                                "PSP Line No." = field("PSP Line No."),
                                                                                "Line No." = field("Line No."),
                                                                                Date = field("Date Filter"),
                                                                                "Sales Budget" = const(true)));
            Caption = 'Sales Amount (LCY)';
            Description = 'Verkaufsbetrag (MW)';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50730; "Receipt No."; Code[20])
        {
            CalcFormula = max("Purch. Rcpt. Line"."Document No." where("KVSPSATo-Do No." = field("To-Do No."),
                                                                        "Job No." = field("Job No."),
                                                                        "KVSPSAWork Package Code" = field("Work Package Code")));
            Caption = 'Receipt No.';
            Description = 'EL-Nr.';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50731; "Qty. Received"; Decimal)
        {
            CalcFormula = sum("Purch. Rcpt. Line"."Quantity (Base)" where("Document No." = field("Receipt No."),
                                                                           "KVSPSATo-Do No." = field("To-Do No.")));
            Caption = 'Qty. Received';
            Description = 'Menge geliefert (Basis)';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50732; "Serial No."; Text[50])
        {
            Caption = 'Serial No.';
            Description = 'gel. Seriennr.';
        }
        field(50733; "Receipt Date"; Date)
        {
            CalcFormula = lookup("Purch. Rcpt. Header"."Posting Date" where("No." = field("Receipt No.")));
            Caption = 'Receipt Date';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50740; "Sales Quote No."; Code[20])
        {
            CalcFormula = max("Sales Line"."Document No." where("Document Type" = const(Quote),
                                                                 "KVSPSAWork Package Code" = field("Work Package Code"),
                                                                 "Job No." = field("Job No.")));
            Caption = 'Sales Quote No.';
            Description = 'AN-Nummer Kunde';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50741; "Shipment Offer valid until"; Date)
        {
            Caption = 'Shipment Offer valid until';
            Description = 'Angebotsgültigkeit Kunde';
        }
        field(50742; "Lead Time Sales"; DateFormula)
        {
            Caption = 'Lead Time Sales';
            Description = 'Beschaffungszeit an Kunden';
        }
        field(50743; "Quote Printed after Mod."; Boolean)
        {
            Caption = 'Quote Printed after Mod.';
            Description = 'AN nach Änderung gedruckt';
        }
        field(50750; "Sales Order No."; Code[20])
        {
            CalcFormula = max("Sales Line"."Document No." where("Document Type" = const(Order),
                                                                 "Job No." = field("Job No."),
                                                                 "KVSPSAWork Package Code" = field("Work Package Code")));
            Caption = 'Sales Order No.';
            Description = 'AB Nummer Kunde';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50751; "HISCustomer Reference"; Text[50])
        {
            CalcFormula = lookup("KVSPSA Job Budget Line"."HISCustomer Reference" where("Job No." = field("Job No."),
                                                                                   "Job Budget Name" = field("Job Budget Name"),
                                                                                   "Version No." = field("Version No."),
                                                                                   "PSP Line No." = field("PSP Line No."),
                                                                                   "Line No." = field("Line No.")));
            Caption = 'Customer Reference';
            Description = 'Kundenreferenz';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50752; "Promised Shipment Date"; Date)
        {
            Caption = 'Promised Shipment Date';
            Description = 'zugesagtes WE-Datum VK';
            Editable = false;
        }
        field(50753; "Order Printed after Mod."; Boolean)
        {
            Caption = 'Order Printed after Mod.';
            Description = 'AB nach Änderung gedruckt';
        }
        field(50760; "Sales Invoice No."; Code[20])
        {
            CalcFormula = max("Sales Invoice Line"."Document No." where("Job No." = field("Job No."),
                                                                         "KVSPSAWork Package Code" = field("Work Package Code")));
            Caption = 'Sales Invoice No.';
            Description = 'Rechnungsnummer Kunde';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50761; "Open Balance"; Decimal)
        {
            Caption = 'Open Balance';
            Description = 'Offener Saldo';
            Editable = false;
        }
        field(50762; "Shipment Date"; Date)
        {
            CalcFormula = lookup("Sales Invoice Header"."Shipment Date" where("No." = field("Sales Invoice No.")));
            Caption = 'Shipment Date';
            Description = 'Lieferdatum (RG)';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50770; "Sales Shipment No."; Code[20])
        {
            CalcFormula = max("Sales Shipment Line"."Document No." where("Job No." = field("Job No."),
                                                                          "KVSPSAWork Package Code" = field("Work Package Code")));
            Caption = 'Sales Shipment No.';
            Description = 'Lieferscheinnr.';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50771; "No. Printed Sales Shpt."; Integer)
        {
            CalcFormula = lookup("Sales Shipment Header"."No. Printed" where("No." = field("Sales Shipment No.")));
            Caption = 'No. Printed Sales Shpt.';
            Description = 'Lieferschein gedruckt';
            Editable = false;
            FieldClass = FlowField;
        }
    }

    keys
    {
        key(Key1; "Job No.", "Job Budget Name", "Version No.", "PSP Line No.", "Line No.")
        {
            Clustered = true;
        }
    }

    procedure CalcProgressStatus(): Text[50]
    var
        CustLEntry: Record "Cust. Ledger Entry";
        PurchaseHeader: Record "Purchase Header";
        SalesHeader: Record "Sales Header";
        SalesInvHeader: Record "Sales Invoice Header";
        txtStatus0: Label 'Planning';
        txtStatus1: Label 'Purchase Quote sent';
        txtStatus2: Label 'Sales Quote sent';
        txtStatus3: Label 'Sales Order';
        txtStatus4: Label 'Purchase Order';
        txtStatus5: Label 'Sales Order sent';
        txtStatus6: Label 'Shipped';
        txtStatus7: Label 'Invoiced';
        txtStatus8: Label 'Payed';
    begin
        CalcFields("Purch. Quote No.", "Purch. Order No.", "Purch. Invoice No.", "Sales Quote No.", "Sales Order No.", "Sales Shipment No.", "Sales Invoice No.");
        if "Sales Invoice No." <> '' then begin
            SalesInvHeader.Get("Sales Invoice No.");
            CustLEntry.SetRange("Document No.", SalesInvHeader."No.");
            CustLEntry.SetRange("Posting Date", SalesInvHeader."Posting Date");
            if not CustLEntry.FindFirst() then
                exit('Fehler Debitorposten');
            if CustLEntry.Open then
                exit(txtStatus7);
            exit(txtStatus8);
        end;

        if "Sales Shipment No." <> '' then
            exit(txtStatus6);

        if ("Sales Order No." <> '') then begin
            SalesHeader.Get(SalesHeader."Document Type"::Order, "Sales Order No.");
            if SalesHeader."No. Printed" <> 0 then
                exit(txtStatus5);
            if "Purch. Order No." <> '' then begin
                PurchaseHeader.Get(PurchaseHeader."Document Type"::Order, "Purch. Order No.");
                if PurchaseHeader."No. Printed" <> 0 then
                    exit(txtStatus4);
                exit(txtStatus3);
            end;
        end;

        if "Purch. Order No." <> '' then begin
            PurchaseHeader.Get(PurchaseHeader."Document Type"::Order, "Purch. Order No.");
            if PurchaseHeader."No. Printed" <> 0 then
                exit(txtStatus4);
        end;

        if "Sales Quote No." <> '' then begin
            SalesHeader.Get(SalesHeader."Document Type"::Quote, "Sales Quote No.");
            if SalesHeader."No. Printed" <> 0 then
                exit(txtStatus2);
        end;

        if "Purch. Quote No." <> '' then begin
            PurchaseHeader.Get(PurchaseHeader."Document Type"::Quote, "Purch. Quote No.");
            if PurchaseHeader."No. Printed" <> 0 then
                exit(txtStatus1);
        end;
        exit(txtStatus0);
    end;
}
