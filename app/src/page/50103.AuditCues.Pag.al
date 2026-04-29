page 50103 "HISAudit Cues"
{
    PageType = CardPart;
    SourceTable = "HISAudit Cue";
    Caption = 'Audits';

    layout
    {
        area(Content)
        {
            cuegroup(Audits)
            {
                Caption = 'Audits';
                field("Open Audits"; Rec."Open Audits")
                {
                    ApplicationArea = All;
                    Caption = 'Open Audits';
                    StyleExpr = true;
                    Style = Unfavorable;

                    trigger OnDrillDown()
                    var
                        AuditHeader: Record "HISAudit Header";
                        AuditList: Page "HISAudit List";
                    begin
                        AuditHeader.SetRange(Status, AuditHeader.Status::Open);
                        AuditHeader.SetRange("Responsible Resource No.", Rec."User Resource No.");
                        AuditList.SetTableView(AuditHeader);
                        AuditList.Run();
                    end;
                }
                field("Released Audits"; Rec."Released Audits")
                {
                    ApplicationArea = All;
                    Caption = 'Released Audits';
                    StyleExpr = true;
                    Style = Favorable;

                    trigger OnDrillDown()
                    var
                        AuditHeader: Record "HISAudit Header";
                        AuditList: Page "HISAudit List";
                    begin
                        AuditHeader.SetRange(Status, AuditHeader.Status::Released);
                        AuditHeader.SetRange("Responsible Resource No.", Rec."User Resource No.");
                        AuditList.SetTableView(AuditHeader);
                        AuditList.Run();
                    end;
                }
            }
        }
    }

    trigger OnOpenPage()
    begin
        Rec.Reset();
        if not Rec.Get() then begin
            Rec.Init();
            Rec.Insert();
        end;
    end;
}
