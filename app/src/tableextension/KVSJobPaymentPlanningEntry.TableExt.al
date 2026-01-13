tableextension 50040 HISKVSJobPaymentPlanningEntry extends KVSPSAJobPaymentPlanningEntry
{
    fields
    {
        modify("Work Package Code")
        {
            trigger OnAfterValidate()
            begin
                HISSetCustRefForJobPlanEntry(Rec);
            end;
        }
        modify("Source Work Package Code")
        {
            trigger OnAfterValidate()
            begin
                HISSetCustRefForJobPlanEntry(Rec);
            end;
        }
        modify("Milestone Passed")
        {
            trigger OnAfterValidate()
            begin
                if Rec."Milestone Passed" then begin
                    Rec."HISMilestone Date" := Today;
#pragma warning disable AA0139        
                    Rec."HISMilestone UserID" := UserId;
#pragma warning restore AA0139                    
                end
            end;
        }
        field(50000; "HISG/L Account No."; Code[20])
        {
            Caption = 'G/L Account No.';
            DataClassification = CustomerContent;
            TableRelation = "G/L Account" where("Direct Posting" = const(true));
            ObsoleteState = Pending;
            ObsoleteReason = 'Use "Invoice Type" and "No. of Invoice" instead.';
            ObsoleteTag = '20250627';
        }
        field(50001; "HISPosting Date"; Date)
        {
            CalcFormula = lookup("Sales Invoice Header"."Posting Date" where("No." = field("Invoice No.")));
            Caption = 'Sales Inv. Posting Date';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50003; "HISCustomer Reference No."; Code[30])
        {
            Caption = 'Customer Reference No.';
            DataClassification = CustomerContent;
            Description = 'HIS126.DAKO';
            TableRelation = "HISCustomer Reference"."Customer Reference No." where("Job No." = field("Job No."), Treated = const(false));
            ValidateTableRelation = false;

            trigger OnLookup()
            var
                CustomerReference: Record "HISCustomer Reference";
                Job: Record Job;
                CustomerReferences: Page "HISCustomer References";
            begin
                Job.Get(Rec."Job No.");
                CustomerReference.SetRange("Job No.", Rec."Job No.");
                CustomerReference.SetRange(Treated, false);
                CustomerReferences.LookupMode(true);

                CustomerReferences.SetRecord(CustomerReference);
                CustomerReferences.SetTableView(CustomerReference);
                if CustomerReferences.RunModal() = Action::LookupOK then begin
                    CustomerReferences.GetRecord(CustomerReference);
                    "HISCustomer Reference No." := CustomerReference."Customer Reference No.";
                    Validate("Sell-to Customer No.", CustomerReference."Customer No.");
                    Validate("Bill-to Customer No.", CustomerReference."Customer No.");
                end;
            end;
        }
        field(50004; "HISRemaining Amount"; Decimal)
        {
            CalcFormula = sum("Detailed Cust. Ledg. Entry"."KVSADVNet Amount (LCY)" where("Document Type" = const(Invoice),
                                                                                     "Document No." = field("Invoice No."),
                                                                                     "KVSADVAdvance Chain No." = Const(0)));
            Caption = 'Remaining Amount (net) Sales';
            Editable = false;
            FieldClass = FlowField;
        }

        field(50005; "HISCredit Memo No."; Code[20])
        {
            Caption = 'Credit Memo No.';
            DataClassification = CustomerContent;
            Editable = false;
            TableRelation = "Sales Cr.Memo Header";
        }
        field(50006; "HISPurch. Inv. Posting Date"; Date)
        {
            CalcFormula = lookup("Purch. Inv. Header"."Posting Date" where("No." = field("Invoice No.")));
            Caption = 'Purch. Inv. Posting Date';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50007; "HISPurchase Remaining Amount"; Decimal)
        {
            CalcFormula = sum("Detailed Vendor Ledg. Entry"."KVSADVNet Amount (LCY)" where("Document Type" = const(Invoice),
                                                                                      "Document No." = field("Invoice No."),
                                                                                      "KVSADVAdvance Chain No." = Const(0)));
            Caption = 'Remaining Amunt (net) Purch.';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50010; "HISMilestone Date"; Date)
        {
            Caption = 'Milestone Date';
            DataClassification = CustomerContent;
        }
        field(50011; "HISMilestone UserID"; Code[50])
        {
            Caption = 'Milestone User ID';
            DataClassification = EndUserIdentifiableInformation;
            TableRelation = User."User Name";
            ValidateTableRelation = false;
            Editable = false;
        }
        field(50020; "HISGuarantee Statement No."; Code[20])
        {
            Caption = 'Guarantee Statement No.';
            DataClassification = CustomerContent;
            TableRelation = "HISGuarantee Statement"
               where(
                    Type = const(HISPartnerType::Customer),
                    "Cust. Vend. No." = field("Bill-to Customer No."),
                   "Job No." = field("Job No."));
        }
        field(50021; "HISGuarantee Statement Status"; Enum HISGuaranteeStatementStatus)
        {
            CalcFormula = lookup("HISGuarantee Statement".Status where("No." = field("HISGuarantee Statement No.")));
            Caption = 'Guarantee Statement Status';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50022; "HISDescription 2"; Text[100])
        {
            Caption = 'Description 2';
            DataClassification = CustomerContent;
        }
        // Liefer- und Leistungsdatum
        field(50023; "HISDate of Invoice"; Date)
        {
            Caption = 'Efficiency Date';
            DataClassification = CustomerContent;
        }
        field(50024; HISJobDescription; Text[100])
        {
            caption = 'Job Description';
            CalcFormula = lookup("Job".Description where("No." = field("Job No.")));
            FieldClass = FlowField;
            Editable = false;
        }
        field(50025; HISJobType; Code[10])
        {
            Caption = 'Job Type';
            CalcFormula = lookup(Job."KVSPSAJob Type" where("No." = field("Job No.")));
            FieldClass = FlowField;
            Editable = false;
        }
    }

    trigger OnModify()
    begin
        if (Rec.Description = '') or (Rec."HISCustomer Reference No." = '') and (Rec."Work Package Code" <> '') then
            HISSetCustRefForJobPlanEntry(Rec);
    end;

    local procedure HISSetCustRefForJobPlanEntry(var JobPlanEntry: Record KVSPSAJobPaymentPlanningEntry)
    var
        KVSPSAJobPSPLine: Record KVSPSAJobPSPLine;
    begin
        KVSPSAJobPSPLine.Reset();
        KVSPSAJobPSPLine.SetRange("Job No.", JobPlanEntry."Job No.");
        KVSPSAJobPSPLine.SetRange(Active, true);
        KVSPSAJobPSPLine.SetRange(Type, KVSPSAJobPSPLine.Type::"Work Package");
        KVSPSAJobPSPLine.SetRange("No.", JobPlanEntry."Work Package Code");
        KVSPSAJobPSPLine.SetRange("Phase Code", JobPlanEntry."Phase Code"); // Phase, task, step added - Work package alone may not be unique enough
        KVSPSAJobPSPLine.SetRange("Task Code", JobPlanEntry."Task Code");
        KVSPSAJobPSPLine.SetRange("Step Code", JobPlanEntry."Step Code");
        if KVSPSAJobPSPLine.FindFirst() then begin
            JobPlanEntry."HISCustomer Reference No." := KVSPSAJobPSPLine."HISCustomer Reference";
            JobPlanEntry.Description := KVSPSAJobPSPLine.Description;
            JobPlanEntry."HISDescription 2" := KVSPSAJobPSPLine."Description 2";
        end else begin
            KVSPSAJobPSPLine.SetRange("Phase Code"); // Phase, task, step added - Work package alone may not be unique enough
            KVSPSAJobPSPLine.SetRange("Task Code");
            KVSPSAJobPSPLine.SetRange("Step Code");
            if KVSPSAJobPSPLine.FindFirst() then begin
                JobPlanEntry."HISCustomer Reference No." := KVSPSAJobPSPLine."HISCustomer Reference";
                JobPlanEntry.Description := KVSPSAJobPSPLine.Description;
                JobPlanEntry."HISDescription 2" := KVSPSAJobPSPLine."Description 2";
            end;
        end;
    end;

    procedure HISFromJobPlanningEntryToJobPlanningEntry(FromJobPlanningEntry: Record KVSPSAJobPaymentPlanningEntry; WithValidation: Boolean)
    begin
        if WithValidation then begin
            Rec.Validate("Job No.", FromJobPlanningEntry."Job No.");
            Rec.Validate("Work Package Code", FromJobPlanningEntry."Work Package Code");
            Rec.Validate("Phase Code", FromJobPlanningEntry."Phase Code");
            Rec.Validate("Task Code", FromJobPlanningEntry."Task Code");
            Rec.Validate("Step Code", FromJobPlanningEntry."Step Code");
        end else begin
            Rec."Job No." := FromJobPlanningEntry."Job No.";
            Rec."Work Package Code" := FromJobPlanningEntry."Work Package Code";
            Rec."Phase Code" := FromJobPlanningEntry."Phase Code";
            Rec."Task Code" := FromJobPlanningEntry."Task Code";
            Rec."Step Code" := FromJobPlanningEntry."Step Code";
        end;
    end;
}
