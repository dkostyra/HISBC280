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
            }
        }
    }

    trigger OnAfterGetCurrRecord()
    begin
        CurrPage.CaptureUI.Page.ClearImage();
        CurrPage.CaptureUI.Page.SetRecord(Rec);
        CurrPage.CaptureUI.Page.UpdateImage();
    end;
}
