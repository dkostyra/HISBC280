report 50013 "HISPSPSum Validation"
{
    ApplicationArea = All;
    Caption = 'PSP Sum Validation';
    DefaultLayout = RDLC;
    RDLCLayout = './src/layout/PSPSumValidation.rdlc';
    UsageCategory = ReportsAndAnalysis;

    dataset
    {
        dataitem(Job; Job)
        {
            DataItemTableView = sorting("No.");
            RequestFilterFields = "No.", Status;

            column(Job_No; "No.")
            {
                IncludeCaption = true;
            }

            dataitem("PSP Header"; KVSPSAJobPSPHeader)
            {
                DataItemLink = "Job No." = field("No.");
                DataItemTableView = sorting("Job No.", "Job Budget Name", "Version No.") where(Active = const(true));

                trigger OnAfterGetRecord()
                begin
                    CalculateSumCounts();

                    // Skip records without mismatch - only show projects with unequal counts
                    if not HasMismatch then
                        CurrReport.Skip();
                end;
            }
        }
    }

    var
        BeginTotalCount: Integer;
        EndTotalCount: Integer;
        HasMismatch: Boolean;

    local procedure CalculateSumCounts()
    var
        JobPSPLine: Record KVSPSAJobPSPLine;
    begin
        // Count Begin-Total lines
        JobPSPLine.SetRange("Job No.", "PSP Header"."Job No.");
        JobPSPLine.SetRange("Job Budget Name", "PSP Header"."Job Budget Name");
        JobPSPLine.SetRange("Version No.", "PSP Header"."Version No.");
        JobPSPLine.SetRange(Type, JobPSPLine.Type::"Begin-Total");
        BeginTotalCount := JobPSPLine.Count();

        // Count End-Total lines
        JobPSPLine.SetRange(Type, JobPSPLine.Type::"End-Total");
        EndTotalCount := JobPSPLine.Count();

        // Calculate mismatch flag
        HasMismatch := BeginTotalCount <> EndTotalCount;
    end;
}