page 50601 "HISJob Forecast Entries"
{
    ApplicationArea = All;
    UsageCategory = Lists;
    Caption = 'Job Forecast Entries';
    Editable = false;
    PageType = List;
    SourceTable = HISJobForecastEntry;

    layout
    {
        area(Content)
        {
            repeater(RepeaterCtrl)
            {
                ShowCaption = false;
                field("Job Forecast No."; Rec."Job Forecast No.")
                {
                    Visible = false;
                }
                field("Job No."; Rec."Job No.") { }
                field(Type; Rec.Type) { }
                field("No."; Rec."No.") { }
                field("Date"; Rec.Date) { }
                field("User ID"; Rec."User ID")
                {
                    Visible = false;
                }
                field("Release Date"; Rec."Release Date") { }
                field("Sales Job Account No."; Rec."Sales Job Account No.") { }
                field("Job Account No."; Rec."Job Account No.") { }
                field("Total EAC"; Rec."Total EAC") { }
                field("Sales Profit EAC"; Rec."Sales Profit EAC") { }
                field("Overhead Level 1 (LCY)"; Rec.OverheadLevel1LCY) { }
                field("Overhead Level 2 (LCY)"; Rec.OverheadLevel2LCY) { }
                field("Administration Overhead (LCY)"; Rec.AdministrationOverheadLCY) { }
                field("HISSales Overhead (LCY)"; Rec.SalesOverheadLCY) { }
                field("Risk Overhead (LCY)"; Rec.RiskOverheadLCY) { }
                field("Interest Overhead (LCY)"; Rec.InterestOverheadLCY) { }
                field("Total Cost with Overhead (LCY)"; Rec.TotalCostWithOverheadLCY) { }
                field("Shortcut Dimension 1 Code"; Rec."Shortcut Dimension 1 Code")
                {
                    Visible = false;
                }
                field("Shortcut Dimension 2 Code"; Rec."Shortcut Dimension 2 Code")
                {
                    Visible = false;
                }
                field("Dimension Set ID"; Rec."Dimension Set ID")
                {
                    Visible = false;
                }
                field("Latest Version"; Rec."Latest Version")
                {
                    Visible = false;
                }
                field("Entry No."; Rec."Entry No.") { }
            }
        }
        area(FactBoxes)
        {
            systempart(Links; Links)
            {
                Visible = false;
            }
            systempart(Notes; Notes)
            {
                Visible = false;
            }
        }
    }
}