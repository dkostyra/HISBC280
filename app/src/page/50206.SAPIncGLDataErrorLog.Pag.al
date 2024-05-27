page 50206 "HISSAP Inc. G/L Data Error Log"
{
    ApplicationArea = All;
    UsageCategory = ReportsAndAnalysis;
    AutoSplitKey = true;
    Caption = 'SAP Inc. G/L Data Error Log';
    DeleteAllowed = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = List;
    SourceTable = "HISSAP Inc. G/L Data Error Log";

    layout
    {
        area(Content)
        {
            repeater(RepeaterCtrl)
            {
                field("G/L Data Transaction No."; Rec."G/L Data Transaction No.") { }
                field("G/L Data Line No."; Rec."G/L Data Line No.") { }
                field("Line No."; Rec."Line No.") { }
                field(Description; Rec.Description) { }
            }
        }
    }
}
