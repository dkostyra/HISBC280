report 50061 "HISCreate Mandantory Audit"
{
    ProcessingOnly = true;

    dataset
    {
        dataitem("Audit Type"; "HISAudit Type")
        {
            DataItemTableView = SORTING(Code) WHERE(Mandatory = CONST(true), "Job Queue Processing" = CONST(true));

            trigger OnAfterGetRecord()
            var
                AuditMgt: Codeunit "HISNew Audit Management";
            begin
                AuditMgt.CreateMandatoryAuditToDo("Audit Type".Code);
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

