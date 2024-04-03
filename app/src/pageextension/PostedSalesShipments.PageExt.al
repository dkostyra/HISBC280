pageextension 50059 "HISPosted Sales Shipments" extends "Posted Sales Shipments"
{
    // #1..16
    //
    // ---------------------------------------------------------------
    // HÖRMANN INFORMATIONSSYSTEME GmbH
    // ---------------------------------------------------------------
    // No. Update  Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 HIS140  2020-12-01  DAKO    HIS140       New Action "New Audit"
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
                    NewAuditManagement.CreateAudit(Enum::HISAuditTypes::Customer, Rec."Sell-to Customer No.", enum::HISAuditdocumenttypes::"Sales Shipment", Rec."No.", '', Rec."Document Date", Rec."KVSPSAJob No.");
                end;
            }
        }
    }
}

