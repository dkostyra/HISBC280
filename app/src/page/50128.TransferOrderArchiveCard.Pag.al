// ---------------------------------------------------------------
// HÖRMANN INFORMATIONSSYSTEME GmbH
// ---------------------------------------------------------------
// Date        Dev     Ticket      Description
// ---------------------------------------------------------------
// 2026-08-26  DK      200188890   Umlagerungsauftragsarchiv
page 50128 HISTransferOrderArchiveCard
{
    ApplicationArea = All;
    Caption = 'Transfer Order Archive';
    Editable = false;
    PageType = Document;
    SourceTable = HISTransferOrderArchiveHeader;
    UsageCategory = History;


    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General';
                field("No."; Rec."No.") { ApplicationArea = All; }
                field("Version No."; Rec."Version No.") { ApplicationArea = All; }
                field("Archived Date"; Rec."Archived Date") { ApplicationArea = All; }
                field("Archived By"; Rec."Archived By") { ApplicationArea = All; }
                field(Status; Rec.Status) { ApplicationArea = All; }
                field(HISWorkStatus; Rec.HISWorkStatus) { ApplicationArea = All; }
                field("Assigned User ID"; Rec."Assigned User ID") { ApplicationArea = All; }
                field("Posting Date"; Rec."Posting Date") { ApplicationArea = All; }
                field("Shipment Date"; Rec."Shipment Date") { ApplicationArea = All; }
                field("Receipt Date"; Rec."Receipt Date") { ApplicationArea = All; }
                field("No. Series"; Rec."No. Series") { ApplicationArea = All; }
                field("Last Shipment No."; Rec."Last Shipment No.") { ApplicationArea = All; }
                field("Last Receipt No."; Rec."Last Receipt No.") { ApplicationArea = All; }
            }
            group(TransferFrom)
            {
                Caption = 'Transfer-from';
                field("Transfer-from Code"; Rec."Transfer-from Code") { ApplicationArea = All; }
                field("Transfer-from Name"; Rec."Transfer-from Name") { ApplicationArea = All; }
                field("Transfer-from Name 2"; Rec."Transfer-from Name 2") { ApplicationArea = All; }
                field("Transfer-from Address"; Rec."Transfer-from Address") { ApplicationArea = All; }
                field("Transfer-from Address 2"; Rec."Transfer-from Address 2") { ApplicationArea = All; }
                field("Transfer-from Post Code"; Rec."Transfer-from Post Code") { ApplicationArea = All; }
                field("Transfer-from City"; Rec."Transfer-from City") { ApplicationArea = All; }
                field("Transfer-from County"; Rec."Transfer-from County") { ApplicationArea = All; }
                field("Trsf.-from Country/Region Code"; Rec."Trsf.-from Country/Region Code") { ApplicationArea = All; }
                field("Transfer-from Contact"; Rec."Transfer-from Contact") { ApplicationArea = All; }
            }
            group(TransferTo)
            {
                Caption = 'Transfer-to';
                field("Transfer-to Code"; Rec."Transfer-to Code") { ApplicationArea = All; }
                field("Transfer-to Name"; Rec."Transfer-to Name") { ApplicationArea = All; }
                field("Transfer-to Name 2"; Rec."Transfer-to Name 2") { ApplicationArea = All; }
                field("Transfer-to Address"; Rec."Transfer-to Address") { ApplicationArea = All; }
                field("Transfer-to Address 2"; Rec."Transfer-to Address 2") { ApplicationArea = All; }
                field("Transfer-to Post Code"; Rec."Transfer-to Post Code") { ApplicationArea = All; }
                field("Transfer-to City"; Rec."Transfer-to City") { ApplicationArea = All; }
                field("Transfer-to County"; Rec."Transfer-to County") { ApplicationArea = All; }
                field("Trsf.-to Country/Region Code"; Rec."Trsf.-to Country/Region Code") { ApplicationArea = All; }
                field("Transfer-to Contact"; Rec."Transfer-to Contact") { ApplicationArea = All; }
                field("HISShip-to Customer No."; Rec."HISShip-to Customer No.") { ApplicationArea = All; }
                field("HISShip-to Customer Address"; Rec."HISShip-to Customer Address") { ApplicationArea = All; }
                field("HISShipping Contact"; Rec."HISShipping Contact") { ApplicationArea = All; }
            }
            group(Shipment)
            {
                Caption = 'Shipment';
                field("In-Transit Code"; Rec."In-Transit Code") { ApplicationArea = All; }
                field("Shipping Agent Code"; Rec."Shipping Agent Code") { ApplicationArea = All; }
                field("Shipping Agent Service Code"; Rec."Shipping Agent Service Code") { ApplicationArea = All; }
                field("Shipping Time"; Rec."Shipping Time") { ApplicationArea = All; }
                field("Shortcut Dimension 1 Code"; Rec."Shortcut Dimension 1 Code") { ApplicationArea = All; }
                field("Shortcut Dimension 2 Code"; Rec."Shortcut Dimension 2 Code") { ApplicationArea = All; }
            }
            part(Lines; HISTransferOrderArchiveSubform)
            {
                ApplicationArea = All;
                Caption = 'Lines';
                SubPageLink = "Document No." = field("No."),
                              "Version No." = field("Version No.");
            }
        }
        area(FactBoxes)
        {
            systempart(Links; Links)
            {
                Visible = true;
            }
            systempart(Notes; Notes)
            {
                Visible = true;
            }
        }
    }


}
