page 50089 "HISAudit To-Dos"
{
    Caption = 'Audit To-Dos';
    Editable = false;
    PageType = List;
    SourceTable = "HISAudit Header";
    SourceTableTemporary = true;

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("No."; "No.")
                {
                    Editable = false;
                }
                field(Description; Description)
                {
                    Editable = false;
                }
                field("Audit Type Code"; "Audit Type Code")
                {
                    Editable = false;
                }
                field("Audit Type"; "Audit Type")
                {
                    Editable = false;
                }
                field("Audit Reference"; "Audit Reference")
                {
                    Editable = false;
                }
                field("Reference Name"; "Reference Name")
                {
                    Editable = false;
                }
                field("Job No."; "Job No.")
                {
                    Editable = false;
                }
                field("Job Status"; "Job Status")
                {
                    Editable = false;
                }
                field("Document Type"; "Document Type")
                {
                    Editable = false;
                }
                field("Document No."; "Document No.")
                {
                    Editable = false;
                }
                field("Document Date"; "Document Date")
                {
                }
                field(Amount; Amount)
                {
                }
                field("Responsible Resource No."; "Responsible Resource No.")
                {
                    Editable = false;
                }
                field("Salesperson/Purchaser Code"; "Salesperson/Purchaser Code")
                {
                    Editable = false;
                }
                field("Relevant to Assessment"; "Relevant to Assessment")
                {
                }
                field(Optional; Optional)
                {
                }
                field(Mandatory; Mandatory)
                {
                }
                field("Existing Audit"; AuditNo)
                {
                    Caption = 'Existing Audit';
                    DrillDownPageID = "Audit List";
                    Editable = false;
                    LookupPageID = "Audit List";
                    TableRelation = "HISAudit Header"."No.";
                    Visible = false;
                }
                field("Begin Date"; "Begin Date")
                {
                    Visible = false;
                }
            }
        }
    }

    actions
    {
        area(processing)
        {
            action(Refresh)
            {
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
                Image = Confirm;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;

                trigger OnAction()
                var
                    AuditMgt: Codeunit "New Audit Management";
                    cDocNo: Code[20];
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
        rAuditType: Record "Audit Type";
    begin
        if rAuditType.Get("Audit Type Code") then
            AuditNo := AuditMgt.GetExistingAudit(rAuditType,
                                                 "Audit Reference",
                                                 Date,
                                                 "Job No.",
                                                 "Document Type",
                                                 "Document No.")
        else
            AuditNo := 0;
    end;

    trigger OnOpenPage()
    begin
        AuditMgt.CreateTempAudit(Rec, AuditTypeCode);
    end;

    var
        AuditMgt: Codeunit "New Audit Management";
        AuditNo: Integer;
        AuditTypeCode: Code[20];

    [Scope('Internal')]
    procedure SetAuditType(pAuditTypeCode: Code[20])
    begin
        AuditTypeCode := pAuditTypeCode;
    end;
}

