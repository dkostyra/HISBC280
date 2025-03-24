pageextension 50242 HISItemAvailByLocation extends "Item Avail. by Location Lines"
{
    layout
    {
        addafter("Item.Inventory")
        {
            field("Job demand"; JobDemand)
            {
                ApplicationArea = All;
                Caption = 'Job demand';
                DecimalPlaces = 0 : 5;
                ToolTip = 'Shows remaining quantity of active Job Budget Lines.';
                Editable = false;
                trigger OnDrillDown()
                begin
                    SetItemFilter();
                    ShowJobBudgetLines(Item, LocationCode);
                end;
            }
        }
    }
    trigger OnAfterGetRecord()
    begin
        JobDemand := CalcJobDemand(Item."No.", LocationCode);
    end;

    local procedure CalcJobDemand(ItemNo: Code[20]; LocationCode: Code[20]): Decimal
    var
        JobBudgetLine: Record "KVSPSA Job Budget Line";
    begin
        JobBudgetLine.SetRange(Active, true);
        JobBudgetLine.SetRange(Type, enum::KVSPSAJobBudgetLineType::Item);
        JobBudgetLine.SetRange("No.", ItemNo);
        JobBudgetLine.SetRange("Location Code", LocationCode);
        JobBudgetLine.CalcSums("Qty. to Complete");
        exit(JobBudgetLine."Qty. to Complete");

    end;

    local procedure ShowJobBudgetLines(Item: Record Item; LocationCode: Code[20])
    var
        JobBudgetLine: Record "KVSPSA Job Budget Line";
    begin
        JobBudgetLine.SetRange(Active, true);
        JobBudgetLine.SetRange(Type, enum::KVSPSAJobBudgetLineType::Item);
        JobBudgetLine.SetRange("No.", Item."No.");
        JobBudgetLine.SetRange("Location Code", LocationCode);
        Page.RunModal(Page::KVSPSAJobBudgetList, JobBudgetLine);
    end;

    var
        JobDemand: Decimal;
}
