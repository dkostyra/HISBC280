page 50089 "HISAudit To-Dos"
{
    ApplicationArea = All;
    Caption = 'Audit To-Dos';
    Editable = false;
    PageType = List;
    SourceTable = "HISAudit Header";
    SourceTableTemporary = true;
    UsageCategory = None;

    layout
    {
        area(Content)
        {
            repeater(RepeaterCtrl)
            {
                field("No."; Rec."No.")
                {
                    Editable = false;
                }
                field(Description; Rec.Description)
                {
                    Editable = false;
                }
                field("Audit Type Code"; Rec."Audit Type Code")
                {
                    Editable = false;
                }
                field("Audit Type"; Rec."Audit Type")
                {
                    Editable = false;
                }
                field("Audit Reference"; Rec."Audit Reference")
                {
                    Editable = false;
                }
                field("Reference Name"; Rec."Reference Name")
                {
                    Editable = false;
                }
                field("Job No."; Rec."Job No.")
                {
                    Editable = false;
                }
                field("Job Status"; Rec."Job Status")
                {
                    Editable = false;
                }
                field(IgnoreJobStatus; Rec.IgnoreJobStatus)
                {
                    Editable = false;
                }
                field("Document Type"; Rec."Document Type")
                {
                    Editable = false;
                }
                field("Document No."; Rec."Document No.")
                {
                    Editable = false;
                }
                field("Document Date"; Rec."Document Date") { }
                field("Responsibility Center"; Rec."Responsibility Center") { }
                field(Amount; Rec.Amount) { }
                field("Responsible Resource No."; Rec."Responsible Resource No.")
                {
                    Editable = false;
                }
                field("Salesperson/Purchaser Code"; Rec."Salesperson/Purchaser Code")
                {
                    Editable = false;
                }
                field("Relevant to Assessment"; Rec."Relevant to Assessment") { }
                field(Optional; Rec.Optional) { }
                field(Mandatory; Rec.Mandatory) { }
                field("Existing Audit"; AuditNo)
                {
                    Caption = 'Existing Audit';
                    DrillDownPageId = "HISAudit List";
                    Editable = false;
                    LookupPageId = "HISAudit List";
                    TableRelation = "HISAudit Header"."No.";
                    Visible = false;
                }
                field("Begin Date"; Rec."Begin Date")
                {
                    Visible = false;
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(Refresh)
            {
                Caption = 'Refresh';
                Image = AddAction;
                trigger OnAction()
                begin
                    AuditMgt.CreateTempAudit(Rec, AuditTypeCode);
                end;
            }
            action(CreateAudit)
            {
                Caption = 'Create Audit';
                Image = Confirm;
                trigger OnAction()
                var
                    AuditMgt: Codeunit "HISNew Audit Management";
                begin
                    AuditMgt.SaveNewAuditAndShow(Rec);
                    AuditMgt.CreateTempAudit(Rec, AuditTypeCode);
                end;
            }
        }
        area(Promoted)
        {
            group(Category_Process)
            {
                Caption = 'Category_Process';
                actionref(Refresh_Promoted; Refresh) { }
                actionref(CreateAudit_Promoted; CreateAudit) { }
            }
        }
    }

    trigger OnOpenPage()
    begin
        AuditMgt.CreateTempAudit(Rec, AuditTypeCode);
    end;

    trigger OnAfterGetRecord()
    var
        rAuditType: Record "HISAudit Type";
        rAuditHeader: Record "HISAudit Header";
        rAuditSequence: Record "HISAudit Sequence Setup";
    begin
        if rAuditType.Get(Rec."Audit Type Code") then
            AuditNo := AuditMgt.GetExistingAudit(rAuditType,
                                                 Rec."Audit Reference",
                                                 Rec.Date,
                                                 Rec."Job No.",
                                                 Rec."Document Type",
                                                 Rec."Document No.",
                                                 rAuditHeader,
                                                 rAuditSequence)
        else
            AuditNo := 0;
    end;

    var
        AuditMgt: Codeunit "HISNew Audit Management";
        AuditTypeCode: Code[20];
        AuditNo: Integer;

    internal procedure SetAuditType(pAuditTypeCode: Code[20])
    begin
        AuditTypeCode := pAuditTypeCode;
    end;
}
