tableextension 50012 HISSalesLine extends "Sales Line"
{
    fields
    {
        modify("Job No.")
        {
            TableRelation = Job."No." where(Blocked = filter(" "),
                                             Status = filter(<> Completed));

            trigger OnAfterValidate()
            var
                Job: Record Job;
                SalesSetup: Record "Sales & Receivables Setup";
            begin
                if Rec.IsTemporary then
                    exit;

                SalesSetup.Get();
                if SalesSetup."HISUse Job Commission Grp." then
                    if Rec."Job No." <> xRec."Job No." then begin
                        Job.Get(Rec."Job No.");
                        Rec.Validate(KVSKBAProductCommGrpCode, Job."HISProduct Comm. Grp. Code");
                    end;
            end;
        }
        modify("KVSPSATo-Do No.")
        {
            trigger OnAfterValidate()
            var
                JobBudgetLine: Record "KVSPSA Job Budget Line";
            begin
                if Rec.IsTemporary then
                    exit;

                JobBudgetLine.SetCurrentKey("To-Do No.", Active);
                JobBudgetLine.SetRange("Job No.", Rec."Job No.");
                JobBudgetLine.SetRange("To-Do No.", Rec."KVSPSATo-Do No.");
                JobBudgetLine.SetRange(Active, true);
                JobBudgetLine.SetLoadFields("HISCustomer Reference");
                if JobBudgetLine.FindLast() then
                    Rec."HISCustomer Reference" := JobBudgetLine."HISCustomer Reference";
            end;
        }
        modify("No.")
        {
            trigger OnAfterValidate()
            begin
                if Rec."No." = '' then
                    exit;

                GetFAPostingTypeDim();
            end;
        }
        field(50000; "HISCustomer Reference"; Code[30])
        {
            Caption = 'Customer Reference';
            DataClassification = CustomerContent;
            TableRelation = "HISCustomer Reference"."Customer Reference No.";

            trigger OnLookup()
            var
                rCustRef: Record "HISCustomer Reference";
                rJob: Record Job;
                fCustRef: Page "HISCustomer References";
            begin
                rJob.Get("Job No.");
                rCustRef.SetRange("Customer No.", rJob."Bill-to Customer No.");
                rCustRef.SetRange("Job No.", "Job No.");
                rCustRef.SetRange(Treated, false);
                fCustRef.LookupMode(true);
                fCustRef.SetTableView(rCustRef);
                if fCustRef.RunModal() = Action::LookupOK then begin
                    fCustRef.GetRecord(rCustRef);
                    "HISCustomer Reference" := rCustRef."Customer Reference No.";
                end;
            end;
        }
        field(50001; "HISList of Totals"; Boolean)
        {
            Caption = 'List of Totals';
            DataClassification = CustomerContent;
        }
    }
    trigger OnInsert()
    begin
        GetFAPostingTypeDim();
    end;

    var
        OrigSalesLine: Record "Sales Line";
        OrigSalesLineSet: Boolean;

    procedure HISGetOrigSalesLine(var SalesLine: Record "Sales Line"): Boolean
    begin
        SalesLine := OrigSalesLine;
        exit(OrigSalesLineSet);
    end;

    procedure HISResetOrigSalesLine()
    begin
        Clear(OrigSalesLine);
        OrigSalesLineSet := false;
    end;

    procedure HISSetOrigSalesLine(SalesLine: Record "Sales Line")
    begin
        OrigSalesLine := SalesLine;
        OrigSalesLineSet := true;
    end;

    local procedure GetFAPostingTypeDim()
    var
        FAPostingDimLoc: Record "HISFA Posting Type Dimensions";
        DimensionManagement: Codeunit DimensionManagement;
    begin
        if Rec.Type <> Enum::"Sales Line Type"::"Fixed Asset" then
            exit;

        FAPostingDimLoc.AssignFAPostingDim(Enum::"Gen. Journal Line FA Posting Type"::Disposal, false, Rec."Dimension Set ID");
        DimensionManagement.UpdateGlobalDimFromDimSetID(Rec."Dimension Set ID", Rec."Shortcut Dimension 1 Code", Rec."Shortcut Dimension 2 Code");
    end;
}
