#pragma implicitwith disable
page 50089 "HISAudit To-Dos"
{
    ApplicationArea = All;
    Caption = 'Audit To-Dos';
    Editable = false;
    PageType = List;
    SourceTable = "HISAudit Header";
    SourceTableTemporary = true;

    layout
    {
        area(Content)
        {
            repeater(Group)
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
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                trigger OnAction()
                begin
                    AuditMgt.CreateTempAudit(Rec, AuditTypeCode);
                end;
            }
            action("Create Audit")
            {
                Caption = 'Create Audit';
                Image = Confirm;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                trigger OnAction()
                var
                    AuditMgt: Codeunit "HISNew Audit Management";
                begin

                    //IF "Document Type" = 0 THEN
                    //  cDocNo := "Job No."
                    //ELSE
                    //  cDocNo := "Document No.";
                    //AuditMgt.CreateAudit("Audit Type","Audit Reference","Document Type",cDocNo,"Audit Type Code",Date);
                    //AuditMgt.CreatAuditFromToDo(Rec);
                    AuditMgt.SaveNewAuditFormToDo(Rec);
                    AuditMgt.CreateTempAudit(Rec, AuditTypeCode);
                end;
            }
        }
    }

    trigger OnAfterGetRecord()
    var
        rAuditType: Record "HISAudit Type";
    begin
        if rAuditType.Get(Rec."Audit Type Code") then
            AuditNo := AuditMgt.GetExistingAudit(rAuditType,
                                                 Rec."Audit Reference",
                                                 Rec.Date,
                                                 Rec."Job No.",
                                                 Rec."Document Type",
                                                 Rec."Document No.")
        else
            AuditNo := 0;
    end;

    trigger OnOpenPage()
    begin
        AuditMgt.CreateTempAudit(Rec, AuditTypeCode);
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

#pragma implicitwith restore
