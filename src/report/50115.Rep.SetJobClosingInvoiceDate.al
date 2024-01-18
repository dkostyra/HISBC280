report 50115 "Set Job Closing Invoice Date"
{
    // HIS.DAKO 2023-10-23  New Object for JQ

    ProcessingOnly = true;
    UseRequestPage = false;

    dataset
    {
        dataitem(SalesInv; "Sales Invoice Header")
        {
            DataItemTableView = SORTING ("Job No.") WHERE ("Post ClosingInvoice" = CONST ("SR erstellen"), "Job No." = FILTER (<> ''), Correction = CONST (false));

            trigger OnAfterGetRecord()
            var
                Job: Record Job;
            begin
                if Job.Get(SalesInv."Job No.") then begin
                    if Job."Postings Allowed Until" = 0D then begin
                        Job.Validate("Postings Allowed Until", SalesInv."Posting Date");
                        Job.Modify;
                    end else
                        CurrReport.Skip;
                end;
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
}

