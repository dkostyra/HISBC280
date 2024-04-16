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

                trigger OnLookup(var Text: Text): Boolean
                var
                    GLAccountLoc: Record "G/L Account";
                    ItemLoc: Record Item;
                    ResourceLoc: Record Resource;
                    ActualFilter: enum KVSPSAJobBudgetLineType;
                begin
                    if Rec.Getfilter(type) = '' then
                        exit;

                    evaluate(ActualFilter, rec.GetFilter(Type));

                    case actualfilter of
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

                trigger OnValidate()
                begin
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
            field("HISBudget Overhead Level 1 (LCY)"; Rec."HISBudgetOverheadLevel 1 (LCY)")
            {
                ApplicationArea = All;
                Visible = false;

            }
            field("HISBudget Overhead Level 2 (LCY)"; Rec."HISBudgetOverheadLevel 2 (LCY)")
            {
                ApplicationArea = All;
                Visible = false;

            }
            field("HISBudget Administr. Oh. (LCY)"; Rec."HISBudget Administr. Oh. (LCY)")
            {
                ApplicationArea = All;
                Visible = false;

            }
            field("HISBudget Sales Overhead (LCY)"; Rec."HISBudget Sales Overhead (LCY)")
            {
                ApplicationArea = All;
                Visible = false;

            }
            field("HISBudget Risk Overhead (LCY)"; Rec."HISBudget Risk Overhead (LCY)")
            {
                ApplicationArea = All;
                Visible = false;

            }
            field("HISBudget Interest Overhead (LCY)"; Rec."HISBudgetInterestOverhead(LCY)")
            {
                ApplicationArea = All;
                Visible = false;

            }
            field("HISBudget Total Cost w. Oh. (LCY)"; Rec."HISBudgetTotalCost w Oh (LCY)")
            {
                ApplicationArea = All;
                Visible = false;

            }
            field("HISUsg. Overhead Level 1 (LCY)"; Rec."HISUsg. Overhead Level 1 (LCY)")
            {
                ApplicationArea = All;
                Visible = false;

            }
            field("HISUsg. Overhead Level 2 (LCY)"; Rec."HISUsg. Overhead Level 2 (LCY)")
            {
                ApplicationArea = All;
                Visible = false;

            }
            field("HISUsgAdministrationOh(LCY)"; Rec."HISUsgAdministration Oh (LCY)")
            {
                ApplicationArea = All;
                Visible = false;

            }
            field("HISUsg. Sales Overhead (LCY)"; Rec."HISUsg. Sales Overhead (LCY)")
            {
                ApplicationArea = All;
                Visible = false;

            }
            field("HISUsg. Risk Overhead (LCY)"; Rec."HISUsg. Risk Overhead (LCY)")
            {
                ApplicationArea = All;
                Visible = false;

            }
            field("HISUsgInterestOverhead(LCY)"; Rec."HISUsgInterest Overhead (LCY)")
            {
                ApplicationArea = All;
                Visible = false;

            }
            field("HISUsgTotalCostWithOh(LCY)"; Rec."HISUsgTotalCost with Oh. (LCY)")
            {
                ApplicationArea = All;
                Visible = false;

            }
        }
        addafter(TotalPriceLCY)
        {
            field("HISEffort Type Code"; Rec."HISEffort Type Code")
            {
                ApplicationArea = All;
                Visible = false;
            }
        }
    }

    var
        NumberFilter: Text;
        QtyInPostJobShptFilter: Text[30];
        QtyInUnpJobShptFilter: Text[30];

    trigger OnOpenPage()
    begin
        rec.setrange(type);
        SetQtyInUnpJobShptFilter;
        SetQtyInPostJobShptFilter;
    end;

    local procedure SetNumberFilter()
    begin
        Rec.SetFilter("No.", NumberFilter);
        CurrPage.Update();
    end;

    local procedure SetQtyInUnpJobShptFilter()
    begin
        Rec.SetFilter("Qty. in unp. Job Shipment (B)", QtyInUnpJobShptFilter);
        CurrPage.Update();
    end;

    local procedure SetQtyInPostJobShptFilter()
    begin
        Rec.SetFilter("Qty. in post. Job Shipment (B)", QtyInPostJobShptFilter);
        CurrPage.Update();
    end;
}

