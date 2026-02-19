// ---------------------------------------------------------------
// HÖRMANN INFORMATIONSSYSTEME GmbH
// ---------------------------------------------------------------
// Date        Dev     Ticket      Description
// ---------------------------------------------------------------
// 2026-02-19  AnMa    200179727   field "Format Region" visible = false
pageextension 50008 HISCustomerCard extends "Customer Card"
{
    layout
    {
        // Start HIS Ticket#200179727
        modify("Format Region")
        {
            Visible = false;
        }
        // Stop HIS Ticket#200179727

        addafter(Blocked)
        {
            field("HISSanction Check Status"; Rec."HISSanction Check Status") { ApplicationArea = All; }
            field(HISSanctionBlocked; Rec.HISSanctionBlocked) { ApplicationArea = All; }
        }
        addafter("Disable Search by Name")
        {
            group(HISAudit)
            {
                Caption = 'Audit';
                field("HISAudit Result"; Rec."HISAudit Result") { ApplicationArea = All; }
                field("HISOptional Audit Result"; Rec."HISOptional Audit Result")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
            }

        }

        addafter(HISAudit)
        {
            field("HISCredit Booking"; Rec."HISCredit Booking") { ApplicationArea = All; }
        }
        moveafter("Address 2"; "Post Code")
        moveafter("Post Code"; City)
    }
    actions
    {
        addafter("F&unctions")
        {
            action(HISNewAudit)
            {
                ApplicationArea = All;
                Caption = 'New Audit';
                Image = Answers;

                trigger OnAction()
                var
                    AuditMgt: Codeunit "HISNew Audit Management";
                begin
                    AuditMgt.CreateAuditFct(Enum::HISAuditType::Customer, Rec."No.", Enum::HISAuditDocumentType::Empty, '', '', WorkDate(), '');
                end;
            }
        }
    }
}
