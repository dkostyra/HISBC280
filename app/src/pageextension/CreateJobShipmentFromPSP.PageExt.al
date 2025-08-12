pageextension 50249 HISCreateJobShipmentFromPSP extends KVSPSACreateJobShipmentFromPSP
{
    layout
    {
        addafter(TypeFilterCtrl)
        {
            field(HISNumberFilter; NumberFilter)
            {
                ApplicationArea = All;
                Caption = 'No. Filter';

                trigger OnValidate()
                begin
                    SetNumberFilter();
                end;

                trigger OnLookup(var Text: Text): Boolean
                var
                    GLAccountLoc: Record "G/L Account";
                    ItemLoc: Record Item;
                    ResourceLoc: Record Resource;
                    ActualFilter: Enum KVSPSAJobBudgetLineType;
                begin
                    if Rec.GetFilter(Type) = '' then
                        exit;

                    Evaluate(ActualFilter, Rec.GetFilter(Type));

                    case ActualFilter of
                        Enum::KVSPSAJobBudgetLineType::Resource:

                            if Page.RunModal(Page::"Resource List", ResourceLoc) = Action::LookupOK then
                                NumberFilter := Text + ResourceLoc."No.";
                        Enum::KVSPSAJobBudgetLineType::Item:

                            if Page.RunModal(Page::"Item List", ItemLoc) = Action::LookupOK then
                                NumberFilter := Text + ItemLoc."No.";
                        Enum::KVSPSAJobBudgetLineType::"G/L Account":

                            if Page.RunModal(Page::"G/L Account List", GLAccountLoc) = Action::LookupOK then
                                NumberFilter := Text + GLAccountLoc."No.";
                    end;
                    SetNumberFilter();
                end;
            }
            field(HISQtyInUnpJobShptFilter; QtyInUnpJobShptFilter)
            {
                ApplicationArea = All;
                Caption = 'Qty. in unp. Job Shipment Filter';

                trigger OnValidate()
                begin
                    SetQtyInUnpJobShptFilter();
                end;
            }
            field(HISQtyInPostJobShptFilter; QtyInPostJobShptFilter)
            {
                ApplicationArea = All;
                Caption = 'Qty. in post. Job Shipment Filter';

                trigger OnValidate()
                begin
                    SetQtyInPostJobShptFilter();
                end;
            }
        }
        addafter(TotalCostLCY)
        {
            field(HISBudgetOverheadLevel1LCY; Rec.HISBudgetOverheadLevel1LCY)
            {
                ApplicationArea = All;
                Visible = false;
            }
            field(HISBudgetOverheadLevel2LCY; Rec.HISBudgetOverheadLevel2LCY)
            {
                ApplicationArea = All;
                Visible = false;
            }
            field(HISBudgetAdministrationOhLCY; Rec.HISBudgetAdministrationOhLCY)
            {
                ApplicationArea = All;
                Visible = false;
            }
            field(HISBudgetSalesOverheadLCY; Rec.HISBudgetSalesOverheadLCY)
            {
                ApplicationArea = All;
                Visible = false;
            }
            field(HISBudgetRiskOverheadLCY; Rec.HISBudgetRiskOverheadLCY)
            {
                ApplicationArea = All;
                Visible = false;
            }
            field(HISBudgetInterestOverheadLCY; Rec.HISBudgetInterestOverheadLCY)
            {
                ApplicationArea = All;
                Visible = false;
            }
            field(HISBudgetTotalCostWithOhL1LCY; Rec.HISBudgetTotalCostWithOhL1LCY)
            {
                ApplicationArea = All;
                Visible = false;
            }
            field(HISBudgetTotalCostWithOhL2LCY; Rec.HISBudgetTotalCostWithOhL2LCY)
            {
                ApplicationArea = All;
                Visible = false;
            }
            field(HISUsageOverheadLevel1LCY; Rec.HISUsageOverheadLevel1LCY)
            {
                ApplicationArea = All;
                Visible = false;
            }
            field(HISUsageOverheadLevel2LCY; Rec.HISUsageOverheadLevel2LCY)
            {
                ApplicationArea = All;
                Visible = false;
            }
            field(HISUsgAdministrationOhLCY; Rec.HISUsageAdministrationOhLCY)
            {
                ApplicationArea = All;
                Visible = false;
            }
            field(HISUsageSalesOverheadLCY; Rec.HISUsageSalesOverheadLCY)
            {
                ApplicationArea = All;
                Visible = false;
            }
            field(HISUsageRiskOverheadLCY; Rec.HISUsageRiskOverheadLCY)
            {
                ApplicationArea = All;
                Visible = false;
            }
            field(HISUsageInterestOverheadLCY; Rec.HISUsageInterestOverheadLCY)
            {
                ApplicationArea = All;
                Visible = false;
            }
            field(HISUsageTotalCostWithOhL1LCY; Rec.HISUsageTotalCostWithOhL1LCY)
            {
                ApplicationArea = All;
                Visible = false;
            }
            field(HISUsageTotalCostWithOhL2LCY; Rec.HISUsageTotalCostWithOhL2LCY)
            {
                ApplicationArea = All;
                Visible = false;
            }
        }
        addafter(TotalPriceLCY)
        {
            field(HISEffortTypeCode; Rec.HISEffortTypeCode)
            {
                ApplicationArea = All;
                Visible = false;
            }
        }
        addafter(Description)
        {
            field(HISStepCode; Rec."Step Code")
            {
                ApplicationArea = All;
                Editable = false;
            }
            field(HISStepDescription; Rec.HISStepDescription) { ApplicationArea = All; }
        }
    }

    trigger OnOpenPage()
    begin
        Rec.SetRange(Type);
        SetQtyInUnpJobShptFilter();
        SetQtyInPostJobShptFilter();
    end;

    var
        NumberFilter: Text;
        QtyInPostJobShptFilter: Text[30];
        QtyInUnpJobShptFilter: Text[30];

    local procedure SetNumberFilter()
    begin
        Rec.SetFilter("No.", NumberFilter);
        CurrPage.Update();
    end;

    local procedure SetQtyInPostJobShptFilter()
    begin
        Rec.SetFilter("Qty. in post. Job Shipment (B)", QtyInPostJobShptFilter);
        CurrPage.Update();
    end;

    local procedure SetQtyInUnpJobShptFilter()
    begin
        Rec.SetFilter("Qty. in unp. Job Shipment (B)", QtyInUnpJobShptFilter);
        CurrPage.Update();
    end;
}
