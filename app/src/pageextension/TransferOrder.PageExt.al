pageextension 50154 HISTransferOrder extends "Transfer Order"
{
    layout
    {
        modify(KVSKBADispatchPackageSubPage)
        {
            Visible = false;
        }

        addlast(General)
        {
            field(HISWorkStatus; Rec.HISWorkStatus) { ApplicationArea = All; }
        }
        addlast(factboxes)
        {
            part(PSPCommentSheetView; HISTransferOrderCommentFactbox)
            {
                ApplicationArea = All;
                Caption = 'Comments', Comment = 'Bemerkungen';
                Provider = TransferLines;
                SubPageLink =
                    "Document No." = field("Document No."),
                    "Line No." = field("Line No.");
                UpdatePropagation = Both;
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

        addafter(Shipment)
        {
            group(HISShippinginformation)
            {
                Caption = 'Shippinginformation';
                ShowCaption = false;
                group(HISPalletLocation)
                {
                    ShowCaption = false;
                    part(HISPalletallocation; "HISJob Shipment Pallet Line")
                    {
                        ApplicationArea = All;
                        Caption = 'Pallet allocation';
                        SubPageLink = "Document Type" = const("Transfer Order"),
                              "Document No." = field("No.");
                    }
                }
            }
        }
    }
    actions
    {
        addbefore(Dimensions)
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

            action(HISTransferRequestProposal)
            {
                ApplicationArea = All;
                Caption = 'Transfer proposal';
                Image = TransferFunds;
                ToolTip = 'Creates transfer lines based on job budget lines with exported to handyman PSP lines.';

                trigger OnAction()
                var
                    TransferRequestReport: Report "HISTransfer Request Proposal";
                begin
                    TransferRequestReport.SetTransferOrderNo(Rec."No.");
                    TransferRequestReport.Run();
                    CurrPage.Update(false);
                end;
            }
            // Ticket#200188890 Start

            action(HISArchiveTransferOrder)
            {
                ApplicationArea = All;
                Caption = 'Archive Transfer Order';
                Image = Archive;
                ToolTip = 'Manually archives the current transfer order.';

                trigger OnAction()
                var
                    ArchiveTransferOrder: Codeunit HISArchiveTransferOrder;
                    ConfirmMsg: Label 'Do you want to archive transfer order %1?';
                begin
                    if not Confirm(StrSubstNo(ConfirmMsg, Rec."No."), true) then
                        exit;
                    ArchiveTransferOrder.ArchiveTransferOrder(Rec);
                    Message('Transfer order %1 has been archived.', Rec."No.");
                end;
            }

            action(HISTransferOrderArchive)
            {
                ApplicationArea = All;
                Caption = 'Transfer Order Archive';
                Image = Archive;
                RunObject = page HISTransferOrderArchiveList;
                RunPageLink = "No." = field("No.");
                ToolTip = 'Shows archived versions of this transfer order.';
            }
            // Ticket#200188890 End

            group(HISDocumentTextGrp)
            {
                Caption = 'Beginning Text';

                action(HISDocumentTextBegin)
                {
                    ApplicationArea = All;
                    Caption = 'Beginning Text';
                    Image = Text;

                    trigger OnAction()
                    var
                        SalesDocText: Record KVSKBASalesDocumentText;
                        PageSalesDocText: page KVSKBASalesDocumentText;
                    begin
                        SalesDocText.SetRange("Document Type", SalesDocText."Document Type"::"HISTransfer Order");
                        SalesDocText.SetRange("Document No.", Rec."No.");
                        SalesDocText.SetRange("Document Line No.", 0);
                        SalesDocText.SetRange(Position, SalesDocText.Position::"Previous Text");
                        PageSalesDocText.SetTableView(SalesDocText);
                        PageSalesDocText.RunModal();
                    end;
                }
                action(HISDocumentTextEnd)
                {
                    ApplicationArea = All;
                    Caption = 'After Text';
                    Image = Text;

                    trigger OnAction()
                    var
                        SalesDocText: Record KVSKBASalesDocumentText;
                        PageSalesDocText: page KVSKBASalesDocumentText;
                    begin
                        SalesDocText.SetRange("Document Type", SalesDocText."Document Type"::"HISTransfer Order");
                        SalesDocText.SetRange("Document No.", Rec."No.");
                        SalesDocText.SetRange("Document Line No.", 0);
                        SalesDocText.SetRange(Position, SalesDocText.Position::"After Text");
                        PageSalesDocText.SetTableView(SalesDocText);
                        PageSalesDocText.RunModal();
                    end;
                }
            }
        }

        addlast(Category_Prepare)
        {
            group(HISDocTextsPromoted)
            {
                Caption = 'Document Texts';
                actionref(HISDocumentTextBeginRef; HISDocumentTextBegin)
                {
                }
                actionref(HISDocumentTextEndRef; HISDocumentTextEnd)
                {
                }
            }
            actionref(HISHisSetPosNoRef; HISHisSetPosNo)
            {
            }
        }
        addlast(Category_Process)
        {
            actionref(HISTransferRequestProposalRef; HISTransferRequestProposal)
            {
            }
        }
        // Ticket#200188890 Start
        addlast(Category_Report)
        {
            actionref(HISArchiveTransferOrderRef; HISArchiveTransferOrder)
            {
            }
            actionref(HISTransferOrderArchiveRef; HISTransferOrderArchive)
            {
            }
        }
        // Ticket#200188890 End
    }
}