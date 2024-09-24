pageextension 50059 "HISPosted Sales Shipments" extends "Posted Sales Shipments"
{
    actions
    {
        addafter(PrintCertificateofSupply)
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
                    NewAuditManagement.CreateAuditFct(Enum::HISAuditType::Customer, Rec."Sell-to Customer No.", Enum::HISAuditDocumentType::"Sales Shipment", Rec."No.", '', Rec."Document Date", Rec."KVSPSAJob No.");
                end;
            }
        }
    }
}
