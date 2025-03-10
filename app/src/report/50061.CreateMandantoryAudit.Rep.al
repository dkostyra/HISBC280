report 50061 "HISCreate Mandantory Audit"
{
    ApplicationArea = All;
    Caption = 'Create Mandantory Audit';
    ProcessingOnly = true;
    UsageCategory = None;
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

    labels { }
}
