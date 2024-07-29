tableextension 50012 "HISSales Line" extends "Sales Line"
{
    fields
    {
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
}
