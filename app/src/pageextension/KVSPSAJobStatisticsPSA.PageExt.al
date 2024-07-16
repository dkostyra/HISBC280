pageextension 50192 "HISKVSPSAJob Statistics PSA" extends "KVSPSAJob Statistics PSA"
{
    // TODO Forecast: Pberlegen, ob ein eigener Reiter Sinn ergibt, um die Werte mit Forecast abzubilden.
    // die Rollierende Planung ändert hier in der statistik vielleicht auch schon etwas und zeigt hochgerechneten Fortschritt an - dann wäre hier gar nichts mehr zu machen.
    layout
    {
        addafter(BudgetLCY)
        {
            field(HISForecastTotalCostLCY; HISForecastTotalCostLCY)
            {
                ApplicationArea = All;
                AutoFormatType = 1;
                Caption = 'Forecast Total Cost (LCY)';
                Editable = false;
                ToolTip = 'This value will not be used in the progress calculation.';
            }
        }
        addafter(Control5025970)
        {
            field(HISControl50002; Text000)
            {
                ApplicationArea = All;
                Visible = false;
            }
        }
        addafter(Control5025972)
        {
            field(HISControl50001; Text000)
            {
                ApplicationArea = All;
                Visible = false;
            }
        }
        addafter(Control5025974)
        {
            field(HISControl50003; Text000)
            {
                ApplicationArea = All;
                Visible = false;
            }
        }
    }
    trigger OnAfterGetRecord()
    begin
        HISJobProgress := GetJobProgressFromPSPLine();
    end;

    var
        HISForecastTotalCostLCY: Decimal;
        HISJobProgress, HISJobUsageTotalCost : Decimal;
        Text000: Label '--------------';

    local procedure GetJobProgressFromPSPLine(): Decimal
    var
        KVSPSAJobPSPLine: Record KVSPSAJobPSPLine;
    begin
        KVSPSAJobPSPLine.Reset();
        KVSPSAJobPSPLine.SetRange("Job No.", Rec."No.");
        KVSPSAJobPSPLine.SetRange(Active, true);
        KVSPSAJobPSPLine.SetRange(Type, KVSPSAJobPSPLine.Type::"Work Package");
        KVSPSAJobPSPLine.CalcSums(HISTotalCostLCYFC);
        HISForecastTotalCostLCY := KVSPSAJobPSPLine.HISTotalCostLCYFC;
        if HISForecastTotalCostLCY = 0 then
            exit(0);
        exit(HISJobUsageTotalCost / HISForecastTotalCostLCY * 100);
    end;
}
