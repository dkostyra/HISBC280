table 50610 "HISJob Reporting Setup"
{
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 000 2021-11-11  stw     51,89,539,785,1192, 1350: created

    Caption = 'Job Reporting Setup';

    fields
    {
        field(1; "Primary Key"; Code[10])
        {
            Caption = 'Primary Key';
        }
        field(10; "Reporting Type"; Option)
        {
            Caption = 'Reporting Type';
            OptionCaption = 'Slim,Extended,By Amount';
            OptionMembers = Slim,Extended,"By Amount";

            trigger OnValidate()
            begin
                if "Reporting Type" <> "Reporting Type"::"By Amount" then begin
                    Validate("Order Value (LCY) f. Ext.", 0);
                end;
            end;
        }
        field(11; "Order Value (LCY) f. Ext."; Decimal)
        {
            AutoFormatExpression = '';
            AutoFormatType = 1;
            Caption = 'Order Value (LCY) for Extended Reporting';

            trigger OnValidate()
            begin
                if "Order Value (LCY) f. Ext." <> 0 then begin
                    TestField("Reporting Type", "Reporting Type"::"By Amount");
                end;
            end;
        }
        field(20; "Job Column Layout Name"; Code[10])
        {
            Caption = 'Job Column Layout Name';
            TableRelation = "KVSPSAJob Column Layout Name";
        }
        field(21; "Job Acc. Schedule Name"; Code[10])
        {
            Caption = 'Job Acc. Schedule Name';
            TableRelation = "KVSPSAJob Acc. Schedule Name";
        }
        field(33; "Job Result Acc. Sch. Line No."; Integer)
        {
            Caption = 'Job Result Full Cost Account Schedule Line No.';
            TableRelation = "KVSPSAJob Acc. Schedule Line"."Line No." WHERE("Schedule Name" = FIELD("Job Acc. Schedule Name"));
        }
        field(34; "Job Result Col. Lay. Line No."; Integer)
        {
            Caption = 'Job Result Full Cost Column Layout Line No.';
            TableRelation = "KVSPSAJob Column Layout"."Line No." WHERE("Column Layout Name" = FIELD("Job Column Layout Name"));
        }
        field(40; "Alt. Job Column Layout Name"; Code[10])
        {
            Caption = 'Job Column Layout Name (Alternative)';
            TableRelation = "KVSPSAJob Column Layout Name";
        }
        field(41; "Alt. Job Acc. Schedule Name"; Code[10])
        {
            Caption = 'Job Acc. Schedule Name (Alternative)';
            TableRelation = "KVSPSAJob Acc. Schedule Name";
        }
        field(42; "Alt. Job Res. Acc.Sch.LineNo."; Integer)
        {
            Caption = 'Job Result Full Cost Account Schedule Line No. (Alternative)';
            TableRelation = "KVSPSAJob Acc. Schedule Line"."Line No." WHERE("Schedule Name" = FIELD("Alt. Job Acc. Schedule Name"));
        }
        field(43; "Alt. Job Res. Col.Lay. LineNo."; Integer)
        {
            Caption = 'Job Result Full Cost Column Layout Line No. (Alternative)';
            TableRelation = "KVSPSAJob Column Layout"."Line No." WHERE("Column Layout Name" = FIELD("Alt. Job Column Layout Name"));
        }
        field(50; "Internal Accounting Debit"; Code[20])
        {
            Caption = 'Internal Accounting Debit';
            TableRelation = "KVSPSAJob Account";

            trigger OnValidate()
            begin
                TestJobAccount("Internal Accounting Debit");
            end;
        }
        field(51; "Internal Accounting Credit"; Code[20])
        {
            Caption = 'Internal Accounting Credit';
            TableRelation = "KVSPSAJob Account";

            trigger OnValidate()
            begin
                TestJobAccount("Internal Accounting Credit");
            end;
        }
        field(50000; "Job Control Schedule Usage"; Option)
        {
            Caption = 'Job Control Schedule Usage';
            OptionCaption = 'Standard,Alternative';
            OptionMembers = Standard,Alternative;
        }
        field(50001; "Calc Actual Result from Plan"; Boolean)
        {
            Caption = 'Calc. Actual Result from Plan';
        }
        field(50002; "Surcharge % Material"; Decimal)
        {
            Caption = 'Surcharge % Material';
        }
        field(50003; "Surcharge % Foreign Power"; Decimal)
        {
            Caption = 'Surcharge % Foreign Power';
        }
        field(50004; "Row No. Prime Costs"; Code[10])
        {
            Caption = 'Row No. Prime Costs';
        }
        field(50005; "Line No. Actual Value"; Code[10])
        {
            Caption = 'Line No. Actual Value';
        }
        field(50006; "Row No. Invoiced"; Code[10])
        {
            Caption = 'Row No. Invoiced';
        }
    }

    keys
    {
        key(Key1; "Primary Key")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }

    local procedure TestJobAccount(JobAccNoPar: Code[20])
    var
        JobAccountLoc: Record "KVSPSAJob Account";
    begin
        if JobAccNoPar = '' then begin
            exit;
        end;
        if not (JobAccountLoc."Account Type" in [JobAccountLoc."Account Type"::Posting, JobAccountLoc."Account Type"::"End-Total", JobAccountLoc."Account Type"::Total]) then begin
            JobAccountLoc.FieldError("Account Type");
        end;
    end;
}

