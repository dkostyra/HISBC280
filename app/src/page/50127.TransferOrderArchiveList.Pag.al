// ---------------------------------------------------------------
// HÖRMANN INFORMATIONSSYSTEME GmbH
// ---------------------------------------------------------------
// Date        Dev     Ticket      Description
// ---------------------------------------------------------------
// 2026-08-26  DK      200188890   Umlagerungsauftragsarchiv
page 50127 HISTransferOrderArchiveList
{
    ApplicationArea = All;
    Caption = 'Transfer Order Archive';
    CardPageId = HISTransferOrderArchiveCard;
    Editable = false;
    PageType = List;
    SourceTable = HISTransferOrderArchiveHeader;
    UsageCategory = History;

    layout
    {
        area(Content)
        {
            repeater(Lines)
            {
                field("No."; Rec."No.") { ApplicationArea = All; }
                field("Version No."; Rec."Version No.") { ApplicationArea = All; }
                field("Archived Date"; Rec."Archived Date") { ApplicationArea = All; }
                field("Archived By"; Rec."Archived By") { ApplicationArea = All; }
                field("Transfer-from Code"; Rec."Transfer-from Code") { ApplicationArea = All; }
                field("Transfer-to Code"; Rec."Transfer-to Code") { ApplicationArea = All; }
                field(HISWorkStatus; Rec.HISWorkStatus) { ApplicationArea = All; }
                field(Status; Rec.Status) { ApplicationArea = All; }
                field("Shipment Date"; Rec."Shipment Date") { ApplicationArea = All; }
                field("Receipt Date"; Rec."Receipt Date") { ApplicationArea = All; }
                field("HISShip-to Customer No."; Rec."HISShip-to Customer No.") { ApplicationArea = All; }
            }
        }
    }
}
