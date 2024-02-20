report 50061 "HISCreate Mandantory Audit"
{
    ApplicationArea = All;
    Caption = 'HISCreate Mandantory Audit';
    ProcessingOnly = true;
    dataset
    {
        dataitem("Audit Type"; "HISAudit Type")
        {
            DataItemTableView = sorting(Code) where(Mandatory = const(true), "Job Queue Processing" = const(true));

            trigger OnAfterGetRecord()
            var
                AuditMgt: Codeunit "HISNew Audit Management";
            begin
                AuditMgt.CreateMandatoryAuditToDo("Audit Type".Code);
            end;
        }
    }

    labels
    {
    }
}
