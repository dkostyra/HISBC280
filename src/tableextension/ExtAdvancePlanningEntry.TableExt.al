tableextension 67420 HISExtAdvancePlanningEntry extends "KVSADVAdvance Planning Entry"
{
    fields
    {
        field(50000; "HISG/L Account No."; Code[20])
        {
            Caption = 'G/L Account No.';
            DataClassification = CustomerContent;
            Description = 'HIS126.DAKO';
            TableRelation = "G/L Account" where("Direct Posting" = const(true));

            trigger OnValidate()
            var
                C_HIS_GLAccNotForPlanningTypeAdvanceErr: Label 'You can''t use G/L Account No. for Planing Type Advance Invoice.';
            begin

                if ("HISG/L Account No." <> '') and
                   ("Planing Type" = "Planing Type"::Advance)
                then
                    Error(C_HIS_GLAccNotForPlanningTypeAdvanceErr);

            end;
        }
        field(50001; "HISPosting Date"; Date)
        {
            CalcFormula = lookup("Sales Invoice Header"."Posting Date" where("No." = field("Advance Invoice No.")));
            Caption = 'Sales Inv. Posting Date';
            Description = 'HIS126.DAKO';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50003; "HISCustomer Reference No."; Code[30])
        {
            Caption = 'Customer Reference No.';
            DataClassification = CustomerContent;
            Description = 'HIS126.DAKO';
            TableRelation = "HISCustomer Reference"."Customer Reference No." WHERE("Job No." = FIELD("Job No."), Treated = CONST(false));
            ValidateTableRelation = false;

            trigger OnLookup()
            var
                rCustRef: Record "HISCustomer Reference";
                rJob: Record Job;
                fCustRef: Page "HISCustomer References";
            begin
                rJob.Get("Job No.");
                rCustRef.SetRange("Job No.", "Job No.");
                rCustRef.SetRange(Treated, false);
                fCustRef.LookupMode(true);

                fCustRef.SetRecord(rCustRef);
                fCustRef.SetTableView(rCustRef);
                if fCustRef.RunModal() = Action::LookupOK then begin
                    fCustRef.GetRecord(rCustRef);
                    "HISCustomer Reference No." := rCustRef."Customer Reference No.";
                end;
            end;
        }
        field(50004; "HISRemaining Amount"; Decimal)
        {
            CalcFormula = Sum("Detailed Cust. Ledg. Entry"."KVSADVNet Amount (LCY)" WHERE("Document Type" = CONST(Invoice),
                                                                                     "Document No." = FIELD("Advance Invoice No."),
                                                                                    "KVSADVAdvance Chain No." = FIELD("Advance Chain Entry No.")));
            Caption = 'Remaining Amunt (net) Sales';
            Description = 'HIS146.DAKO';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50005; "HISAdvance Credit Memo No."; Code[20])
        {
            Caption = 'Advance Credit Memo No.';
            DataClassification = CustomerContent;
            Description = 'HIS.DAKO';
            Editable = false;
            TableRelation = "Sales Cr.Memo Header";
        }
        field(50006; "HISPurch. Inv. Posting Date"; Date)
        {
            CalcFormula = lookup("Purch. Inv. Header"."Posting Date" where("No." = field("Advance Invoice No.")));
            Caption = 'Purch. Inv. Posting Date';
            Description = 'HIS.DAKO';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50007; "HISPurchase Remaining Amount"; Decimal)
        {
            Caption = 'Remaining Amunt (net) Purch.';
            Description = 'HIS.DAKO';
            Editable = false;
            FieldClass = FlowField;
            CalcFormula = Sum("Detailed Vendor Ledg. Entry"."KVSADVNet Amount (LCY)" WHERE("Document Type" = CONST(Invoice),
                                                                                      "Document No." = FIELD("Advance Invoice No."),
                                                                                      "KVSADVAdvance Chain No." = FIELD("Advance Chain Entry No.")));
        }
        field(50010; "HISMilestone Date"; Date)
        {
            Caption = 'Mailestone Date';
            DataClassification = CustomerContent;
            Description = 'HIS126.DAKO';
        }
        field(50011; "HISMilestone UserID"; Code[50])
        {
            Caption = 'Milestone User ID';
            DataClassification = EndUserIdentifiableInformation;
            Description = 'HIS126.DAKO';
            TableRelation = User."User Name";
            ValidateTableRelation = false;
        }
        field(50020; "HISGuarantee Statement No."; Code[20])
        {
            Caption = 'Guarantee Statement No.';
            DataClassification = CustomerContent;
            Description = 'HIS317.DAKO';

            TableRelation = IF ("Source Account Type" = CONST(Customer)) "HISGuarantee Statement"
                WHERE(
                    Type = CONST(Customer),
                    "Cust. Vend. No." = FIELD("Source Account No."),
                    "Job No." = FIELD("Job No."))
            ELSE
            IF ("Source Account Type" = CONST(Vendor)) "HISGuarantee Statement" WHERE(Type = CONST(Vendor),
                                        "Cust. Vend. No." = FIELD("Source Account No."),
                                        "Job No." = FIELD("Job No."));

        }
        field(50021; "HISGuarantee Statement Status"; Option)
        {
            CalcFormula = lookup("HISGuarantee Statement".Status where("No." = field("HISGuarantee Statement No.")));
            Caption = 'Guarantee Statement Status';
            Description = 'HIS317.DAKO';
            Editable = false;
            FieldClass = FlowField;
            OptionCaption = ' ,not yet applied,requested,in the house (charged),Sent via courier,at the customer (charged),reclaimed,returned (discharged),expired';
            OptionMembers = " ","not yet applied",requested,"in the house (charged)","Sent via courier","at the customer (charged)",reclaimed,"returned (discharged)",expired;
        }
        field(90000; "HISJob No. Filter"; Code[20])
        {
            CalcFormula = lookup("KVSADVAdvance Planning Entry"."Job No." where("Job No." = field("Job No.")));
            Caption = 'Job No. Filter';
            Description = 'KVS001.stw';
            Editable = false;
            FieldClass = FlowField;
        }
    }
}
