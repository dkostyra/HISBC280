pageextension 50049 HISPostedSalesInvoice extends "Posted Sales Invoice"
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
            field("HISYour Reference"; Rec."Your Reference") { ApplicationArea = All; }
        }

        addfirst(factboxes)
        {
            part(DocumentFilesFactbox; "CDC Document Files Factbox") { ApplicationArea = All; }
        }
    }

    actions
    {
        addafter(ActivityLog)
        {
            action(HISNewAudit)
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
            actionref(HISNewAudit_Promoted; HISNewAudit) { }
        }
    }
    trigger OnOpenPage()
    var
        CDCContiniaLicenseMgt: Codeunit "CDC Continia License Mgt.";
    begin
        if CDCContiniaLicenseMgt.HasLicenseAccessToDC() then
            CurrPage.DocumentFilesFactbox.Page.SetDocument(Database::"HISGuarantee Statement", 0, Rec."No.", 0, false);
    end;
}
