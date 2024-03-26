pageextension 50192 "HISKVSPSAJob Statistics PSA" extends "KVSPSAJob Statistics PSA"
{
    // TODO : Pberlegen, ob ein eigener Reiter Sinn ergibt, um die Werte mit Forecast abzubilden.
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
                ToolTip = 'This value will not be used in the progress calculation.';
                Editable = false;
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
        HISJobProgress := GetJobProgressFromPSPLine;
    end;

    var
        HISJobProgress, HISJobUsageTotalCost : Decimal;
        HISForecastTotalCostLCY: Decimal;
        Text000: Label '--------------';

    local procedure GetJobProgressFromPSPLine(): Decimal
    var
        KVSPSAJobPSPLine: Record KVSPSAJobPSPLine;
    begin
        KVSPSAJobPSPLine.Reset;
        KVSPSAJobPSPLine.SetRange("Job No.", Rec."No.");
        KVSPSAJobPSPLine.SetRange(Active, true);
        KVSPSAJobPSPLine.SetRange(Type, KVSPSAJobPSPLine.Type::"Work Package");
        KVSPSAJobPSPLine.CalcSums("HISTotal Cost (LCY) FC");
        HISForecastTotalCostLCY := KVSPSAJobPSPLine."HISTotal Cost (LCY) FC";
        if HISForecastTotalCostLCY = 0 then begin
            exit(0);
        end;
        exit(HISJobUsageTotalCost / HISForecastTotalCostLCY * 100);
    end;

}
