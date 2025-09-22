pageextension 50298 HISPostedTransferShptSubform extends "Posted Transfer Shpt. Subform"
{
    layout
    {
        addbefore("Item No.")
        {
            field("HISPosition No."; Rec."HISPosition No.") { ApplicationArea = All; }
        }
    }
    actions
    {
        addfirst("&Line")
        {
            group(HISDocumentTextGrp)
            {
                Caption = 'Document Texts';

                action(HISDocumentTextBegin)
                {
                    ApplicationArea = All;
                    Caption = 'Beginning Text';
                    Image = Text;

                    trigger OnAction()
                    var
                        SalesDocText: Record KVSKBAPostedSalesDocumentText;
                        PageSalesDocText: page KVSKBAPostedSalesDocumentText;
                    begin
                        SalesDocText.SetRange("Document Type", SalesDocText."Document Type"::Shipment);
                        SalesDocText.SetRange("Document No.", Rec."Document No.");
                        SalesDocText.SetRange("Document Line No.", Rec."Line No.");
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
                        SalesDocText: Record KVSKBAPostedSalesDocumentText;
                        PageSalesDocText: page KVSKBAPostedSalesDocumentText;
                    begin
                        SalesDocText.SetRange("Document Type", SalesDocText."Document Type"::Shipment);
                        SalesDocText.SetRange("Document No.", Rec."Document No.");
                        SalesDocText.SetRange("Document Line No.", Rec."Line No.");
                        SalesDocText.SetRange(Position, SalesDocText.Position::"After Text");
                        PageSalesDocText.SetTableView(SalesDocText);
                        PageSalesDocText.RunModal();
                    end;
                }
            }
        }
    }
}
