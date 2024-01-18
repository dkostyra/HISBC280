table 50800 "HISOutline Agreement Setup"
{
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 000 2021-11-11  stw     39           created

    Caption = 'Outline Agreement Setup';

    fields
    {
        field(1; "Primary Key"; Code[10])
        {
            Caption = 'Primary Key';
        }
        field(10; "Outline Agreement Nos."; Code[20])
        {
            Caption = 'Outline Agreement Nos.';
            TableRelation = "No. Series";
        }
        field(20; "Work Package Accruals"; Code[20])
        {
            Caption = 'Work Package Accruals';
            TableRelation = "KVSPSAWork Package";
        }
        field(21; "Bonus Accrual G/L Account No."; Code[20])
        {
            Caption = 'Bonus Accrual G/L Account No.';
            TableRelation = "G/L Account";

            trigger OnValidate()
            var
                GLAccountLoc: Record "G/L Account";
            begin
                if "Bonus Accrual G/L Account No." <> '' then begin
                    GLAccountLoc.Get("Bonus Accrual G/L Account No.");
                    GLAccountLoc.TestField("Direct Posting", true);
                end;
            end;
        }
        field(22; "Job Journal Template Name"; Code[10])
        {
            Caption = 'Job Journal Template Name';
            TableRelation = "Job Journal Template";

            trigger OnValidate()
            begin
                if "Job Journal Template Name" <> xRec."Job Journal Template Name" then begin
                    Validate("Job Journal Batch Name", '');
                end;
            end;
        }
        field(23; "Job Journal Batch Name"; Code[10])
        {
            Caption = 'Job Journal Batch Name';
            TableRelation = "Job Journal Batch".Name WHERE("Journal Template Name" = FIELD("Job Journal Template Name"));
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
}

