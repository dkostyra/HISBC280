#pragma warning disable AL0432 // TODO RollingPlanning
tableextension 50165 HISKVSPSAJobForecastLine extends "KVSPSAJob Forecast Line"
#pragma warning restore AL0432
{
    fields
    {
        field(50001; "HISShortcut Dimension 1 Code"; Code[20])
        {
            Caption = 'Shortcut Dimension 1 Code', locked = True;
            DataClassification = CustomerContent;
            ObsoleteReason = 'Unused';
            ObsoleteState = Pending;
        }
        field(50002; "HISShortcut Dimension 2 Code"; Code[20])
        {
            Caption = 'Shortcut Dimension 2 Code', locked = True;
            DataClassification = CustomerContent;
            ObsoleteReason = 'Unused';
            ObsoleteState = Pending;
        }
        field(50500; HISFCOverheadLevel1LCY; Decimal)
        {
            Caption = 'Forecast Overhead Level 1 (LCY)', locked = True;
            DataClassification = CustomerContent;
            ObsoleteReason = 'Unused';
            ObsoleteState = Pending;
        }
        field(50501; HISFCOverheadLevel2LCY; Decimal)
        {
            Caption = 'Forecast Overhead Level 2 (LCY)', locked = True;
            DataClassification = CustomerContent;
            ObsoleteReason = 'Unused';
            ObsoleteState = Pending;
        }
        field(50502; HISFCAdministrationOhLCY; Decimal)
        {
            Caption = 'Forecast Administration Overhead (LCY)', locked = True;
            DataClassification = CustomerContent;
            ObsoleteReason = 'Unused';
            ObsoleteState = Pending;
        }
        field(50503; HISFCSalesOverheadLCY; Decimal)
        {
            Caption = 'Forecast Sales Overhead (LCY)', locked = True;
            DataClassification = CustomerContent;
            ObsoleteReason = 'Unused';
            ObsoleteState = Pending;
        }
        field(50504; HISFCRiskOverheadLCY; Decimal)
        {
            Caption = 'Forecast Risk Overhead (LCY)', locked = True;
            DataClassification = CustomerContent;
            ObsoleteReason = 'Unused';
            ObsoleteState = Pending;
        }
        field(50505; HISFCInterestOverheadLCY; Decimal)
        {
            Caption = 'Forecast Interest Overhead (LCY)', locked = True;
            DataClassification = CustomerContent;
            ObsoleteReason = 'Unused';
            ObsoleteState = Pending;
        }
        field(50509; HISFCTotalCostWithOhLCY; Decimal)
        {
            Caption = 'Forecast Total Cost including Overhead (LCY)', locked = True;
            DataClassification = CustomerContent;
            ObsoleteReason = 'Unused';
            ObsoleteState = Pending;
        }
        field(50601; "HISJob Account No."; Code[20])
        {
            Caption = 'Job Account No.', locked = True;
            DataClassification = CustomerContent;
            ObsoleteReason = 'Unused';
            ObsoleteState = Pending;
        }
        field(50602; "HISSales Job Account No."; Code[20])
        {
            Caption = 'Sales Job Account No.', locked = True;
            DataClassification = CustomerContent;
            ObsoleteReason = 'Unused';
            ObsoleteState = Pending;
        }
        field(50610; "HISEffort Range Code"; Code[20])
        {
            Caption = 'Effort Range Code', locked = True;
            DataClassification = CustomerContent;
            ObsoleteReason = 'Unused';
            ObsoleteState = Pending;
        }
    }
}