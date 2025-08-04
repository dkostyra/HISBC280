pageextension 50154 HISTransferOrder extends "Transfer Order"
{
    layout
    {
        addlast(General)
        {
            field(HISWorkStatus; Rec.HISWorkStatus)
            {
                ApplicationArea = All;
            }
        }
        addlast(factboxes)
        {
            part(PSPCommentSheetView; HISTransferOrderCommentFactbox)
            {
                ApplicationArea = all;
                Caption = 'Comments', Comment = 'Bemerkungen';
                Provider = TransferLines;
                UpdatePropagation = Both;
                SubPageLink =
                    "Document No." = field("Document No."),
                    "Line No." = field("Line No.");
            }
        }
        addafter("Transfer-to Contact")
        {
            field("HISShip-to Customer No."; Rec."HISShip-to Customer No.")
            {
                ApplicationArea = All;
                Caption = 'Ship-to Customer No.';
            }
            field("HISShip-to Customer Address"; Rec."HISShip-to Customer Address")
            {
                ApplicationArea = All;
                Caption = 'Ship-to Code';
            }
        }
    }
    actions
    {
        Addafter("F&unctions")
        {
            action(HISHisSetPosNo)
            {
                ApplicationArea = All;
                Caption = 'Do Position Numbering';
                Image = Replan;

                trigger OnAction()
                begin
                    Rec.NumberingPositionNoLines(Rec, true);
                end;
            }
        }
    }
}