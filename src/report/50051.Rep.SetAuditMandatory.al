report 50051 "HISSet Audit Mandatory"
{
    // HIS

    Caption = 'Set Audit Mandatory';
    ProcessingOnly = true;
    ShowPrintStatus = false;
    UseRequestPage = false;

    dataset
    {
        dataitem("Purchase Header"; "Purchase Header")
        {
            DataItemTableView = SORTING("Document Type", "No.") ORDER(Ascending) WHERE("Document Type" = CONST(Invoice), HISFinishEntry = CONST(true), "HISAudit mandatory" = CONST(false), "HISaWF - Project No." = FILTER(<> ''));

            trigger OnAfterGetRecord()
            var
                rJob: Record Job;
                dDateBegin: Date;
            begin
                AuditSeq.SetCurrentKey("Starting Date");
                AuditSeq.SetRange("Audit Type", AuditSeq."Audit Type"::Vendor);
                AuditSeq.SetRange("Audit Reference", "Buy-from Vendor No.");
                AuditSeq.SetFilter("Starting Date", '<=%1|%2', "Purchase Header"."Document Date", 0D);
                AuditSeq.SetFilter("Ending Date", '>=%1|%2', "Purchase Header"."Document Date", 0D);
                if not AuditSeq.FindLast then
                    AuditSeq.SetRange("Audit Reference");
                if not AuditSeq.FindLast then
                    CurrReport.Skip;

                dDateBegin := CalculateBeginDate(AuditSeq);

                CalcFields(Amount);
                if AuditSeq."Audit Period" <> AuditSeq."Audit Period"::Always then begin
                    AuditHeader.SetRange("Audit Type", AuditHeader."Audit Type"::Vendor);
                    AuditHeader.SetRange("Audit Reference", "Buy-from Vendor No.");
                    if "HISaWF - Project No." <> '' then
                        if rJob.Get("HISaWF - Project No.") then
                            if rJob."Person Responsible" <> '' then
                                AuditHeader.SetRange("Responsible Resource No.", rJob."Person Responsible");
                    AuditHeader.SetFilter(Date, '%1..', dDateBegin);
                    if not AuditHeader.FindFirst then begin
                        if Amount >= AuditSeq."Min. Net Amount" then begin
                            Validate("HISAudit mandatory", true);
                            Modify;
                            HISMgt.CreateAudit(1, "Buy-from Vendor No.", 2, "No.", AuditSeq."Audit Type Code");
                        end;
                    end;
                end else begin
                    if Amount >= AuditSeq."Min. Net Amount" then begin
                        Validate("HISAudit mandatory", true);
                        Modify;
                        HISMgt.CreateAudit(1, "Buy-from Vendor No.", 2, "No.", AuditSeq."Audit Type Code");
                    end;
                end;
            end;

            trigger OnPreDataItem()
            begin
                SetRange("Document Date", WorkDate);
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
        AuditSeq: Record "HISAudit Sequence Setup";
        AuditHeader: Record "HISAudit Header";
        HISMgt: Codeunit "HIS Management";

    local procedure CalculateBeginDate(prAuditSeq: Record "HISAudit Sequence Setup"): Date
    var
        dDateBegin: Date;
        rCalendar: Record Date;
    begin
        case AuditSeq."Audit Period" of
            AuditSeq."Audit Period"::Year:
                begin
                    dDateBegin := DMY2Date(1, 1, Date2DMY(WorkDate, 3));
                end;
            AuditSeq."Audit Period"::Month:
                begin
                    dDateBegin := DMY2Date(1, Date2DMY(WorkDate, 2), Date2DMY(WorkDate, 3));
                end;
            AuditSeq."Audit Period"::Week:
                begin
                    rCalendar.SetRange("Period Type", rCalendar."Period Type"::Week);
                    rCalendar.SetFilter("Period Start", '<=%1', WorkDate);
                    rCalendar.FindLast;
                    dDateBegin := rCalendar."Period Start";
                end;
            AuditSeq."Audit Period"::Always:
                begin
                    dDateBegin := 0D;
                end;
            AuditSeq."Audit Period"::Quarter:
                begin
                    rCalendar.SetRange("Period Type", rCalendar."Period Type"::Quarter);
                    rCalendar.SetFilter("Period Start", '<=%1', WorkDate);
                    rCalendar.FindLast;
                    dDateBegin := rCalendar."Period Start";
                end;
        end; //CASE
        exit(dDateBegin);
    end;
}

