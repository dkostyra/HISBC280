report 50031 "HISJob Time Entries Overview"
{
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-11-19  stw     944          Created
    DefaultLayout = RDLC;
    RDLCLayout = './src/layout/JobTimeEntriesOverview.rdlc';

    Caption = 'Job Time Entries Overview';

    dataset
    {
        dataitem("Job-Time Ledger Entry"; "Job-Time Ledger Entry")
        {
            RequestFilterFields = "Job No.", "Posting Date";
            column(JobNo_JTLE; "Job No.")
            {
            }
            column(Qty_JTLE; "Quantity (Base)")
            {
            }
            column(PostingDate_JTLE; "Posting Date")
            {
            }
            column(Desc_JTLE; JobDescription)
            {
            }
            dataitem(Resource; Resource)
            {
                DataItemLink = "No." = FIELD("Resource No.");
                RequestFilterFields = "No.";
                column(No_Res; "No.")
                {
                }
                column(Type_Res; Type)
                {
                }
                column(Name_Res; Name)
                {
                }
            }

            trigger OnAfterGetRecord()
            var
                Job: Record Job;
            begin
                if not Job.Get("Job No.") then
                    CurrReport.Skip;
                JobDescription := Job.Description;
            end;

            trigger OnPreDataItem()
            var
                UserLine: Record "User Line Vol.1/T";
            begin
                DeptFilter := '';
                UserLine.SetRange("User No.", UserId);
                UserLine.SetRange("Org-Form 1", UserLine."Org-Form 1"::Department);
                if UserLine.FindSet(false, false) then begin
                    repeat
                        if DeptFilter = '' then begin
                            DeptFilter := StrSubstNo('%1..%2', UserLine."Org-Value from 1", UserLine."Org-Value to 1")
                        end else begin
                            DeptFilter := DeptFilter + StrSubstNo('|%1..%2', UserLine."Org-Value from 1", UserLine."Org-Value to 1");
                        end;
                    until UserLine.Next = 0;
                end else
                    CurrReport.Quit;
                if DeptFilter <> '' then
                    SetFilter("Shortcut Dimension 1 Code", DeptFilter);
            end;
        }
    }

    requestpage
    {

        layout
        {
        }

        actions
        {
        }
    }

    labels
    {
    }

    var
        DeptFilter: Text[250];
        JobDescription: Text[50];
}

