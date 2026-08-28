// ---------------------------------------------------------------
// HÖRMANN INFORMATIONSSYSTEME GmbH
// ---------------------------------------------------------------
// Date        Dev     Ticket      Description
// ---------------------------------------------------------------
// 2026-08-26  DK      200188890   Umlagerungsauftragsarchiv
page 50129 HISTransferOrderArchiveSubform
{
    ApplicationArea = All;
    Caption = 'Transfer Order Archive Lines';
    Editable = false;
    PageType = ListPart;
    SourceTable = HISTransferOrderArchiveLine;

    layout
    {
        area(Content)
        {
            repeater(Lines)
            {
                field("Line No."; Rec."Line No.") { ApplicationArea = All; Visible = false; }
                field("HISPosition No."; Rec."HISPosition No.") { ApplicationArea = All; }
                field("Item No."; Rec."Item No.") { ApplicationArea = All; }
                field(Description; Rec.Description) { ApplicationArea = All; }
                field("Description 2"; Rec."Description 2") { ApplicationArea = All; Visible = false; }
                field("Variant Code"; Rec."Variant Code") { ApplicationArea = All; }
                field(Quantity; Rec.Quantity) { ApplicationArea = All; }
                field("Unit of Measure Code"; Rec."Unit of Measure Code") { ApplicationArea = All; }
                field("Qty. to Ship"; Rec."Qty. to Ship") { ApplicationArea = All; }
                field("Qty. Shipped"; Rec."Qty. Shipped") { ApplicationArea = All; }
                field("Qty. to Receive"; Rec."Qty. to Receive") { ApplicationArea = All; }
                field("Qty. Received"; Rec."Qty. Received") { ApplicationArea = All; }
                field("Shipment Date"; Rec."Shipment Date") { ApplicationArea = All; }
                field("Receipt Date"; Rec."Receipt Date") { ApplicationArea = All; }
                field("Transfer-from Code"; Rec."Transfer-from Code") { ApplicationArea = All; Visible = false; }
                field("Transfer-to Code"; Rec."Transfer-to Code") { ApplicationArea = All; Visible = false; }
                field("Shortcut Dimension 1 Code"; Rec."Shortcut Dimension 1 Code") { ApplicationArea = All; }
                field("Shortcut Dimension 2 Code"; Rec."Shortcut Dimension 2 Code") { ApplicationArea = All; }
                field("Shipping Agent Code"; Rec."Shipping Agent Code") { ApplicationArea = All; Visible = false; }
                field("Shipping Agent Service Code"; Rec."Shipping Agent Service Code") { ApplicationArea = All; Visible = false; }
                field(KVSPSAJobNo; Rec.KVSPSAJobNo) { ApplicationArea = All; }
                field(KVSPSAWorkPackageCode; Rec.KVSPSAWorkPackageCode) { ApplicationArea = All; Visible = false; }
                field(KVSPSAPhaseCode; Rec.KVSPSAPhaseCode) { ApplicationArea = All; Visible = false; }
                field(KVSPSATaskCode; Rec.KVSPSATaskCode) { ApplicationArea = All; Visible = false; }
                field(KVSPSAStepCode; Rec.KVSPSAStepCode) { ApplicationArea = All; Visible = false; }
                field(KVSPSABudgetLineNo; Rec.KVSPSABudgetLineNo) { ApplicationArea = All; Visible = false; }
                field("HISKVSPSATo-Do No."; Rec."HISKVSPSATo-Do No.") { ApplicationArea = All; }
                field("HISShip-to Customer No."; Rec."HISShip-to Customer No.") { ApplicationArea = All; Visible = false; }
                field("HISShip-to Address Code"; Rec."HISShip-to Address Code") { ApplicationArea = All; Visible = false; }
                field("HISError/Notice"; Rec."HISError/Notice") { ApplicationArea = All; Visible = false; }
            }
        }
    }
}
