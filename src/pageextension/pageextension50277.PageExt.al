pageextension 50277 HISpageextension50277 extends "Commission Entries"
{
    layout
    {
        addafter("Salesperson Code")
        {
            field("HISJob Commission"; "Job Commission")
            {
                Editable = false;
            }
            field("HISJob No."; "Job No.")
            {
                Editable = false;
            }
            field("HISJob Ledger Entry No."; "Job Ledger Entry No.")
            {
                Editable = false;
            }
            field("HISJob Postings Allowed Until"; "Job Postings Allowed Until")
            {
            }
        }
    }
}

