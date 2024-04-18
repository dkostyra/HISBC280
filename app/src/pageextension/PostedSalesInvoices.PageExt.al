pageextension 50060 "HISPosted Sales Invoices" extends "Posted Sales Invoices"
{
    layout
    {
        addafter("Posting Date")
        {
            field("HISPosting Description"; Rec."Posting Description")
            {
                ApplicationArea = All;
                Visible = false;
            }
            field("HISYour Reference"; Rec."Your Reference")
            {
                ApplicationArea = All;
            }
        }
    }
    actions
    {
        addafter(CancelInvoice)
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
                    NewAuditManagement.CreateAudit(Enum::HISAuditTypes::Customer, Rec."Sell-to Customer No.", enum::HISAuditdocumenttypes::"Posted Sales Invoice", Rec."No.", '', Rec."Document Date", Rec."KVSPSAJob No.");
                end;
            }
        }
    }
}

