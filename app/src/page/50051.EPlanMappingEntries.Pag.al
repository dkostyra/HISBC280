page 50051 "HISEPlan Mapping Entries"
{
    ApplicationArea = All;
    Caption = 'EPlan Mapping Entries';
    PageType = List;
    SourceTable = "HISEPlan Mapping";
    UsageCategory = None;
    layout
    {
        area(Content)
        {
            repeater(RepeaterCtrl)
            {
                field("Entry No."; Rec."Entry No.")
                {
                    Visible = false;
                }
                field(Type; Rec.Type) { }
                field("Field Index"; Rec."Field Index")
                {
                    DrillDownPageId = "Fields Lookup";
                    LookupPageId = "Fields Lookup";
                }
                field("Field Value"; Rec."Field Value") { }
                field("New Field Value"; Rec."New Field Value") { }
                field("Source Table No."; Rec."Source Table No.") { }
            }
        }
    }

    trigger OnNewRecord(BelowxRec: Boolean)
    begin
        Rec.Type := GlobalImportType;
        if Rec.Type = Rec.Type::Item then
            Rec."Source Table No." := Database::"HISEPlan Item Im-/Export"
        else
            Rec."Source Table No." := Database::"HISEPlan BOM Import";
    end;

    var
        GlobalImportType: Option Item,BOM;

    internal procedure Set(ImportType: Option Item,BOM)
    begin
        GlobalImportType := ImportType;
    end;
}
