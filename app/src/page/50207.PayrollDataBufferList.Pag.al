page 50207 "HISPayroll Data Buffer List"
{
    ApplicationArea = All;
    Caption = 'Payroll Data Buffer List';
    DeleteAllowed = false;
    InsertAllowed = false;
    PageType = List;
    SourceTable = "SAP Payroll Data Exp. Buffer";
    UsageCategory = Lists;

    layout
    {
        area(Content)
        {
            repeater(RepeaterCtrl)
            {
                field("Line No."; Rec."Line No.") { }
                field("Pay Type"; Rec."Pay Type") { }
                field("Employee No."; Rec."Employee No.") { }
                field("Date"; Rec.Date) { }
                field(Value; Rec.Value) { }
                field(Cancelled; Rec.Cancelled) { }
                field("Cancel Date"; Rec."Cancel Date") { }
                field("Cancel Time"; Rec."Cancel Time") { }
                field("In Period"; Rec."In Period") { }
                field("Record Origin"; Rec."Record Origin")
                {
                    Editable = false;
                }
                field(Comment; Rec.Comment) { }
            }
        }
    }
}
