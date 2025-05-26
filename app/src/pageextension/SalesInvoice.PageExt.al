pageextension 50022 "HISSales Invoice" extends "Sales Invoice"
{
    layout
    {
        modify("Posting Description")
        {
            Visible = true;
        }
        addafter("External Document No.")
        {
            field(HISEffDateHIS387; Rec."KVSPSAEfficiency Period")
            {
                ApplicationArea = All;
            }

            field("HISFinish Entry"; Rec."HISFinish Entry")
            {
                ApplicationArea = All;
            }
        }
        addafter("EU 3-Party Trade")
        {
            field("HISCompany Location Code"; Rec."HISCompany Location Code")
            {
                ApplicationArea = All;
            }
        }
    }
    actions
    {
        addafter(Approve)
        {
            action(HISNewAudit)
            {
                ApplicationArea = All;
                Caption = 'New Audit';
                Image = Answers;

                trigger OnAction()
                var
                    NewAuditManagement: Codeunit "HISNew Audit Management";
                begin
                    NewAuditManagement.CreateAuditFct(Enum::HISAuditType::Customer, Rec."Sell-to Customer No.", Enum::HISAuditDocumentType::"Sales Invoice", Rec."No.", '', Rec."Document Date", Rec."KVSPSAJob No.");
                end;
            }
        }

        modify(ProformaInvoice)
        {
            Visible = true;
        }
    }
}
