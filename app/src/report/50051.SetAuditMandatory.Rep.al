report 50051 "HISSet Audit Mandatory"
{
    ApplicationArea = All;
    // HIS

    Caption = 'Set Audit Mandatory';
    ProcessingOnly = true;
    ShowPrintStatus = false;
    UseRequestPage = false;

    dataset
    {
        dataitem("Purchase Header"; "Purchase Header")
        {
            DataItemTableView = sorting("Document Type", "No.") order(ascending) where("Document Type" = const(Invoice), HISFinishEntry = const(true), "HISAudit mandatory" = const(false), "HISaWF - Project No." = filter(<> ''));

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
                if not AuditSeq.FindLast() then
                    AuditSeq.SetRange("Audit Reference");
                if not AuditSeq.FindLast() then
                    CurrReport.Skip();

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
                    if not AuditHeader.FindFirst() then
                        if Amount >= AuditSeq."Min. Net Amount" then begin
                            Validate("HISAudit mandatory", true);
                            Modify();
                            NewAuditManagement.CreateAudit(enum::HISAuditTypes::Vendor, "Buy-from Vendor No.", enum::HISAuditDocumentTypes::"Purchase Invoice", "No.", AuditSeq."Audit Type Code", dDateBegin, "HISaWF - Project No.");
                        end;
                end else
                    if Amount >= AuditSeq."Min. Net Amount" then begin
                        Validate("HISAudit mandatory", true);
                        Modify();
                        NewAuditManagement.CreateAudit(enum::HISAuditTypes::Vendor, "Buy-from Vendor No.", enum::HISAuditDocumentTypes::"Purchase Invoice", "No.", AuditSeq."Audit Type Code", dDateBegin, "HISaWF - Project No.");
                    end;
            end;

            trigger OnPreDataItem()
            begin
                SetRange("Document Date", WorkDate());
            end;
        }
    }

    labels
    {
    }

    var
        AuditHeader: Record "HISAudit Header";
        AuditSeq: Record "HISAudit Sequence Setup";
        NewAuditManagement: Codeunit "HISNew Audit Management";

    local procedure CalculateBeginDate(prAuditSeq: Record "HISAudit Sequence Setup"): Date
    var
        rCalendar: Record Date;
        dDateBegin: Date;
    begin
        case AuditSeq."Audit Period" of
            AuditSeq."Audit Period"::Year:

                dDateBegin := DMY2Date(1, 1, Date2DMY(WorkDate(), 3));
            AuditSeq."Audit Period"::Month:

                dDateBegin := DMY2Date(1, Date2DMY(WorkDate(), 2), Date2DMY(WorkDate(), 3));
            AuditSeq."Audit Period"::Week:
                begin
                    rCalendar.SetRange("Period Type", rCalendar."Period Type"::Week);
                    rCalendar.SetFilter("Period Start", '<=%1', WorkDate());
                    rCalendar.FindLast();
                    dDateBegin := rCalendar."Period Start";
                end;
            AuditSeq."Audit Period"::Always:

                dDateBegin := 0D;
            AuditSeq."Audit Period"::Quarter:
                begin
                    rCalendar.SetRange("Period Type", rCalendar."Period Type"::Quarter);
                    rCalendar.SetFilter("Period Start", '<=%1', WorkDate());
                    rCalendar.FindLast();
                    dDateBegin := rCalendar."Period Start";
                end;
        end; //CASE
        exit(dDateBegin);
    end;
}
