// TODO KVS ECM File Plan integration, HitListByPart
pageextension 50049 "HISPosted Sales Invoice" extends "Posted Sales Invoice"
{
    layout
    {
        addafter("Payment Method Code")
        {
            field("HISPosting Description"; Rec."Posting Description")
            {
                ApplicationArea = All;
                Editable = false;
            }
        }
    }
    actions
    {
        addafter(ActivityLog)
        {
            action("HISNew Audit")
            {
                ApplicationArea = All;
                Caption = 'New Audit';
                Image = Answers;

                trigger OnAction()
                var
                    NewAuditMgt: Codeunit "HISNew Audit Management";
                begin
                    NewAuditMgt.CreateAuditFct(Enum::HISAuditType::Customer, Rec."Sell-to Customer No.", Enum::HISAuditDocumentType::"Posted Sales Invoice", Rec."No.", '', Rec."Document Date", Rec."KVSPSAJob No.");
                end;
            }
        }
        addlast(Category_Process)
        {
            actionref("HISNew Audit_Promoted"; "HISNew Audit")
            {
            }
        }
    }
}
