tableextension 50000 HISExtAdvancePlanningEntry extends "KVSADVAdvance Planning Entry"
{
    fields
    {
        modify("KVSPSAADVMilestone passed")
        {
            trigger OnAfterValidate()
            begin
                if Rec."KVSPSAADVMilestone passed" then begin
                    Rec."HISMilestone Date" := Today;
                    Rec."HISMilestone UserID" := UserId;
                end
            end;
        }
        field(50000; "HISG/L Account No."; Code[20])
        {
            Caption = 'G/L Account No.';
            DataClassification = CustomerContent;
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
                end;
            end;
        }
        field(50004; "HISRemaining Amount"; Decimal)
        {
            CalcFormula = Sum("Detailed Cust. Ledg. Entry"."KVSADVNet Amount (LCY)" WHERE("Document Type" = CONST(Invoice),
                                                                                     "Document No." = FIELD("Advance Invoice No."),
                                                                                    "KVSADVAdvance Chain No." = FIELD("Advance Chain Entry No.")));
            Caption = 'Remaining Amount (net) Sales';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50005; "HISAdvance Credit Memo No."; Code[20])
        {
            Caption = 'Advance Credit Memo No.';
            DataClassification = CustomerContent;
            Editable = false;
            TableRelation = "Sales Cr.Memo Header";
        }
        field(50006; "HISPurch. Inv. Posting Date"; Date)
        {
            CalcFormula = lookup("Purch. Inv. Header"."Posting Date" where("No." = field("Advance Invoice No.")));
            Caption = 'Purch. Inv. Posting Date';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50007; "HISPurchase Remaining Amount"; Decimal)
        {
            Caption = 'Remaining Amunt (net) Purch.';
            Editable = false;
            FieldClass = FlowField;
            CalcFormula = Sum("Detailed Vendor Ledg. Entry"."KVSADVNet Amount (LCY)" WHERE("Document Type" = CONST(Invoice),
                                                                                      "Document No." = FIELD("Advance Invoice No."),
                                                                                      "KVSADVAdvance Chain No." = FIELD("Advance Chain Entry No.")));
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
        }
        field(50020; "HISGuarantee Statement No."; Code[20])
        {
            Caption = 'Guarantee Statement No.';
            DataClassification = CustomerContent;

            TableRelation = if ("Source Account Type" = CONST(Customer)) "HISGuarantee Statement"
                WHERE(
                    Type = CONST(HISPartnerType::Customer),
                    "Cust. Vend. No." = FIELD("Source Account No."),
                    "Job No." = FIELD("Job No."))
            ELSE
            if ("Source Account Type" = CONST(Vendor)) "HISGuarantee Statement"
                    WHERE(
                        Type = CONST(HISPartnerType::Vendor),
                        "Cust. Vend. No." = FIELD("Source Account No."),
                        "Job No." = FIELD("Job No."));

        }
        field(50021; "HISGuarantee Statement Status"; Enum HISGuaranteeStatementStatus)
        {
            CalcFormula = lookup("HISGuarantee Statement".Status where("No." = field("HISGuarantee Statement No.")));
            Caption = 'Guarantee Statement Status';
            Editable = false;
            FieldClass = FlowField;
        }
    }

    // TODO KUMA AZ: Source relation is moved to fields "Source Account No." etc. in the adv. planning entry
    // Function was called in Codeunit 5026220 Get Activity Management: PROCEDURE GetActForAdvancePlanEntrySource to transfer values from PSPLine to AdvPlanEntry   
    /*
    PROCEDURE GetActForAdvancePlanEntrySource@5025878(VAR AdvancePlanningEntryVar@5025851 : Record 67420);
    VAR
      DummyCodeLoc@5025852 : Code[20];
      DummyOptionLoc@5025853 : '0,1';
      DummyIntLoc@5025854 : Integer;
      DummyTextLoc@5025850 : Text[50];
      PSPLine@50000 : Record 5026264;
    BEGIN
      WITH AdvancePlanningEntryVar DO BEGIN
        GetActivity(
          "Job No.",DummyCodeLoc,"Source Work Package Code","Source Phase Code","Source Task Code","Source Step Code",
          DummyTextLoc,DummyOptionLoc,DummyOptionLoc,DummyCodeLoc,DummyIntLoc,DummyCodeLoc,5);  // 5= PaymentPlan
        IF "Work Package Code" = '' THEN BEGIN
          "Work Package Code" := "Source Work Package Code";
          "Phase Code" := "Source Phase Code";
          "Task Code" := "Source Task Code";
          "Step Code" := "Source Step Code";
        END;
        "Source Subtype" := "Source Subtype"::"PSP-Line";
        VALIDATE("Percent of Amount");
        // HIS127.DAKO++
        SetCustRefforAdvPlanEntry(AdvancePlanningEntryVar,Job);
        // HIS127.DAKO--
      END;
    END;
    */
    local procedure SetCustRefForAdvPlanEntry(var AdvPlanEntry: Record "KVSADVAdvance Planning Entry"; Job: Record Job);
    VAR
        KVSPSAJobPSPLine: Record KVSPSAJobPSPLine;
    BEGIN
        KVSPSAJobPSPLine.Reset();
        KVSPSAJobPSPLine.SetRange("Job No.", AdvPlanEntry."Job No.");
        KVSPSAJobPSPLine.SetRange(Active, true);
        KVSPSAJobPSPLine.SetRange(Type, KVSPSAJobPSPLine.Type::"Work Package");
        //KVSPSAJobPSPLine.SetRange("No.", AdvPlanEntry."Source Work Package Code");
        //KVSPSAJobPSPLine.SetRange("Phase Code", AdvPlanEntry."Source Phase Code"); // Phase, task, step added - Work package alone may not be unique enough
        //KVSPSAJobPSPLine.SetRange("Task Code", AdvPlanEntry."Source Task Code");
        //KVSPSAJobPSPLine.SetRange("Step Code", AdvPlanEntry."Source Step Code");
        if KVSPSAJobPSPLine.FindFirst() then begin
            AdvPlanEntry."HISCustomer Reference No." := KVSPSAJobPSPLine."HISCustomer Reference";
            AdvPlanEntry.Description := KVSPSAJobPSPLine.Description;
            AdvPlanEntry."Description 2" := KVSPSAJobPSPLine."Description 2";
        end else begin
            KVSPSAJobPSPLine.SetRange("Phase Code"); // Phase, task, step added - Work package alone may not be unique enough
            KVSPSAJobPSPLine.SetRange("Task Code");
            KVSPSAJobPSPLine.SetRange("Step Code");
            if KVSPSAJobPSPLine.FindFirst() then begin
                AdvPlanEntry."HISCustomer Reference No." := KVSPSAJobPSPLine."HISCustomer Reference";
                AdvPlanEntry.Description := KVSPSAJobPSPLine.Description;
                AdvPlanEntry."Description 2" := KVSPSAJobPSPLine."Description 2";
            end;
        end;
    end;
}
