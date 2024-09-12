tableextension 50012 "HISSales Line" extends "Sales Line"
{
    fields
    {
        modify("No.")
        {
            trigger OnAfterValidate()
            begin
                if Rec."No." = '' then
                    exit;

                GetFAPostingDim();
            end;
        }
        modify("Job No.")
        {
            TableRelation = Job."No." where(Blocked = filter(" "),
                                             Status = filter(<> Completed));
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
    }
    trigger OnInsert()
    begin
        GetFAPostingDim();
    end;

    procedure HISSetOrigSalesLine(SalesLine: Record "Sales Line")
    begin
        OrigSalesLine := SalesLine;
        OrigSalesLineSet := true;
    end;

    procedure HISResetOrigSalesLine()
    begin
        Clear(OrigSalesLine);
        OrigSalesLineSet := false;
    end;

    procedure HISGetOrigSalesLine(var SalesLine: Record "Sales Line"): Boolean
    begin
        SalesLine := OrigSalesLine;
        exit(OrigSalesLineSet);
    end;

    var
        OrigSalesLine: Record "Sales Line";
        OrigSalesLineSet: Boolean;

    local procedure GetFAPostingDim()
    var
        FAPostingDimLoc: Record "HISFA Posting Type Dimensions";
        DimensionManagement: codeunit DimensionManagement;
    begin
        if Rec.Type = Rec.Type::"Fixed Asset" then
            FAPostingDimLoc.AssignFAPostingDim(FAPostingDimLoc."FA Posting Type"::Disposal,
              false, Rec."Dimension Set ID");
        DimensionManagement.UpdateGlobalDimFromDimSetID(Rec."Dimension Set ID", Rec."Shortcut Dimension 1 Code", Rec."Shortcut Dimension 2 Code");
    end;
}
