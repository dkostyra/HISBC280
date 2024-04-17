pageextension 50008 "HISCustomer Card" extends "Customer Card"
{
    layout
    {
        addafter(Blocked)
        {
            field("HISSanction Check Status"; Rec."HISSanction Check Status")
            {
                ApplicationArea = All;
            }
            field(HISSanctionBlocked; Rec.HISSanctionBlocked)
            {
                ApplicationArea = All;
            }
        }
        addafter("Disable Search by Name")
        {
            group(HISAudit)
            {
                Caption = 'Audit';
                field("HISAudit Result"; Rec."HISAudit Result")
                {
                    ApplicationArea = All;
                }
                field("HISOptional Audit Result"; Rec."HISOptional Audit Result")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
            }
        }
        addafter(HISAudit)
        {
            field("HISCredit Booking"; Rec."HISCredit Booking")
            {
                ApplicationArea = All;

            }
        }
        moveafter("Address 2"; "Post Code")
        moveafter("Post Code"; City)
    }
    actions
    {
        addafter("F&unctions")
        {
            action("HISNew Audit")
            {
                ApplicationArea = All;
                Caption = 'New Audit';
                Image = Answers;

                trigger OnAction()
                var
                    AuditMgt: Codeunit "HISNew Audit Management";
                begin
                    AuditMgt.CreateAudit(enum::HISAuditTypes::Customer, Rec."No.", Enum::HISAuditDocumentTypes::Empty, '', '', WorkDate(), '');
                end;
            }
        }
    }
}

