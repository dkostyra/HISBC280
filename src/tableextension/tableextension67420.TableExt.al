tableextension 67420 "HISExtAdvancePlanningEntry" extends "KVSADVAdvance Planning Entry"
{
    fields
    {
        field(50000; "G/L Account No."; Code[20])
        {
            Caption = 'G/L Account No.';
            DataClassification = ToBeClassified;
            Description = 'HIS126.DAKO';
            TableRelation = "G/L Account" WHERE("Direct Posting" = CONST(true));

            trigger OnValidate()
            var
                C_HIS_GLAccNotForPlanningTypeAdvanceErr: label 'You can''t use G/L Account No. for Planing Type Advance Invoice.';
            begin
                // HIS126.DAKO++
                if ("G/L Account No." <> '') and
                   ("Planing Type" = "Planing Type"::Advance)
                then begin
                    Error(C_HIS_GLAccNotForPlanningTypeAdvanceErr);
                end;
                // HIS126.DAKO--
            end;
        }
        field(50001; "Posting Date"; Date)
        {
            CalcFormula = Lookup("Sales Invoice Header"."Posting Date" WHERE("No." = FIELD("Advance Invoice No.")));
            Caption = 'Sales Inv. Posting Date';
            Description = 'HIS126.DAKO';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50003; "Customer Reference No."; Code[30])
        {
            Caption = 'Customer Reference No.';
            DataClassification = ToBeClassified;
            Description = 'HIS126.DAKO';
            // ToDo : Advance Plan Source Type
            // TableRelation = IF ("Source Type" = CONST(Job)) "HISCustomer Reference"."Customer Reference No." WHERE("Job No." = FIELD("Source No."),
            //                                                                                                    Treated = CONST(false));
            // ValidateTableRelation = false;

            trigger OnLookup()
            var
                rJob: Record Job;
                rCustRef: Record "HISCustomer Reference";
                fCustRef: Page "HISCustomer References";
            begin
                rJob.Get("Job No.");
                rCustRef.SetRange("Job No.", "Job No.");
                rCustRef.SetRange(Treated, false);
                fCustRef.LookupMode(true);

                fCustRef.SetRecord(rCustRef);
                fCustRef.SetTableView(rCustRef);
                if fCustRef.RunModal = ACTION::LookupOK then begin
                    fCustRef.GetRecord(rCustRef);
                    "Customer Reference No." := rCustRef."Customer Reference No.";
                end;
            end;
        }
        // ToDo : Advance Plan Source Type
        // field(50004; "Remaining Amount"; Decimal)
        // {
        //     CalcFormula = Sum("Detailed Cust. Ledg. Entry"."KVSADVNet Amount (LCY)" WHERE("Document Type" = CONST(Invoice),
        //                                                                              "Document No." = FIELD("Advance Invoice No."),
        //                                                                              "Adv. Source No." = FIELD("Source No.")));
        //     Caption = 'Remaining Amunt (net) Sales';
        //     Description = 'HIS146.DAKO';
        //     Editable = false;
        //     FieldClass = FlowField;
        // }
        field(50005; "Advance Credit Memo No."; Code[20])
        {
            Caption = 'Advance Credit Memo No.';
            Description = 'HIS.DAKO';
            Editable = false;
            TableRelation = "Sales Cr.Memo Header";
        }
        field(50006; "Purch. Inv. Posting Date"; Date)
        {
            CalcFormula = Lookup("Purch. Inv. Header"."Posting Date" WHERE("No." = FIELD("Advance Invoice No.")));
            Caption = 'Purch. Inv. Posting Date';
            Description = 'HIS.DAKO';
            Editable = false;
            FieldClass = FlowField;
        }
        // ToDo : Advance Plan Source Type
        // field(50007; "Purchase Remaining Amount"; Decimal)
        // {

        //     Caption = 'Remaining Amunt (net) Purch.';
        //     Description = 'HIS.DAKO';
        //     Editable = false;
        //     FieldClass = FlowField;
        //     CalcFormula = Sum("Detailed Vendor Ledg. Entry"."KVSADVNet Amount (LCY)" WHERE("Document Type" = CONST(Invoice),
        //                                                                               "Document No." = FIELD("Advance Invoice No."),
        //                                                                               "Adv. Source No." = FIELD("Source No.")));
        // }
        field(50010; "Milestone Date"; Date)
        {
            Caption = 'Mailestone Date';
            DataClassification = ToBeClassified;
            Description = 'HIS126.DAKO';
        }
        field(50011; "Milestone UserID"; Code[50])
        {
            Caption = 'Milestone User ID';
            DataClassification = EndUserIdentifiableInformation;
            Description = 'HIS126.DAKO';
            TableRelation = User."User Name";
            //This property is currently not supported
            //TestTableRelation = false;
            ValidateTableRelation = false;
        }
        field(50020; "Guarantee Statement No."; Code[20])
        {
            Caption = 'Guarantee Statement No.';
            DataClassification = ToBeClassified;
            Description = 'HIS317.DAKO';
            // ToDo : Advance Plan Source Type
            // TableRelation = IF ("Source Type" = CONST(Sales)) "HISGuarantee Statement" WHERE(Type = CONST(Customer),
            //                                                                              "Cust. Vend. No." = FIELD("Source Account No."),
            //                                                                              "Job No." = FIELD("Job No."))
            // ELSE
            // IF ("Source Type" = CONST(Purchase)) "Guarantee Statement" WHERE(Type = CONST(Vendor),
            //                                                                                                                                                   "Cust. Vend. No." = FIELD("Source Account No."),
            //                                                                                                                                                   "Job No." = FIELD("Job No."))
            // ELSE
            // IF ("Source Type" = CONST(Job)) "Guarantee Statement" WHERE(Type = CONST(Customer),
            //                                                                                                                                                                                                                   "Cust. Vend. No." = FIELD("Source Account No."),
            //                                                                                                                                                                                                                   "Job No." = FIELD("Job No."));
        }
        field(50021; "Guarantee Statement Status"; Option)
        {
            CalcFormula = Lookup("HISGuarantee Statement".Status WHERE("No." = FIELD("Guarantee Statement No.")));
            Caption = 'Guarantee Statement Status';
            Description = 'HIS317.DAKO';
            Editable = false;
            FieldClass = FlowField;
            OptionCaption = ' ,not yet applied,requested,in the house (charged),Sent via courier,at the customer (charged),reclaimed,returned (discharged),expired';
            OptionMembers = " ","not yet applied",requested,"in the house (charged)","Sent via courier","at the customer (charged)",reclaimed,"returned (discharged)",expired;
        }
        field(90000; "Job No. Filter"; Code[20])
        {
            CalcFormula = Lookup("KVSADVAdvance Planning Entry"."Job No." WHERE("Job No." = FIELD("Job No.")));
            Caption = 'Job No. Filter';
            Description = 'KVS001.stw';
            Editable = false;
            FieldClass = FlowField;
        }

    }


}

