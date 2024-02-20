report 50115 "Set Job Closing Invoice Date"
{
    ApplicationArea = All;
    Caption = 'Set Job Closing Invoice Date';
    // HIS.DAKO 2023-10-23  New Object for JQ

    ProcessingOnly = true;
    UseRequestPage = false;
    dataset
    {
        dataitem(SalesInv; "Sales Invoice Header")
        {
            DataItemTableView = sorting("KVSPSAJob No.") where("KVSADVPost ClosingInvoice" = const("Create CI"), "KVSPSAJob No." = filter(<> ''), Correction = const(false));

            trigger OnAfterGetRecord()
            var
                Job: Record Job;
            begin
                if Job.Get(SalesInv."KVSPSAJob No.") then
                    if Job."HISPostings Allowed Until" = 0D then begin
                        Job.Validate("HISPostings Allowed Until", SalesInv."Posting Date");
                        Job.Modify();
                    end else
                        CurrReport.Skip();
            end;
        }
    }

    labels
    {
    }
}
