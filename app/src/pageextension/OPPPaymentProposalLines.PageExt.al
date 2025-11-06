pageextension 50635 HISOPPPaymentProposalLines extends "OPP Payment Proposal Lines"
{
    layout
    {
        addafter("Shortcut Dimension 2 Code")
        {
            field("HISGuarantee Statement No."; Rec."HISGuarantee Statement No.")
            {
                ApplicationArea = All;
                Editable = false;
                Visible = false;
            }
            field("HISGuarantee Statement Status"; Rec."HISGuarantee Statement Status")
            {
                ApplicationArea = All;
                Editable = false;
                Visible = false;
            }
        }
        addfirst(FactBoxes)
        {
            part(CaptureUI; HISCDCClientAddinPostInv)
            {
                ApplicationArea = All;
                Caption = 'Document';
                SubPageLink = "No." = field("Applies-to Doc. No.");
                SubPageView = sorting("No.");
                Visible = false;
                UpdatePropagation = Both;
            }
        }
    }

    trigger OnAfterGetCurrRecord()
    var
        PurchInvHeader: Record "Purch. Inv. Header";
    begin
        if Rec."Applies-to Doc. Type" = Rec."Applies-to Doc. Type"::Invoice then
            if PurchInvHeader.Get(rec."Applies-to Doc. No.") then begin
                CurrPage.CaptureUI.Page.ClearImage();
                CurrPage.CaptureUI.Page.SetRecord(PurchInvHeader);
                CurrPage.CaptureUI.Page.UpdateImage();
            end;
    end;
}
