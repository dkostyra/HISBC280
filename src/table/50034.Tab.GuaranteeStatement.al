table 50034 "HISGuarantee Statement"
{
    // ---------------------------------------------------------------
    // KUMAVISION AG  KVS
    // ---------------------------------------------------------------
    // No. Update  Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001         2022-02-28  HHX24   1596_03     Field 201 DC Description added

    Caption = 'Guarantee Statement';
    DrillDownPageID = "HISGuarantee Statement List";
    LookupPageID = "HISGuarantee Statement List";

    fields
    {
        field(1; "No."; Code[20])
        {
            Caption = 'No.';
        }
        field(2; "Job No."; Code[20])
        {
            Caption = 'Job No.';
            TableRelation = Job."No.";

            trigger OnValidate()
            var
                rJob: Record Job;
            begin
                if rJob.Get("Job No.") then
                    Validate("Cust. Vend. No.", rJob."Sell-to Customer No.");
            end;
        }
        field(3; "Cust. Vend. No."; Code[20])
        {
            Caption = 'Cust./Vend. No.';
            TableRelation = IF (Type = CONST(Customer)) Customer."No."
            ELSE
            IF (Type = CONST(Vendor)) Vendor."No.";

            trigger OnValidate()
            var
                rCust: Record Customer;
                rVend: Record Vendor;
            begin
                if "Cust. Vend. No." = '' then
                    "Cust. Vend. Name" := ''
                else begin
                    if Type = Type::Customer then begin
                        rCust.Get("Cust. Vend. No.");
                        "Cust. Vend. Name" := rCust.Name;
                    end else begin
                        rVend.Get("Cust. Vend. No.");
                        "Cust. Vend. Name" := rVend.Name;
                    end;
                end;
            end;
        }
        field(4; "Guarantee Number"; Text[80])
        {
            Caption = 'Guarantee Number';
        }
        field(5; Guarantor; Code[20])
        {
            Caption = 'Guarantor';
            TableRelation = HISGuarantor."No.";
        }
        field(6; "Guarantee Type"; Code[20])
        {
            Caption = 'Guarantee Type';
            TableRelation = "HISGuarantee Type".Code;
        }
        field(7; "Order Value"; Decimal)
        {
            Caption = 'Order Value';

            trigger OnValidate()
            begin
                CalcPercentofOrderValue;
            end;
        }
        field(8; "Guarantee Value"; Decimal)
        {
            Caption = 'Guarantee Value';

            trigger OnValidate()
            begin
                CalcPercentofOrderValue;
            end;
        }
        field(9; "Percent of Order Value"; Decimal)
        {
            Caption = 'Percent of Order Value';

            trigger OnValidate()
            begin
                if "Order Value" <> 0 then
                    "Guarantee Value" := ("Order Value" / 100) * "Percent of Order Value"
                else
                    "Guarantee Value" := 0;
            end;
        }
        field(10; "Begin Date"; Date)
        {
            Caption = 'Begin Date';
        }
        field(11; "Duration"; DateFormula)
        {
            Caption = 'Duration';

            trigger OnValidate()
            begin
                "Ending Date" := CalcDate(Duration, "Begin Date");
            end;
        }
        field(12; "Ending Date"; Date)
        {
            Caption = 'Ending Date';
        }
        field(13; Limited; Boolean)
        {
            Caption = 'Limited';
        }
        field(14; "Use attached Text"; Boolean)
        {
            Caption = 'Use attached Text';
        }
        field(15; "Sample Text of the Insurer"; Boolean)
        {
            Caption = 'Sample Text of the Insurer';
        }
        field(16; "Without Deposit"; Boolean)
        {
            Caption = 'Without Deposit';
        }
        field(17; "On first request"; Boolean)
        {
            Caption = 'On first request';
        }
        field(18; "without a reduction clause"; Boolean)
        {
            Caption = 'without a reduction clause';
        }
        field(20; "Cust. Vend. Name"; Text[50])
        {
            Caption = 'Cust./Vend. Name';
            Editable = false;
        }
        field(30; Status; Option)
        {
            Caption = 'Status';
            OptionCaption = ' ,not yet applied,requested,in the house (charged),Sent via courier,at the customer (charged),reclaimed,returned (discharged),expired';
            OptionMembers = " ","not yet applied",requested,"in the house (charged)","Sent via courier","at the customer (charged)",reclaimed,"returned (discharged)",expired;

            trigger OnValidate()
            begin
                if Status <> xRec.Status then begin
                    "Status changed at" := Today;
                    "Status changed by" := UserId;
                end;
            end;
        }
        field(31; "Courier Tracking Number"; Text[50])
        {
            Caption = 'Courier Tracking Number';
        }
        field(40; Type; Option)
        {
            Caption = 'Type';
            OptionCaption = 'Customer,Vendor';
            OptionMembers = Customer,Vendor;

            trigger OnValidate()
            begin
                if Type <> xRec.Type then begin
                    "Cust. Vend. No." := '';
                    "Cust. Vend. Name" := '';
                    if Type = Type::Customer then
                        Status := 1
                    else
                        Status := 0;
                end;
            end;
        }
        field(50; "Order No."; Code[20])
        {
            Caption = 'Order No.';
            TableRelation = "Purchase Header"."No." WHERE("Document Type" = CONST(Order));
        }
        field(55; "Work Package Code"; Code[20])
        {
            Caption = 'Work Package Code';
            TableRelation = "KVSPSAWork Package".Code;
        }
        field(56; "To-Do No."; Code[10])
        {
            Caption = 'To-Do No.';
            TableRelation = "KVSPSA Job Budget Line"."To-Do No." WHERE("Job No." = FIELD("Job No."),
                                                                     "Work Package Code" = FIELD("Work Package Code"));
            //This property is currently not supported
            //TestTableRelation = false;
            ValidateTableRelation = false;
        }
        field(60; Consumption; Decimal)
        {
            CalcFormula = Sum("Purch. Inv. Line".Amount WHERE("Job No." = FIELD("Job No."),
                                                               "KVSPSAWork Package Code" = FIELD("Work Package Code"),
                                                               "KVSPSATo-Do No." = FIELD("To-Do No.")));
            Caption = 'Consumption';
            Editable = false;
            FieldClass = FlowField;
        }
        field(70; "Correspondence Type"; Option)
        {
            Caption = 'Correspondence Type';
            OptionCaption = 'digital,paper';
            OptionMembers = digital,paper;
        }
        field(90; "Guarantor Name"; Text[50])
        {
            CalcFormula = Lookup(HISGuarantor.Name WHERE("No." = FIELD(Guarantor)));
            Caption = 'Guarantor Name';
            Editable = false;
            FieldClass = FlowField;
        }
        field(100; "Status changed at"; Date)
        {
            Caption = 'Status changed at';
            Editable = false;
        }
        field(101; "Status changed by"; Code[50])
        {
            Caption = 'Status changed by';
            DataClassification = EndUserIdentifiableInformation;
            Editable = false;
            TableRelation = User."User Name";
            //This property is currently not supported
            //TestTableRelation = false;
            ValidateTableRelation = false;
        }
        field(200; "No. Series"; Code[20])
        {
            Caption = 'No. Series';
        }
        field(201; "DC Description"; Text[50])
        {
            Caption = 'DC Description';
        }
    }

    keys
    {
        key(Key1; "No.")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
        fieldgroup(DropDown; "No.", "Job No.", "Guarantee Number", Status)
        {
        }
    }

    trigger OnInsert()
    begin
        if "No." = '' then begin
            GLSetup.Get;
            GLSetup.TestField("HISGuarantee Statement Nos.");
            NoSeriesMgt.InitSeries(GLSetup."HISGuarantee Statement Nos.", xRec."No. Series", 0D, "No.", "No. Series");
        end;
    end;

    var
        NoSeriesMgt: Codeunit NoSeriesManagement;
        GLSetup: Record "General Ledger Setup";

    internal procedure AssistEdit(OldGStatement: Record "HISGuarantee Statement"): Boolean
    var
        GStatement: Record "HISGuarantee Statement";
    begin
        with GStatement do begin
            GStatement := Rec;
            GLSetup.Get;
            GLSetup.TestField("HISGuarantee Statement Nos.");
            if NoSeriesMgt.SelectSeries(GLSetup."HISGuarantee Statement Nos.", OldGStatement."No. Series", "No. Series") then begin
                GLSetup.Get;
                GLSetup.TestField("HISGuarantee Statement Nos.");
                NoSeriesMgt.SetSeries("No.");
                Rec := GStatement;
                exit(true);
            end;
        end;
    end;

    local procedure CalcPercentofOrderValue()
    begin
        if ("Guarantee Value" <> 0) and ("Order Value" <> 0) then
            "Percent of Order Value" := (1 / ("Order Value" / "Guarantee Value")) * 100;
    end;
}

