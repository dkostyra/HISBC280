report 50115 "Set Job Closing Invoice Date"
{
    ApplicationArea = All;
    UsageCategory = None;
    Caption = 'Set Job Closing Invoice Date';
    // HIS.DAKO 2023-10-23  New Object for JQ

    ProcessingOnly = true;
    UseRequestPage = false;
    dataset
    {
        dataitem(SalesInv; "Sales Invoice Header")
        {
#pragma warning disable AL0254
            DataItemTableView = sorting("KVSPSAJob No.") where("KVSADVPost ClosingInvoice" = const("Create CI"), "KVSPSAJob No." = filter(<> ''), Correction = const(false));
#pragma warning restore AL0254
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

    labels { }
}
