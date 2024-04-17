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
            action("HISNew Audit")
            {
                ApplicationArea = All;
                Caption = 'New Audit';
                Image = Answers;

                trigger OnAction()
                var
                    NewAuditManagement: Codeunit "HISNew Audit Management";
                begin
                    NewAuditManagement.CreateAudit(Enum::HISAuditTypes::Customer, Rec."Sell-to Customer No.", enum::HISAuditdocumenttypes::"Sales Invoice", Rec."No.", '', Rec."Document Date", Rec."KVSPSAJob No.");
                end;
            }
        }
    }
}

