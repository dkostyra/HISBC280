report 50115 "Set Job Closing Invoice Date"
{
    // HIS.DAKO 2023-10-23  New Object for JQ

    ProcessingOnly = true;
    UseRequestPage = false;

    dataset
    {
        dataitem(SalesInv; "Sales Invoice Header")
        {
            DataItemTableView = SORTING("KVSPSAJob No.") WHERE("KVSADVPost ClosingInvoice" = CONST("Create CI"), "KVSPSAJob No." = FILTER(<> ''), Correction = CONST(false));

            trigger OnAfterGetRecord()
            var
                Job: Record Job;
            begin
                if Job.Get(SalesInv."KVSPSAJob No.") then begin
                    if Job."HISPostings Allowed Until" = 0D then begin
                        Job.Validate("HISPostings Allowed Until", SalesInv."Posting Date");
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

