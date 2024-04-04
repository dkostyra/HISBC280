pageextension 50053 "HISPosted Purchase Receipt" extends "Posted Purchase Receipt"
{
    actions
    {
        addafter(Approvals)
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
                    NewAuditManagement.CreateAudit(enum::HISAuditTypes::Vendor, Rec."Buy-from Vendor No.", Enum::HISAuditDocumentTypes::"Purchase Rcpt.", Rec."No.", '', Rec."Document Date", Rec."KVSPSAJob No.");
                end;
            }
        }
    }

    trigger OnOpenPage()
    var
        VendorFilter: Codeunit HISVendorFilter;
    begin
        Vendorfilter.SetVendorFilter(Rec);
    end;
}

