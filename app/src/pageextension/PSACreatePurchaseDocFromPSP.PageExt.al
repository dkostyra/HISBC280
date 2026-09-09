// ---------------------------------------------------------------
// HÖRMANN INFORMATIONSSYSTEME GmbH
// ---------------------------------------------------------------
// Date        Dev     Ticket      Description
// ---------------------------------------------------------------
// 2026-03-25  AnMa    200152384   Vorgabewert für Feld "Verwendung der Lagerortadresse" aus Projekt Einrichtung

pageextension 50262 HISPSACreatePurchaseDocFromPSP extends KVSPSACreatePurchaseDocFromPSP
{
    layout
    {
        modify(ShipToJobAdressCtrl)
        {
            Description = 'KVS/HIS: Visible FALSE';
            Visible = false;
        }
        modify(PurchaseByVendor)
        {
            Description = 'KVS Enabled, visible, Editable FALSE, hide value true';
            Editable = false;
            Enabled = false;
            HideValue = true;
            Visible = false;
        }
        addafter(No)
        {
            field("HISVariant Code"; Rec."Variant Code") { ApplicationArea = All; }
            field("HISVendor Item No."; Rec."HISVendor Item No.") { ApplicationArea = All; }
            field("HISCustomer Reference"; Rec."HISCustomer Reference")
            {
                ApplicationArea = All;
                Description = 'HIS';
            }
        }
        addafter(PurchaseByVendor)
        {
            field(HISPurchaseByVendor; PurchaseByVendor)
            {
                ApplicationArea = All;
                Caption = 'Purchase By Vendor';
                TableRelation = Vendor;

                trigger OnValidate()
                begin
                    Rec.Validate("Purchase By Vendor", PurchaseByVendor);
                end;
            }
            field("HISShip-to Vendor No."; Rec."HISShip-to Vendor No.") { ApplicationArea = All; }
            field("HISShip-to Vendor Address"; Rec."HISShip-to Vendor Address") { ApplicationArea = All; }
            field("HISShip-to Customer No."; Rec."HISShip-to Customer No.") { ApplicationArea = All; }
            field("HISShip-to Customer Address"; Rec."HISShip-to Customer Address") { ApplicationArea = All; }
            field("HISShip-to Job Address"; Rec."HISShip-to Job Address") { ApplicationArea = All; }
            field(HISShipmentMethodCode; Rec.HISShipmentMethodCode) { ApplicationArea = All; }
            field("HISRequested Receipt Date"; Rec."HISRequested Receipt Date") { ApplicationArea = All; }
        }
        addafter(Description)
        {
            field("HISDescription 2"; Rec."Description 2") { ApplicationArea = All; }
        }
        addafter(TotalCostLCY)
        {
            field(HISBudgetOverheadLevel1LCY; Rec.HISBudgetOverheadLevel1LCY) { ApplicationArea = All; }
            field(HISBudgetOverheadLevel2LCY; Rec.HISBudgetOverheadLevel2LCY) { ApplicationArea = All; }
            field(HISBudgetAdministrationOhLCY; Rec.HISBudgetAdministrationOhLCY) { ApplicationArea = All; }
            field(HISBudgetSalesOverheadLCY; Rec.HISBudgetSalesOverheadLCY) { ApplicationArea = All; }
            field(HISBudgetRiskOverheadLCY; Rec.HISBudgetRiskOverheadLCY) { ApplicationArea = All; }
            field(HISBudgetInterestOverheadLCY; Rec.HISBudgetInterestOverheadLCY) { ApplicationArea = All; }
            field(HISBudgetTotalCostWithOhL1LCY; Rec.HISBudgetTotalCostWithOhL1LCY) { ApplicationArea = All; }
            field(HISBudgetTotalCostWithOhL2LCY; Rec.HISBudgetTotalCostWithOhL2LCY) { ApplicationArea = All; }
            field(HISUsageOverheadLevel1LCY; Rec.HISUsageOverheadLevel1LCY) { ApplicationArea = All; }
            field(HISUsageOverheadLevel2LCY; Rec.HISUsageOverheadLevel2LCY) { ApplicationArea = All; }
            field(HISUsgAdministrationOhLCY; Rec.HISUsageAdministrationOhLCY) { ApplicationArea = All; }
            field(HISUsageSalesOverheadLCY; Rec.HISUsageSalesOverheadLCY) { ApplicationArea = All; }
            field(HISUsageRiskOverheadLCY; Rec.HISUsageRiskOverheadLCY) { ApplicationArea = All; }
            field(HISUsageInterestOverheadLCY; Rec.HISUsageInterestOverheadLCY) { ApplicationArea = All; }
            field(HISUsageTotalCostWithOhL1LCY; Rec.HISUsageTotalCostWithOhL1LCY) { ApplicationArea = All; }
            field(HISUsageTotalCostWithOhL2LCY; Rec.HISUsageTotalCostWithOhL2LCY) { ApplicationArea = All; }
        }
        addafter(Active)
        {
            field(HISEffortTypeCode; Rec.HISEffortTypeCode)
            {
                ApplicationArea = All;
                Visible = false;
            }
        }
    }

    trigger OnOpenPage()
    var
        JobSetup: Record "Jobs Setup";
    begin
        Rec.SetFilter("No.", '<>%1', '');

        // Start HIS Ticket#200152384
        JobSetup.Get();

        if JobSetup."HISUse Ship-to Location Addr." then
            GlobalCreateJobPurchParameters."Ship-To Location Address" := JobSetup."HISUse Ship-to Location Addr.";
        // Stop HIS Ticket#200152384            
    end;

    trigger OnAfterGetRecord()
    begin
        PurchaseByVendor := Rec."Purchase By Vendor";
    end;

    var
        PurchaseByVendor: Code[20];
}
