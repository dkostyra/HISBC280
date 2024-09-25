pageextension 50635 "HISOPP Payment Proposal Lines" extends "OPP Payment Proposal Lines"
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
                SubPageLink = "No." = FIELD("Applies-to Doc. No.");
                SubPageView = SORTING("No.");
                Visible = false;
            }
        }
    }

    trigger OnAfterGetCurrRecord()
    begin
        CurrPage.CaptureUI.Page.ClearImage();
    end;
}
