page 50123 HISErrorLogForecastBatch
{
    ApplicationArea = All;
    Caption = 'Error Log Forecast Batch', Comment = 'Fehlerprotokoll Prognosestapel';
    PageType = List;
    Editable = false;
    SourceTable = HISErrorLogForecastBatch;
    UsageCategory = Lists;

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field(SystemCreatedAt; Rec.SystemCreatedAt)
                {
                    ToolTip = ' ', Locked = true;
                }
                field("Job No."; Rec."Job No.")
                {
                    ToolTip = ' ', Locked = true;
                }
                field("Last Error Code"; Rec."Last Error Code")
                {
                    ToolTip = ' ', Locked = true;
                }
                field("Last Error Stack"; Rec."Last Error Stack")
                {
                    ToolTip = ' ', Locked = true;
                }
                field("Last Error Text"; Rec."Last Error Text")
                {
                    ToolTip = ' ', Locked = true;
                }
            }
        }
    }
}
